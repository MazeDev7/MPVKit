// swift-tools-version:5.8

// The iPhone's engine beside the Apple TV's (IOS-ENGINE.md): every binary below is composed by tools/compose.py
// (COMPOSED.md lists each slice's source). On iOS each framework holds the slices of edde746/MPVKit 1.0.23 (mpv
// 0.41.0 with its avfoundation video output, FFmpeg n8.0.1); on tvOS the slices of this fork's 5e48e07 (mpv 0.40.0
// with the avfoundation audio output, FFmpeg n8.0), byte for byte. The tvOS side links exactly what 5e48e07 linked,
// in the same order: everything new is limited to iOS.

import PackageDescription

let package = Package(
    name: "MPVKit",
    platforms: [.iOS(.v14), .tvOS(.v13)],
    products: [
        .library(
            name: "MPVKit",
            targets: ["_MPVKit"]
        ),
    ],
    targets: [
        .target(
            name: "_MPVKit",
            dependencies: [
                "Libmpv", "_FFmpeg", "Libuchardet", "Libbluray",
            ],
            path: "Sources/_MPVKit",
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                // What 1.0.23's Libmpv needs on iOS (its avfoundation video output and moltenvk context).
                .linkedFramework("CoreImage", .when(platforms: [.iOS])),
                .linkedFramework("CoreMedia", .when(platforms: [.iOS])),
                .linkedFramework("CoreVideo", .when(platforms: [.iOS])),
                .linkedFramework("Metal", .when(platforms: [.iOS])),
                .linkedFramework("QuartzCore", .when(platforms: [.iOS])),
                .linkedFramework("UIKit", .when(platforms: [.iOS])),
                .linkedFramework("CoreAudio"),
            ]
        ),
        .target(
            name: "_FFmpeg",
            dependencies: [
                "Libavcodec", "Libavdevice", "Libavfilter", "Libavformat", "Libavutil", "Libswresample", "Libswscale",
                "Libssl", "Libcrypto", "Libass", "Libfreetype", "Libfribidi", "Libharfbuzz",
                "MoltenVK", "Libshaderc_combined", "lcms2", "Libplacebo", "Libdovi", "Libunibreak",
                // The tvOS FFmpeg (0.40.0-everything) was built with GnuTLS; the iOS one (1.0.23) with OpenSSL only.
                .target(name: "gmp", condition: .when(platforms: [.tvOS])),
                .target(name: "nettle", condition: .when(platforms: [.tvOS])),
                .target(name: "hogweed", condition: .when(platforms: [.tvOS])),
                .target(name: "gnutls", condition: .when(platforms: [.tvOS])),
                "Libdav1d", "Libuavs3d"
            ],
            path: "Sources/_FFmpeg",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreVideo"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("CoreMedia"),
                .linkedFramework("Metal"),
                // 1.0.23's FFmpeg on iOS.
                .linkedFramework("Security", .when(platforms: [.iOS])),
                .linkedFramework("VideoToolbox"),
                .linkedLibrary("bz2"),
                .linkedLibrary("iconv"),
                .linkedLibrary("expat"),
                .linkedLibrary("resolv"),
                .linkedLibrary("xml2"),
                .linkedLibrary("z"),
                .linkedLibrary("c++"),
            ]
        ),

        .binaryTarget(
            name: "Libmpv",
            path: "Frameworks/Libmpv.xcframework"
        ),
        .binaryTarget(
            name: "Libavcodec",
            path: "Frameworks/Libavcodec.xcframework"
        ),
        .binaryTarget(
            name: "Libavdevice",
            path: "Frameworks/Libavdevice.xcframework"
        ),
        .binaryTarget(
            name: "Libavfilter",
            path: "Frameworks/Libavfilter.xcframework"
        ),
        .binaryTarget(
            name: "Libavformat",
            path: "Frameworks/Libavformat.xcframework"
        ),
        .binaryTarget(
            name: "Libavutil",
            path: "Frameworks/Libavutil.xcframework"
        ),
        .binaryTarget(
            name: "Libswresample",
            path: "Frameworks/Libswresample.xcframework"
        ),
        .binaryTarget(
            name: "Libswscale",
            path: "Frameworks/Libswscale.xcframework"
        ),
        .binaryTarget(
            name: "Libssl",
            path: "Frameworks/Libssl.xcframework"
        ),
        .binaryTarget(
            name: "Libcrypto",
            path: "Frameworks/Libcrypto.xcframework"
        ),
        .binaryTarget(
            name: "Libass",
            path: "Frameworks/Libass.xcframework"
        ),
        .binaryTarget(
            name: "Libfreetype",
            path: "Frameworks/Libfreetype.xcframework"
        ),
        .binaryTarget(
            name: "Libfribidi",
            path: "Frameworks/Libfribidi.xcframework"
        ),
        .binaryTarget(
            name: "Libharfbuzz",
            path: "Frameworks/Libharfbuzz.xcframework"
        ),
        .binaryTarget(
            name: "MoltenVK",
            path: "Frameworks/MoltenVK.xcframework"
        ),
        .binaryTarget(
            name: "Libshaderc_combined",
            path: "Frameworks/Libshaderc_combined.xcframework"
        ),
        .binaryTarget(
            name: "lcms2",
            path: "Frameworks/lcms2.xcframework"
        ),
        .binaryTarget(
            name: "Libplacebo",
            path: "Frameworks/Libplacebo.xcframework"
        ),
        .binaryTarget(
            name: "Libdovi",
            path: "Frameworks/Libdovi.xcframework"
        ),
        .binaryTarget(
            name: "Libunibreak",
            path: "Frameworks/Libunibreak.xcframework"
        ),
        .binaryTarget(
            name: "gmp",
            path: "Frameworks/gmp.xcframework"
        ),
        .binaryTarget(
            name: "nettle",
            path: "Frameworks/nettle.xcframework"
        ),
        .binaryTarget(
            name: "hogweed",
            path: "Frameworks/hogweed.xcframework"
        ),
        .binaryTarget(
            name: "gnutls",
            path: "Frameworks/gnutls.xcframework"
        ),
        .binaryTarget(
            name: "Libdav1d",
            path: "Frameworks/Libdav1d.xcframework"
        ),
        .binaryTarget(
            name: "Libuavs3d",
            path: "Frameworks/Libuavs3d.xcframework"
        ),
        .binaryTarget(
            name: "Libuchardet",
            path: "Frameworks/Libuchardet.xcframework"
        ),
        .binaryTarget(
            name: "Libbluray",
            path: "Frameworks/Libbluray.xcframework"
        ),
    ]
)
