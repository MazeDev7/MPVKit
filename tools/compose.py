#!/usr/bin/env python3 -I
"""Composes this branch's binary frameworks from two published MPVKit builds, compiling nothing.

    python3 -I tools/compose.py compose      download, check and unpack both sets, write Frameworks/ and COMPOSED.md
    python3 -I tools/compose.py verify-tvos <artifacts>
                                             compare every tvOS slice's files with a resolved copy of the current pin
                                             (an Xcode build folder's SourcePackages/artifacts/mpvkit)
    python3 -I tools/compose.py release <release folder> <url base>
                                             zip each composed framework with `zip -qry`, take its checksum with
                                             `swift package compute-checksum`, and write Package.release.swift

Every xcframework in Frameworks/ holds:
  - for iOS (device and simulator) the slices of the newer engine, edde746/MPVKit release 1.0.23 and the mpvkit/*
    releases its Package.swift names (the "ios" manifest: tag 1.0.23 of the clone given by --ios-repo);
  - for tvOS (device and simulator) the slices of the current pin, MazeDev7/MPVKit 5e48e07 (the "tvos" manifest:
    that commit of this clone), file for file.
A framework only one side links has only that side's slices. No other platform's slice is kept: the app builds for
iOS and tvOS only. Each slice's entry in the xcframework's Info.plist is copied exactly as its source had it.

What each side links is what that manifest's own `_MPVKit` and `_FFmpeg` targets depend on (a dependency limited to
macOS is left out). Every zip is checked against the checksum its manifest gives before anything is read from it.
Downloads are public release assets fetched with `curl -sL`; zips and unpacked sets live under --work (outside the
repository); the unpacked sets are deleted when the composition is done.
"""

import argparse
import hashlib
import os
import plistlib
import re
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
CLONE = os.path.dirname(HERE)
FRAMEWORKS = os.path.join(CLONE, "Frameworks")
MANIFEST_MD = os.path.join(CLONE, "COMPOSED.md")

TVOS_REV = "5e48e07fd8b89cd31a84dbf5c8f340b835174342"
IOS_REPO = "/Users/ali/Developer/engine/MPVKitAM"
IOS_REV = "1.0.23"
WORK = "/Users/ali/Developer/engine/dl/compose"

SIDES = ("ios", "tvos")


def sha256_file(path):
    digest = hashlib.sha256()
    with open(path, "rb") as handle:
        for block in iter(lambda: handle.read(1 << 20), b""):
            digest.update(block)
    return digest.hexdigest()


def git_show(repo, rev, path):
    return subprocess.run(["git", "-C", repo, "show", "%s:%s" % (rev, path)], check=True,
                          capture_output=True, text=True).stdout


# --- reading a Package.swift -------------------------------------------------------------------------------------

BINARY = re.compile(r'\.binaryTarget\(\s*name:\s*"([^"]+)",\s*url:\s*"([^"]+)",\s*checksum:\s*"([0-9a-f]{64})"\s*\)')


def binary_targets(text):
    return {name: (url, checksum) for name, url, checksum in BINARY.findall(text)}


def target_dependencies(text, target):
    """The names a `.target(name: <target>, dependencies: [...])` lists, without those limited to macOS."""
    start = text.index('name: "%s"' % target)
    open_at = text.index("dependencies: [", start) + len("dependencies: [")
    depth, index = 1, open_at
    while depth:
        if text[index] == "[":
            depth += 1
        elif text[index] == "]":
            depth -= 1
        index += 1
    body = text[open_at:index - 1]
    names = []
    for item in re.findall(r'\.target\([^)]*\)\)|"[^"]+"', body):
        if item.startswith(".target("):
            if ".macOS" in item and ".iOS" not in item and ".tvOS" not in item:
                continue
            item = re.search(r'name:\s*"([^"]+)"', item).group(1)
        else:
            item = item.strip('"')
        if not item.startswith("_"):
            names.append(item)
        else:
            names.extend(target_dependencies(text, item))
    return names


