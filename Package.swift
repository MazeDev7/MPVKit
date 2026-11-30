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
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libmpv.xcframework.zip",
            checksum: "50cef58f46553d2ff0d04d27995dff22a2cd60b34a7192f4e014c73e7ef4630f"
        ),
        .binaryTarget(
            name: "Libavcodec",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libavcodec.xcframework.zip",
            checksum: "bfea6e8aa0765cdc424f2ccd0a9203b232d5b53a28506ddf70a325d1e50f391c"
        ),
        .binaryTarget(
            name: "Libavdevice",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libavdevice.xcframework.zip",
            checksum: "1893d0fb807d4db5c16528f89cebbbcaada63345aba94daec4cef29c54300cbb"
        ),
        .binaryTarget(
            name: "Libavfilter",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libavfilter.xcframework.zip",
            checksum: "39d26f89fc441a909de0eea7023602cb43f029d6f90c6e08aa84170bf64cfc26"
        ),
        .binaryTarget(
            name: "Libavformat",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libavformat.xcframework.zip",
            checksum: "0bf90f32bcb87ad39b7c6d6463c3aa347a101e06cdd52db99efa1154ba81b605"
        ),
        .binaryTarget(
            name: "Libavutil",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libavutil.xcframework.zip",
            checksum: "440ddbf100ed5fac53693e7d1dc5b13b96b795857363b9f7b0b0c32a79737163"
        ),
        .binaryTarget(
            name: "Libswresample",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libswresample.xcframework.zip",
            checksum: "eebe9e2db3609a19b03dc815f87a2505e352801cea755e24f92feee9be702064"
        ),
        .binaryTarget(
            name: "Libswscale",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libswscale.xcframework.zip",
            checksum: "7c9ff8d7d903afd86f57eab243074ea83028a2d746bf75959ead3d9382f4b9a5"
        ),
        .binaryTarget(
            name: "Libssl",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libssl.xcframework.zip",
            checksum: "bdb9beae4c2adaac91a5c223b509385adfae31813381842bee1958db35bf0a39"
        ),
        .binaryTarget(
            name: "Libcrypto",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libcrypto.xcframework.zip",
            checksum: "ad5ca4a3352690554b6e2feb7d820d24d3da8091692bc9149b811ff02722fe20"
        ),
        .binaryTarget(
            name: "Libass",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libass.xcframework.zip",
            checksum: "822b39f3a52ebab65efa5d6a102595f803578148cc1ccc2b032e5c83f18d7a69"
        ),
        .binaryTarget(
            name: "Libfreetype",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libfreetype.xcframework.zip",
            checksum: "574cc72b4d2ea5da933c2e1d09a323f0645151c2c9c7f1167e85fa2fde4be5f3"
        ),
        .binaryTarget(
            name: "Libfribidi",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libfribidi.xcframework.zip",
            checksum: "f2c0a219421fc3b9ff5a1d06624cf9ff8f125c89dd1fda768710a9220a617d4e"
        ),
        .binaryTarget(
            name: "Libharfbuzz",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libharfbuzz.xcframework.zip",
            checksum: "ccba08b97d2dfdeeaec7f61dc715c59e56eec845168729074dabe98deb1aa57d"
        ),
        .binaryTarget(
            name: "MoltenVK",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/MoltenVK.xcframework.zip",
            checksum: "68bd0de9b006405e620ffec6412347b08fdc812c4fedc1c2f4a5ff35be5d53e8"
        ),
        .binaryTarget(
            name: "Libshaderc_combined",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libshaderc_combined.xcframework.zip",
            checksum: "a002af9487c6f6213495a27aa17b8f63599032585fd803066660ab94a1a12713"
        ),
        .binaryTarget(
            name: "lcms2",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/lcms2.xcframework.zip",
            checksum: "2d78ab7480c3fb34141b1905d65ebc1d528b27148928655f2abd05698a5c7911"
        ),
        .binaryTarget(
            name: "Libplacebo",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libplacebo.xcframework.zip",
            checksum: "a10a355dfc26fe4b594dacb79b8658c3b48df3d2c7996eac0f6ae975c2d14db6"
        ),
        .binaryTarget(
            name: "Libdovi",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libdovi.xcframework.zip",
            checksum: "dda81dc19fd1d3c50cff0b2a3d853509a62ef42db0106488ee69379e137da7da"
        ),
        .binaryTarget(
            name: "Libunibreak",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libunibreak.xcframework.zip",
            checksum: "55fe5006ab98837a2a0ecc6956711814ad3e9641588fdb3c1b88a1beae857858"
        ),
        .binaryTarget(
            name: "gmp",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/gmp.xcframework.zip",
            checksum: "8add2074c887e87a6ac5f5294f0e767c04397aa99b8b4d145bbed86a442c4c91"
        ),
        .binaryTarget(
            name: "nettle",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/nettle.xcframework.zip",
            checksum: "3ee3a12433592f79d7b78a4cfc28c430595018eb2a7667781b24f094b6c10ad8"
        ),
        .binaryTarget(
            name: "hogweed",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/hogweed.xcframework.zip",
            checksum: "46b43e144cbafd081683ed61f21f4298b7a52fb61a6141a991abc2ab02c118b5"
        ),
        .binaryTarget(
            name: "gnutls",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/gnutls.xcframework.zip",
            checksum: "deeadc977dd27813d1c44e92008dff462c93be748a94780d60a5e199f7f9535b"
        ),
        .binaryTarget(
            name: "Libdav1d",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libdav1d.xcframework.zip",
            checksum: "39d37c893bf8b0910e6774436dac634e7baf729f529414c7edcb976b1331b212"
        ),
        .binaryTarget(
            name: "Libuavs3d",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libuavs3d.xcframework.zip",
            checksum: "c8a68c549b333c08cace6d27ed76d75a28aca089aa4c5290729bd70f9827f43a"
        ),
        .binaryTarget(
            name: "Libuchardet",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libuchardet.xcframework.zip",
            checksum: "578341a13affe97c992c6180cd5af2db7170fc898399ade5d375f72b91217d20"
        ),
        .binaryTarget(
            name: "Libbluray",
            url: "https://github.com/MazeDev7/MPVKit/releases/download/ios-engine-1.0.23/Libbluray.xcframework.zip",
            checksum: "978674ac04969373fa7673b3ba60cd7cee67479e9f7b9c9daaa8c927410bc608"
        ),
    ]
)
