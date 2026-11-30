# The iPhone's engine beside the Apple TV's (branch `ios-engine-1.0.23`)

This branch is one Swift package for two apps that need two different mpv builds. Nothing in it is compiled: every
binary framework is put together from two published builds.

- **iOS** (device and simulator): the slices of [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/tag/1.0.23)
  and the `mpvkit/*-build` releases its `Package.swift` names, unchanged: mpv 0.41.0 with its avfoundation **video**
  output (an `AVSampleBufferDisplayLayer` given as `wid`, which picture in picture can show directly), the moltenvk
  context, FFmpeg n8.0.1, MoltenVK 1.4.1.
- **tvOS** (device and simulator): the slices of this fork's `5e48e07` (branch `tvos-avfoundation-audio`, see
  `TVOS-AVFOUNDATION.md`), **file for file**: mpv 0.40.0 with the avfoundation audio output and its leak fix, FFmpeg
  n8.0 from `0.40.0-everything`, MoltenVK 1.4.0.
- No macOS, Mac Catalyst or visionOS slice, no `-GPL` product, no Libluajit (macOS only): the app builds for iOS and
  tvOS and uses the `MPVKit` product alone.

`COMPOSED.md` lists every slice with its source release, the zip's SHA-256 and the binary's SHA-256.

## The manifest

`Package.swift` names each `binaryTarget` by the `url:` and `checksum:` of its zip in this fork's release
`ios-engine-1.0.23`; `Package.local.swift` is the same manifest pointing at `Frameworks/<name>.xcframework` (made by
the script, not committed), for trying a composition before it is published: copy it over `Package.swift` in a
working copy, never commit it there. The tvOS side links exactly what `5e48e07` linked, in the same order:

- `gmp`, `nettle`, `hogweed` and `gnutls` are linked on tvOS only (`.when(platforms: [.tvOS])`): the tvOS FFmpeg was
  built with GnuTLS, 1.0.23's with OpenSSL alone.
- 1.0.23's extra system frameworks (`CoreImage`, `CoreMedia`, `CoreVideo`, `Metal`, `QuartzCore`, `UIKit` for
  `_MPVKit`, `Security` for `_FFmpeg`) are linked on iOS only.
- The platforms stay `.tvOS(.v13)` (as `5e48e07`) and `.iOS(.v14)` (as 1.0.23).

`tools/compose.py release` writes `Package.release.swift` (ignored) with `url:` and `checksum:` for the zips it
makes; on 2026-11-30 those 28 zips were published as the release `ios-engine-1.0.23` and that file committed as
`Package.swift`.

## Composing it again

```bash
python3 -I tools/compose.py compose
python3 -I tools/compose.py verify-tvos ~/Developer/DerivedData/vibe-ci/SourcePackages/artifacts/mpvkit
python3 -I tools/compose.py release /Users/ali/Developer/engine/release-1.0.23 \
    https://github.com/MazeDev7/MPVKit/releases/download/<tag>
```

- `compose` reads `5e48e07:Package.swift` here and `1.0.23:Package.swift` in `/Users/ali/Developer/engine/MPVKitAM`.
  Each side's frameworks are what that manifest's `_MPVKit` and `_FFmpeg` depend on. It downloads each release asset
  with `curl -sL` into `/Users/ali/Developer/engine/dl/compose/zips/` and stops if a zip's SHA-256 isn't the
  manifest's checksum. It copies the slices with `ditto`, keeps each slice's `Info.plist` entry exactly as its source
  had it, writes `Frameworks/` and `COMPOSED.md`, and deletes what it unpacked.
- `verify-tvos` compares every file of every tvOS slice (binary, headers, module map, `Info.plist`) and its
  xcframework entry with a resolved copy of the pin. It exits 1 on any difference.
- `release` zips each framework with `zip -qry`, takes its checksum with `swift package compute-checksum` and writes
  `Package.release.swift`. Once the zips are published, never run it again for that release: a new zip of the same
  files has new timestamps and another checksum.

## What must stay true

- **The tvOS slices are `5e48e07`'s byte for byte.** `verify-tvos` says so, and the Apple TV app built on this package
  must equal the one built on `5e48e07` (vibe-tvos `docs/engine-ios.md` has the comparison). If a change needs the
  tvOS side to move, that is a new Apple TV engine, the owner's decision, and it needs its own checks on a real Apple
  TV.
- The tvOS Libmpv keeps the avfoundation audio output and its leak fix (`0005-avfoundation-feed-no-leak.patch`; mpv
  0.41 and later have it upstream). The app asks for `ao=avfoundation,audiounit` on tvOS.
- Licences differ by side. The iOS mpv is built `-Dgpl=true` and its FFmpeg `--enable-gpl --enable-version3`, so
  libavutil reports "GPL version 3 or later". The tvOS FFmpeg is `--enable-nonfree --enable-version3`, so it reports
  "nonfree and unredistributable".

## Two things the iPhone app learned on this engine (vibe-tvos `docs/engine-ios.md`)

- With `vo=avfoundation` the output does a `dispatch_sync` to the main queue while it opens and closes, so an app
  must never make a blocking mpv call from the main thread. The deadlock was main → `mp_dispatch_lock`, core →
  `vo_create`/`mp_rendezvous`, output → `update_avfoundation_geometry`/`dispatch_sync`.
- With `vo=gpu-next`, `screenshot-raw` reads the frame back through libplacebo and MoltenVK 1.4.1, which trapped in
  the iOS simulator's Metal driver. `screenshot-sw=yes` keeps a screenshot on the CPU.