def side_plan(text):
    """The binaries `MPVKit` links from a manifest: {name: (url, checksum)}, in the manifest's link order."""
    targets = binary_targets(text)
    linked = target_dependencies(text, "_MPVKit")
    missing = [name for name in linked if name not in targets]
    if missing:
        sys.exit("the manifest links binaries it doesn't declare: %s" % missing)
    return {name: targets[name] for name in linked}


def manifests(args):
    return {"tvos": git_show(CLONE, args.tvos_rev, "Package.swift"),
            "ios": git_show(args.ios_repo, args.ios_rev, "Package.swift")}


# --- downloading and unpacking -----------------------------------------------------------------------------------

def release_of(url):
    match = re.match(r"https://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/([^/]+\.zip)$", url)
    if not match:
        sys.exit("not a GitHub release asset: %s" % url)
    return match.groups()  # owner, repo, tag, file


def fetch(url, checksum, work):
    owner, repo, tag, name = release_of(url)
    folder = os.path.join(work, "zips", owner, repo, tag)
    os.makedirs(folder, exist_ok=True)
    path = os.path.join(folder, name)
    if not (os.path.exists(path) and sha256_file(path) == checksum):
        partial = path + ".part"
        subprocess.run(["curl", "-sL", "--fail", "--retry", "3", "-o", partial, url], check=True)
        os.replace(partial, path)
    found = sha256_file(path)
    if found != checksum:
        sys.exit("%s: SHA-256 %s, but its manifest says %s" % (url, found, checksum))
    return path


def unpack(zip_path, work):
    """Unpacks a zip into a new, empty folder of its own and returns the one .xcframework at its top."""
    owner_repo_tag = os.path.relpath(os.path.dirname(zip_path), os.path.join(work, "zips"))
    folder = os.path.join(work, "unpacked", owner_repo_tag, os.path.basename(zip_path)[:-len(".zip")])
    if os.path.exists(folder):
        shutil.rmtree(folder)
    os.makedirs(folder)
    subprocess.run(["/usr/bin/unzip", "-q", zip_path, "-d", folder], check=True)
    found = [entry for entry in os.listdir(folder) if entry.endswith(".xcframework")]
    if len(found) != 1:
        sys.exit("%s: expected one .xcframework at its top, found %s" % (zip_path, found))
    return os.path.join(folder, found[0])


def read_plist(path):
    with open(path, "rb") as handle:
        return plistlib.load(handle)


def side_entries(info, side):
    """The Info.plist entries of one side's device and simulator slices, as the source has them."""
    platform = {"ios": "ios", "tvos": "tvos"}[side]
    chosen = [entry for entry in info["AvailableLibraries"]
              if entry["SupportedPlatform"] == platform and entry.get("SupportedPlatformVariant") in (None, "simulator")]
    variants = sorted(entry.get("SupportedPlatformVariant") or "device" for entry in chosen)
    if variants != ["device", "simulator"]:
        sys.exit("expected one %s device and one simulator slice, found %s" % (side, variants))
    return chosen


def slice_files(slice_dir):
    """Every regular file of a slice, relative to the slice folder, with its SHA-256 (symbolic links as their target)."""
    files = {}
    for root, dirs, names in os.walk(slice_dir):
        dirs.sort()
        for name in sorted(names):
            path = os.path.join(root, name)
            relative = os.path.relpath(path, slice_dir)
            if os.path.islink(path):
                files[relative] = "link:" + os.readlink(path)
            else:
                files[relative] = sha256_file(path)
    return files


# --- compose -----------------------------------------------------------------------------------------------------

def compose(args):
    texts = manifests(args)
    plans = {side: side_plan(texts[side]) for side in SIDES}
    names = list(plans["tvos"]) + [name for name in plans["ios"] if name not in plans["tvos"]]
    os.makedirs(args.work, exist_ok=True)
    if os.path.exists(FRAMEWORKS):
        shutil.rmtree(FRAMEWORKS)
    os.makedirs(FRAMEWORKS)
    unpacked = {}
    record = []
    for name in names:
        info_out = None
        entries = []
        rows = []
        for side in SIDES:
            if name not in plans[side]:
                continue
            url, checksum = plans[side][name]
            if url not in unpacked:
                unpacked[url] = unpack(fetch(url, checksum, args.work), args.work)
            source = unpacked[url]
            if os.path.basename(source) != name + ".xcframework":
                # The -GPL targets' zips hold a framework without the suffix; none of those is composed.
                sys.exit("%s: its zip holds %s" % (name, os.path.basename(source)))
            info = read_plist(os.path.join(source, "Info.plist"))
            top = {key: value for key, value in info.items() if key != "AvailableLibraries"}
            if info_out is None:
                info_out = top
            elif top != info_out:
                sys.exit("%s: the two sources' xcframework keys differ: %s and %s" % (name, info_out, top))
            for entry in side_entries(info, side):
                identifier = entry["LibraryIdentifier"]
                target = os.path.join(FRAMEWORKS, name + ".xcframework", identifier)
                if os.path.exists(target):
                    sys.exit("%s: two sources give the slice %s" % (name, identifier))
                subprocess.run(["/usr/bin/ditto", os.path.join(source, identifier), target], check=True)
                entries.append(entry)
                binary = os.path.join(target, entry["BinaryPath"])
                rows.append((side, identifier, url, checksum, sha256_file(binary), entry["BinaryPath"]))
        info_out = dict(info_out)
        info_out["AvailableLibraries"] = entries
        with open(os.path.join(FRAMEWORKS, name + ".xcframework", "Info.plist"), "wb") as handle:
            plistlib.dump(info_out, handle, fmt=plistlib.FMT_XML, sort_keys=True)
        record.append((name, rows))
    write_manifest(record, args)
    shutil.rmtree(os.path.join(args.work, "unpacked"))
    print("composed %d frameworks into %s" % (len(record), FRAMEWORKS))


def write_manifest(record, args):
    lines = [
        "# The composed frameworks",
        "",
        "Written by `python3 -I tools/compose.py compose`; do not edit by hand. Each framework's iOS slices are the",
        "newer engine's (`%s` at `%s`), its tvOS slices the current pin's (this clone at `%s`)," % (
            os.path.basename(args.ios_repo), args.ios_rev, args.tvos_rev[:7]),
        "copied unchanged with their own Info.plist entries. `zip SHA-256` is the release asset's, checked against the",
        "checksum its manifest gives; `binary SHA-256` is the slice's binary (`BinaryPath`).",
        "",
    ]
    for name, rows in record:
        lines.append("## %s" % name)
        lines.append("")
        lines.append("| side | slice | source release | zip SHA-256 | binary SHA-256 |")
        lines.append("|---|---|---|---|---|")
        for side, identifier, url, checksum, binary, binary_path in rows:
            owner, repo, tag, file = release_of(url)
            lines.append("| %s | `%s` | [%s/%s %s](%s) | `%s` | `%s` |" % (
                side, identifier, owner, repo, tag, url, checksum, binary))
        lines.append("")
    with open(MANIFEST_MD, "w") as handle:
        handle.write("\n".join(lines))


# --- verify the tvOS side ----------------------------------------------------------------------------------------

def verify_tvos(args):
    """Every file of every composed tvOS slice against the same slice of a resolved copy of the current pin."""
    plan = side_plan(manifests(args)["tvos"])
    failures = 0
    print("| framework | slice | files | binary SHA-256 (composed = pin) | headers equal | other files equal |")
    print("|---|---|---|---|---|---|")
    for name in plan:
        composed_root = os.path.join(FRAMEWORKS, name + ".xcframework")
        pin_root = os.path.join(args.artifacts, name, name + ".xcframework")
        composed_info = read_plist(os.path.join(composed_root, "Info.plist"))
        pin_info = read_plist(os.path.join(pin_root, "Info.plist"))
        pin_entries = {entry["LibraryIdentifier"]: entry for entry in side_entries(pin_info, "tvos")}
        for entry in side_entries(composed_info, "tvos"):
            identifier = entry["LibraryIdentifier"]
            if pin_entries.get(identifier) != entry:
                failures += 1
                print("| %s | `%s` | Info.plist entry differs |  |  |  |" % (name, identifier))
                continue
            ours = slice_files(os.path.join(composed_root, identifier))
            theirs = slice_files(os.path.join(pin_root, identifier))
            binary = entry["BinaryPath"]
            headers = [path for path in theirs if "/Headers/" in "/" + path]
            same_headers = all(ours.get(path) == theirs[path] for path in headers)
            others = [path for path in theirs if path not in headers]
            same_others = all(ours.get(path) == theirs[path] for path in others)
            same_set = set(ours) == set(theirs)
            same = ours.get(binary) == theirs.get(binary) and same_headers and same_others and same_set
            if not same:
                failures += 1
            print("| %s | `%s` | %d%s | `%s` %s | %d %s | %d %s |" % (
                name, identifier, len(theirs), "" if same_set else " (file lists differ)",
                theirs.get(binary, "missing"), "=" if ours.get(binary) == theirs.get(binary) else "DIFFERS",
                len(headers), "all equal" if same_headers else "DIFFER",
                len(others), "all equal" if same_others else "DIFFER"))
    print("")
    print("tvOS slices differing from the pin: %d" % failures)
    return 1 if failures else 0


# --- release -----------------------------------------------------------------------------------------------------

def release(args):
    os.makedirs(args.folder, exist_ok=True)
    with open(os.path.join(CLONE, "Package.swift")) as handle:
        text = handle.read()
    rows = []
    for entry in sorted(os.listdir(FRAMEWORKS)):
        if not entry.endswith(".xcframework"):
            continue
        name = entry[:-len(".xcframework")]
        zip_path = os.path.join(args.folder, entry + ".zip")
        if os.path.exists(zip_path):
            os.remove(zip_path)
        subprocess.run(["/usr/bin/zip", "-qry", zip_path, entry], cwd=FRAMEWORKS, check=True)
        checksum = subprocess.run(["swift", "package", "compute-checksum", zip_path], cwd=CLONE, check=True,
                                  capture_output=True, text=True).stdout.strip()
        url = "%s/%s.zip" % (args.url_base.rstrip("/"), entry)
        pattern = 'name: "%s",\n            path: "Frameworks/%s"' % (name, entry)
        if pattern not in text:
            sys.exit("Package.swift has no path target for %s" % name)
        text = text.replace(pattern, 'name: "%s",\n            url: "%s",\n            checksum: "%s"' % (
            name, url, checksum))
        rows.append((entry + ".zip", os.path.getsize(zip_path), checksum))
    if "path: \"Frameworks/" in text:
        sys.exit("Package.swift names a framework that wasn't composed")
    with open(os.path.join(CLONE, "Package.release.swift"), "w") as handle:
        handle.write(text)
    total = 0
    for file, size, checksum in rows:
        total += size
        print("%s\t%d\t%s" % (file, size, checksum))
    print("total\t%d" % total)


def main():
    parser = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    parser.add_argument("--tvos-rev", default=TVOS_REV)
    parser.add_argument("--ios-repo", default=IOS_REPO)
    parser.add_argument("--ios-rev", default=IOS_REV)
    parser.add_argument("--work", default=WORK)
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("compose")
    verify = commands.add_parser("verify-tvos")
    verify.add_argument("artifacts")
    made = commands.add_parser("release")
    made.add_argument("folder")
    made.add_argument("url_base")
    args = parser.parse_args()
    if args.command == "compose":
        compose(args)
    elif args.command == "verify-tvos":
        sys.exit(verify_tvos(args))
    else:
        release(args)


if __name__ == "__main__":
    main()
