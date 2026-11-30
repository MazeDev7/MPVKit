# The composed frameworks

Written by `python3 -I tools/compose.py compose`; do not edit by hand. Each framework's iOS slices are the
newer engine's (`MPVKitAM` at `1.0.23`), its tvOS slices the current pin's (this clone at `5e48e07`),
copied unchanged with their own Info.plist entries. `zip SHA-256` is the release asset's, checked against the
checksum its manifest gives; `binary SHA-256` is the slice's binary (`BinaryPath`).

## Libmpv

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libmpv.xcframework.zip) | `3def8434f951c928477d0a599870a6fbd2ca46f319d4574d972d44f32ffab683` | `85e3d80f249aa678da603f1dca71f83f0fb31bb38f80d28b1ba9ac06f967d6c2` |
| ios | `ios-arm64_x86_64-simulator` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libmpv.xcframework.zip) | `3def8434f951c928477d0a599870a6fbd2ca46f319d4574d972d44f32ffab683` | `3b146a4dcf2f5c9a9ca52a566842beb5a2819a32c33c0cbca24e97398b0b6158` |
| tvos | `tvos-arm64_x86_64-simulator` | [MazeDev7/MPVKit 0.40.0-tvos-avfoundation-2](https://github.com/MazeDev7/MPVKit/releases/download/0.40.0-tvos-avfoundation-2/Libmpv.xcframework.zip) | `e6bfdf29fc028728c9baa4a001388af5fc9f27e5df0b2cd43ca579e89d52dcaa` | `35a71fd92b893eea66bcf0fc51848ae4c5917dc361f7e39565bab35cda13b00c` |
| tvos | `tvos-arm64_arm64e` | [MazeDev7/MPVKit 0.40.0-tvos-avfoundation-2](https://github.com/MazeDev7/MPVKit/releases/download/0.40.0-tvos-avfoundation-2/Libmpv.xcframework.zip) | `e6bfdf29fc028728c9baa4a001388af5fc9f27e5df0b2cd43ca579e89d52dcaa` | `7a25503b30d2227dcd60a27f70b6258b63650bbad6d5da49a21eb181fabc6a20` |

## Libavcodec

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libavcodec.xcframework.zip) | `4f74c600cea6a8fbf4ae9b4b51449dfcd681590d826bfb21134b069157be5347` | `8c39ac63696a75b9b8bf655c37d0c45c040bb4abd38c6fb46b636a39c45c8b53` |
| ios | `ios-arm64_x86_64-simulator` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libavcodec.xcframework.zip) | `4f74c600cea6a8fbf4ae9b4b51449dfcd681590d826bfb21134b069157be5347` | `d2cf6d343c729cb1bac5ceed1f406a4f26fa90531cb0c8d4cefba599762cc308` |
| tvos | `tvos-arm64_x86_64-simulator` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libavcodec.xcframework.zip) | `0826ea00d0f103dfaf766c3f0ecf813503f24cd6f02d00529e51093a82418e9e` | `194f2a040d660e9435b403edbc3fdfb27ed1d57ab8a376ec8be52c2c75ef5cc3` |
| tvos | `tvos-arm64_arm64e` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libavcodec.xcframework.zip) | `0826ea00d0f103dfaf766c3f0ecf813503f24cd6f02d00529e51093a82418e9e` | `e0b8a1895f89af050f9e63b96940860447f788ad97e505f22f274e079ec91e48` |

## Libavdevice

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libavdevice.xcframework.zip) | `7c236d7f57f1becc76fafaeebd9b31aa54dac6a8fa584f7c5c8c3e2ae8a2d3b0` | `9b037e06e1f1923ff45d0ae393e7951da7ec2876e8adfd40d7a115afad8a67cc` |
| ios | `ios-arm64_x86_64-simulator` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libavdevice.xcframework.zip) | `7c236d7f57f1becc76fafaeebd9b31aa54dac6a8fa584f7c5c8c3e2ae8a2d3b0` | `66fafdba08a651162d7ed44ce1ac9d5746cd32bce69ec095671a3ed1e4ce1b67` |
| tvos | `tvos-arm64_x86_64-simulator` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libavdevice.xcframework.zip) | `e2fa60ff5b03d3004e3907138abe03d42c6571f5de43ed6b4e71fd070f21e069` | `ddc9ba6c6b445c7384384133e7a6b57b696b1022ccab288c662eef216515dd0c` |
| tvos | `tvos-arm64_arm64e` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libavdevice.xcframework.zip) | `e2fa60ff5b03d3004e3907138abe03d42c6571f5de43ed6b4e71fd070f21e069` | `c060fede9218e44a6dfbdfab82c7cfb1a3f3eead2f0734b4c500e2c9556ec8e8` |

## Libavfilter

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libavfilter.xcframework.zip) | `0902389772e2c7a6a055cda88e41e7c0dc5ba67cd3d675b5176e03204efa031a` | `a9372b685ec51e5eb120173c0f06fc9ef438e4b473487ebf810244bd5a5496ab` |
| ios | `ios-arm64` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libavfilter.xcframework.zip) | `0902389772e2c7a6a055cda88e41e7c0dc5ba67cd3d675b5176e03204efa031a` | `fca1634c10f014e5a4901764604511f63d8df3433b258cc6c209434a1ce5e32a` |
| tvos | `tvos-arm64_arm64e` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libavfilter.xcframework.zip) | `1227a16ff7081bb561a4fd4ba9d0d12c5217ef9b30a903a6bf830b4314c4d4b0` | `6dbeb20bbf907b1c11c54d4d538bd9e8bb57b2d5434eec4542a926a0106f44fa` |
| tvos | `tvos-arm64_x86_64-simulator` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libavfilter.xcframework.zip) | `1227a16ff7081bb561a4fd4ba9d0d12c5217ef9b30a903a6bf830b4314c4d4b0` | `ee2a0bc746cc83f903575ea693d5cfa00c6181c84c5a01f93d7cce7cc9c96939` |

## Libavformat

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libavformat.xcframework.zip) | `02c0552ed77b538d199fa9d4047396396b5eba8f6136b8d31efcae11bdb93eb7` | `c80077c1e1282fc3dd88b06ee305ff397f779f94c31daf985e89d26c5f262441` |
| ios | `ios-arm64_x86_64-simulator` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libavformat.xcframework.zip) | `02c0552ed77b538d199fa9d4047396396b5eba8f6136b8d31efcae11bdb93eb7` | `9617454e94c87a91729c6cda0b916b095ce2246a9fcbf1e7475bacd713e458b1` |
| tvos | `tvos-arm64_x86_64-simulator` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libavformat.xcframework.zip) | `81989fbc28254c83ed0f6a1b3e15dc133e5375ccfe54af947a49eae6e668683d` | `59d6e1c7252abe8ff23ff53c4de058ad4fcff82f66c31d931f9450981553931a` |
| tvos | `tvos-arm64_arm64e` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libavformat.xcframework.zip) | `81989fbc28254c83ed0f6a1b3e15dc133e5375ccfe54af947a49eae6e668683d` | `90d73c559e4e524c6ecf0be94e20368c3ed942d79009b06ecc80666d56b62b25` |

## Libavutil

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libavutil.xcframework.zip) | `8bbfac110d048721a4642cc7d6a4e398458ce7e3f093c5cfde09c7526e921bfb` | `4447dcafcbc0d7b18a0ac52194d073445b8a25f71f0d2e556d83216e9a0dcdaa` |
| ios | `ios-arm64_x86_64-simulator` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libavutil.xcframework.zip) | `8bbfac110d048721a4642cc7d6a4e398458ce7e3f093c5cfde09c7526e921bfb` | `297ff7239a9eec5e1791b70c8628a702ccaf512df5f94ff76c231688ca6d557e` |
| tvos | `tvos-arm64_x86_64-simulator` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libavutil.xcframework.zip) | `134993b722e70bc577ae43252a4449e7a115847ecc768be8a202a84a68605a00` | `307fa26204081006efe44faefb82b9dac3e9f47e26e4e0637277380d8cc82b9f` |
| tvos | `tvos-arm64_arm64e` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libavutil.xcframework.zip) | `134993b722e70bc577ae43252a4449e7a115847ecc768be8a202a84a68605a00` | `00b6468f67eb67f2740d573ad19c48aa0f933a1b1a697a8e27a648eed9854919` |

## Libswresample

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libswresample.xcframework.zip) | `cdcc4ff698614e342c7c0b6a6eb355b1e918e27a258249c0ec4ec9eda86e891e` | `aa2d89a6ed09dc0579bc0a744bb4cc131718e03514fdd90081a8c7ab11490fc4` |
| ios | `ios-arm64_x86_64-simulator` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libswresample.xcframework.zip) | `cdcc4ff698614e342c7c0b6a6eb355b1e918e27a258249c0ec4ec9eda86e891e` | `e883c49907c0b93d250ec2e9b5c61aa777dd1440e89b0c8a62c424c26ebc2f4b` |
| tvos | `tvos-arm64_x86_64-simulator` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libswresample.xcframework.zip) | `b0b54d55087e298411afc8a68e5bff2a8148c5183b302faa2d2be89617dd70c4` | `a8590aa0e6bdc6f60fa13d97b5bc8a7f83ccda4a41f2b1889f32d2d8193d8381` |
| tvos | `tvos-arm64_arm64e` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libswresample.xcframework.zip) | `b0b54d55087e298411afc8a68e5bff2a8148c5183b302faa2d2be89617dd70c4` | `c431fa7024e73f73dbcce68d256ea295d6d0e1512802e1977d6058c413b9db18` |

## Libswscale

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libswscale.xcframework.zip) | `7579b2b3f922c197fc4d45d180aefaff7bd6df374bc85e33dd135ac405e0ca2c` | `69d6f073b427178aa9267d9817cb176e0356ae76f184573ce0c8aa0cc3b8835c` |
| ios | `ios-arm64` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libswscale.xcframework.zip) | `7579b2b3f922c197fc4d45d180aefaff7bd6df374bc85e33dd135ac405e0ca2c` | `cda7c52bc5e4d225ea7c8618218d0b64e7c0148a59e89ffe7b8bdcc0f9d5db23` |
| tvos | `tvos-arm64_x86_64-simulator` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libswscale.xcframework.zip) | `b016aa3c018f3d67f44ce2b6d40bbf0b7c7f3a262007c2497f770291793c6881` | `116877635d54effe03e22614daef4ed052462973e008eb829946b8dbb82f1623` |
| tvos | `tvos-arm64_arm64e` | [edde746/MPVKit 0.40.0-everything](https://github.com/edde746/MPVKit/releases/download/0.40.0-everything/Libswscale.xcframework.zip) | `b016aa3c018f3d67f44ce2b6d40bbf0b7c7f3a262007c2497f770291793c6881` | `d78db12bb19ccc20efe10018b4310ad1a0689167c123ff23cb8af4219e1628bc` |

## Libssl

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [mpvkit/openssl-build 3.3.5](https://github.com/mpvkit/openssl-build/releases/download/3.3.5/Libssl.xcframework.zip) | `ff5ffd43d015d7285fd37e4a3145b25cbd8d2842740bd629a711c299a20e226a` | `2ce83f7d4f6ab46f6278aa184289e876fc158987fa96761491c40721c5632fb3` |
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/openssl-build 3.3.5](https://github.com/mpvkit/openssl-build/releases/download/3.3.5/Libssl.xcframework.zip) | `ff5ffd43d015d7285fd37e4a3145b25cbd8d2842740bd629a711c299a20e226a` | `9072fe836d3511a8ec647b226ea1d67218caea9310858ee83d9d503d888d9683` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/openssl-build 3.3.2-xcode](https://github.com/mpvkit/openssl-build/releases/download/3.3.2-xcode/Libssl.xcframework.zip) | `cc57f4dd19659ddeaff1ff440764d0b439a6a93c8c4617241ba1243aa9fe5ad7` | `11375434bcf69c36faca0911844acee00782c1e0c9dab5338336fa14018a03be` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/openssl-build 3.3.2-xcode](https://github.com/mpvkit/openssl-build/releases/download/3.3.2-xcode/Libssl.xcframework.zip) | `cc57f4dd19659ddeaff1ff440764d0b439a6a93c8c4617241ba1243aa9fe5ad7` | `88124e6871d6a523d629f70c0defadbf261efefe548a82a43ba7255cbcf32fe4` |

## Libcrypto

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/openssl-build 3.3.5](https://github.com/mpvkit/openssl-build/releases/download/3.3.5/Libcrypto.xcframework.zip) | `593283be2a90f7fd66f6e6ed331b2f099cf403e0926fe3b4ac09a7062b793965` | `413ae9da4e4dfd778f450bf4878e4b653f2386f7ed145b145b7e75ecae42b0ce` |
| ios | `ios-arm64` | [mpvkit/openssl-build 3.3.5](https://github.com/mpvkit/openssl-build/releases/download/3.3.5/Libcrypto.xcframework.zip) | `593283be2a90f7fd66f6e6ed331b2f099cf403e0926fe3b4ac09a7062b793965` | `339b3d3335baefad51940089d4598c1ee520800270bba300e84dbc1bdfb15d50` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/openssl-build 3.3.2-xcode](https://github.com/mpvkit/openssl-build/releases/download/3.3.2-xcode/Libcrypto.xcframework.zip) | `2ee7fc0fa9c7c7fbdfcad0803d34ea3143456943681fdab6cf8cf094f4253053` | `dc7952fcc514dd9e9df518225c85f60e68311bac8dd4ad3eaf2d24edf955bf6e` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/openssl-build 3.3.2-xcode](https://github.com/mpvkit/openssl-build/releases/download/3.3.2-xcode/Libcrypto.xcframework.zip) | `2ee7fc0fa9c7c7fbdfcad0803d34ea3143456943681fdab6cf8cf094f4253053` | `3b63972710b1c6fe9b672b23e2910ecd73fbfe04e3f9af11b746792e671caa1a` |

## Libass

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libass.xcframework.zip) | `a00270809a32f45fadc0d089ea724a0bf4b2c2b91bef8d872c663ce5b29eb133` | `79ef093c105b4c1990e173ca221f9916d277c8c685578dbbabb0d453ae97f71d` |
| ios | `ios-arm64` | [edde746/MPVKit 1.0.23](https://github.com/edde746/MPVKit/releases/download/1.0.23/Libass.xcframework.zip) | `a00270809a32f45fadc0d089ea724a0bf4b2c2b91bef8d872c663ce5b29eb133` | `3192d18a53b287594cb5fd7faf9df255999644be19a15d06346c28665df63242` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libass.xcframework.zip) | `1e41f5a69c74f6c6407aab84a65ccd0b34e73fa44465f488f99bf22bd61b070d` | `bc4ace98bb45d8009efc5e79979cfcb0eb03e4d687aded2fac612854bd24f745` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libass.xcframework.zip) | `1e41f5a69c74f6c6407aab84a65ccd0b34e73fa44465f488f99bf22bd61b070d` | `773050915f0bddf3ce0f6bcab71a8de3cf48a51298fa8e4f7c6242fef00bcab2` |

## Libfreetype

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfreetype.xcframework.zip) | `f2840aba1ce35e51c0595557eee82c908dac8e32108ecc0661301c06061e051c` | `3503f5d2b8466a57e40817ed1fb7ca532a42bea4460df5678b793319cae41ac3` |
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfreetype.xcframework.zip) | `f2840aba1ce35e51c0595557eee82c908dac8e32108ecc0661301c06061e051c` | `f62fcafa1750d477ab03ad294a8d5dbc6ef572efdc44ae5d8303e130e44dc1d2` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfreetype.xcframework.zip) | `f2840aba1ce35e51c0595557eee82c908dac8e32108ecc0661301c06061e051c` | `0f38a8e6889a90cb67d9ca9539aa2b42fc9d42a57358bf6e2b7f13689cbca1e0` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfreetype.xcframework.zip) | `f2840aba1ce35e51c0595557eee82c908dac8e32108ecc0661301c06061e051c` | `baf08a3551bb3befd00b5324831a93bc5d1659078da793268cf3f421b52e0db9` |

## Libfribidi

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfribidi.xcframework.zip) | `4a55513792ef7a17893875f74cc84c56f3657e8768c07a7a96f563a11dc4b743` | `ca1563af7e91826b50b1620e96fab8c69888d796c80aca48d8db175f3166af0a` |
| ios | `ios-arm64` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfribidi.xcframework.zip) | `4a55513792ef7a17893875f74cc84c56f3657e8768c07a7a96f563a11dc4b743` | `622af762f604d1c839b9643016122fb5ea28195eaede397219bca47f88430057` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfribidi.xcframework.zip) | `4a55513792ef7a17893875f74cc84c56f3657e8768c07a7a96f563a11dc4b743` | `fe9a92e354e84c93b75b30cfe1b32a568197aafac598a902dc59716b609d3796` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libfribidi.xcframework.zip) | `4a55513792ef7a17893875f74cc84c56f3657e8768c07a7a96f563a11dc4b743` | `b74795238c21fceceb22e9afbdbde7fe31c03eca4e0a18bc935806d1393cfcc7` |

## Libharfbuzz

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libharfbuzz.xcframework.zip) | `91558d8497d9d97bc11eeef8b744d104315893bfee8f17483d8002e14565f84b` | `8cfdb5c6e52728c8a791795f3e0e3375c89d48023a0826bc548ffeeef18ec333` |
| ios | `ios-arm64` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libharfbuzz.xcframework.zip) | `91558d8497d9d97bc11eeef8b744d104315893bfee8f17483d8002e14565f84b` | `b348f65695ade10b543deb6d949122bde94f0e7bac5c3a5f8246daf310412b87` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libharfbuzz.xcframework.zip) | `91558d8497d9d97bc11eeef8b744d104315893bfee8f17483d8002e14565f84b` | `6e82d8114a5e89739320c3c6cb1e27b57cb39fbd2b6ebda8b67f6d1df2dca2d0` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libharfbuzz.xcframework.zip) | `91558d8497d9d97bc11eeef8b744d104315893bfee8f17483d8002e14565f84b` | `9f06a5b8897433308430b345ad02c6e5093b3d789b4c3d28875059a30571c2e8` |

## MoltenVK

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/moltenvk-build 1.4.1](https://github.com/mpvkit/moltenvk-build/releases/download/1.4.1/MoltenVK.xcframework.zip) | `9bd1ca1e4563bacd25d6e55d37b10341d50b2601bc2684bc332188e79daa2b79` | `75b180b0d38e90c4a57b0436dc259f19c7b745f2e549d75aa8f5fe5ac248f059` |
| ios | `ios-arm64` | [mpvkit/moltenvk-build 1.4.1](https://github.com/mpvkit/moltenvk-build/releases/download/1.4.1/MoltenVK.xcframework.zip) | `9bd1ca1e4563bacd25d6e55d37b10341d50b2601bc2684bc332188e79daa2b79` | `f9f20d2125e928bf887760c6935757dcb9e2147aecebf74b470860e6fb1bc9cf` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/moltenvk-build 1.4.0-xcode](https://github.com/mpvkit/moltenvk-build/releases/download/1.4.0-xcode/MoltenVK.xcframework.zip) | `37cfd1af378058883f5c961966477cd6accf9923f0e48e0dfa2cf42a95b797fc` | `b0df6789697c2b893ba6bd0e14bdf80e23038968ccd955402025ae4176a3852a` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/moltenvk-build 1.4.0-xcode](https://github.com/mpvkit/moltenvk-build/releases/download/1.4.0-xcode/MoltenVK.xcframework.zip) | `37cfd1af378058883f5c961966477cd6accf9923f0e48e0dfa2cf42a95b797fc` | `bb0d6776598c38415617dbd7609d5323dc07625547728664260d4161143dfc3b` |

## Libshaderc_combined

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [mpvkit/libshaderc-build 2025.5.0](https://github.com/mpvkit/libshaderc-build/releases/download/2025.5.0/Libshaderc_combined.xcframework.zip) | `758047b615708575b580eb960a2d083f760a29dc462d6eaa360416c946ce433b` | `67a75ef2344e76abf68159264f5e0b4ddc686a9d22fe517a74d3a8aea942fec3` |
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/libshaderc-build 2025.5.0](https://github.com/mpvkit/libshaderc-build/releases/download/2025.5.0/Libshaderc_combined.xcframework.zip) | `758047b615708575b580eb960a2d083f760a29dc462d6eaa360416c946ce433b` | `aa90501580f24c1da36aecc351134456c12c11d77615c28584aee24ed6e84b52` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libshaderc-build 2025.4.0-xcode](https://github.com/mpvkit/libshaderc-build/releases/download/2025.4.0-xcode/Libshaderc_combined.xcframework.zip) | `dad5fe829dde498f41680f37adebac993fd7c04751042be2d79895eea5b24fb5` | `b5a4b22f221567cd3c955c0f6e0c9f35cdc487848fbe2343992bb1cfc945d608` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libshaderc-build 2025.4.0-xcode](https://github.com/mpvkit/libshaderc-build/releases/download/2025.4.0-xcode/Libshaderc_combined.xcframework.zip) | `dad5fe829dde498f41680f37adebac993fd7c04751042be2d79895eea5b24fb5` | `7a3b2699afcd55e543c3a52978455fbbda574f51f503132443fc5a4b4bdc3514` |

## lcms2

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/lcms2-build 2.17.0](https://github.com/mpvkit/lcms2-build/releases/download/2.17.0/lcms2.xcframework.zip) | `dc0dce0606f6ab6841a8ec5a6bd4448e2f3ef00661a050460f806c9393dc6982` | `42282af787ca79f0ef0ea125a01d79a9cd91ba901707f6dda583e3b4be774d95` |
| ios | `ios-arm64` | [mpvkit/lcms2-build 2.17.0](https://github.com/mpvkit/lcms2-build/releases/download/2.17.0/lcms2.xcframework.zip) | `dc0dce0606f6ab6841a8ec5a6bd4448e2f3ef00661a050460f806c9393dc6982` | `208b1e19b6ed849f1e55b4c527863a23e638e25ff2a5adc345afdcbb207e9b1b` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/lcms2-build 2.16.0-xcode](https://github.com/mpvkit/lcms2-build/releases/download/2.16.0-xcode/lcms2.xcframework.zip) | `9a08673dce386b0f75f6505ccb58df1f17421bffe035a6aebd4ab532fdc77274` | `4b296ef1fb315e2176251cb765cee340319bd04616735df7e93a350186fc699e` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/lcms2-build 2.16.0-xcode](https://github.com/mpvkit/lcms2-build/releases/download/2.16.0-xcode/lcms2.xcframework.zip) | `9a08673dce386b0f75f6505ccb58df1f17421bffe035a6aebd4ab532fdc77274` | `c0b96a5277a2d546de6a85b01454f924616d6645c5f4fa4f180db57f95064361` |

## Libplacebo

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [mpvkit/libplacebo-build 7.351.0-2512](https://github.com/mpvkit/libplacebo-build/releases/download/7.351.0-2512/Libplacebo.xcframework.zip) | `3b2bd57b82549566963effadf0891a141448d9f89c7d48fca0b8f823b854bac6` | `410cb44bc7142dca822d47c925b3696bb037db5f4f8a119b9d76c251313e6eae` |
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/libplacebo-build 7.351.0-2512](https://github.com/mpvkit/libplacebo-build/releases/download/7.351.0-2512/Libplacebo.xcframework.zip) | `3b2bd57b82549566963effadf0891a141448d9f89c7d48fca0b8f823b854bac6` | `559e5a6874ae683439371f5e8bf295c7a411a01f4334022d5a5b511810acdbfb` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libplacebo-build 7.351.0-xcode](https://github.com/mpvkit/libplacebo-build/releases/download/7.351.0-xcode/Libplacebo.xcframework.zip) | `75ec29cf670b4319509065f6c3b6acd99a220be372ac849b428e8bcba377b3f5` | `8e89f49ef863b867bbda24835972a9a73b7e23b7456a30d3dc8a31428db1b030` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libplacebo-build 7.351.0-xcode](https://github.com/mpvkit/libplacebo-build/releases/download/7.351.0-xcode/Libplacebo.xcframework.zip) | `75ec29cf670b4319509065f6c3b6acd99a220be372ac849b428e8bcba377b3f5` | `c3773849f7d5350e542db49e4103b06d5cbbe8cf5de7b9525e79da3e295389f9` |

## Libdovi

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [mpvkit/libdovi-build 3.3.2](https://github.com/mpvkit/libdovi-build/releases/download/3.3.2/Libdovi.xcframework.zip) | `e693e239808350868e79c5448ef9f02e2716bc822dd8632a41a368a1eae5ca7d` | `387abe51d13d1c0156fb742b29c48c9eddd4572487043fb56a2750e2df13ccf8` |
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/libdovi-build 3.3.2](https://github.com/mpvkit/libdovi-build/releases/download/3.3.2/Libdovi.xcframework.zip) | `e693e239808350868e79c5448ef9f02e2716bc822dd8632a41a368a1eae5ca7d` | `6789a31fde412964284a15042ad1a9b0b826a7170de7b1b051cd84e52fa0b173` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libdovi-build 3.3.1-xcode](https://github.com/mpvkit/libdovi-build/releases/download/3.3.1-xcode/Libdovi.xcframework.zip) | `20021f2644da6986ae4ee456d8f917774f7c1324532843ff795ac3034ee7c88e` | `ef7bb0c03db92139e29c0a623f8277f08ef23acbab79da5b2ff1cc126bf87b14` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libdovi-build 3.3.1-xcode](https://github.com/mpvkit/libdovi-build/releases/download/3.3.1-xcode/Libdovi.xcframework.zip) | `20021f2644da6986ae4ee456d8f917774f7c1324532843ff795ac3034ee7c88e` | `226747b41818b96d9fc75e3c8cf7cd3e926a0e42dbb08f8366e42611ea4baaf9` |

## Libunibreak

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libunibreak.xcframework.zip) | `001087c0e927ae00f604422b539898b81eb77230ea7700597b70393cd51e946c` | `4670b7007877bcb3f5a6ba84f358cfb03b433b0276dcb6efae689e94b58cc363` |
| ios | `ios-arm64` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libunibreak.xcframework.zip) | `001087c0e927ae00f604422b539898b81eb77230ea7700597b70393cd51e946c` | `80a9e889531fdfd1068a9da76b79ab7dea08302dcfc2d04ed71d9c0b97cb196a` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libunibreak.xcframework.zip) | `001087c0e927ae00f604422b539898b81eb77230ea7700597b70393cd51e946c` | `2508c6846b58504247c3e831a15afd6e326dab733c27d125cc07a2a1cb2cdd1f` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libass-build 0.17.4](https://github.com/mpvkit/libass-build/releases/download/0.17.4/Libunibreak.xcframework.zip) | `001087c0e927ae00f604422b539898b81eb77230ea7700597b70393cd51e946c` | `a630576a2e6035444e21f73bd1890d46fc1fa3b37015f8450ef7fc3995103b6c` |

## gmp

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/gnutls-build 3.8.8-xcode](https://github.com/mpvkit/gnutls-build/releases/download/3.8.8-xcode/gmp.xcframework.zip) | `019faab8625fedb38bb934fafb73a547c9cb29ccdeabfd3998256d1ea0760e2c` | `e1759dc7243238492f24ede8b81c2b50b0db733339ef2d190d9e72c28a9f5e0c` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/gnutls-build 3.8.8-xcode](https://github.com/mpvkit/gnutls-build/releases/download/3.8.8-xcode/gmp.xcframework.zip) | `019faab8625fedb38bb934fafb73a547c9cb29ccdeabfd3998256d1ea0760e2c` | `4eee20547a1de64ce8837462813249a4687be7ceb1a462efd71e422fa60ad2ef` |

## nettle

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| tvos | `tvos-arm64_arm64e` | [mpvkit/gnutls-build 3.8.8-xcode](https://github.com/mpvkit/gnutls-build/releases/download/3.8.8-xcode/nettle.xcframework.zip) | `bd4dbeea46a9abc02797c2f503d79636ee09b8a5f8ed4d2bbe2cc00e29c066cb` | `3ab3ee2f73caa673c846bfa03993acd542471bbbc307114dd0dda0f10abccbad` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/gnutls-build 3.8.8-xcode](https://github.com/mpvkit/gnutls-build/releases/download/3.8.8-xcode/nettle.xcframework.zip) | `bd4dbeea46a9abc02797c2f503d79636ee09b8a5f8ed4d2bbe2cc00e29c066cb` | `3fba195382060b5230aff4cdca1aa31554b02febb9a627363a886a2179b821cc` |

## hogweed

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| tvos | `tvos-arm64_arm64e` | [mpvkit/gnutls-build 3.8.8-xcode](https://github.com/mpvkit/gnutls-build/releases/download/3.8.8-xcode/hogweed.xcframework.zip) | `48c300eadfbe61ab08b56a08fc5b979c84839c8bba665caf6515079949db0cbf` | `a6480c91703c4e56d5fcc1f873c2cbc4fb154d96ac68b4960d55463234e262c5` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/gnutls-build 3.8.8-xcode](https://github.com/mpvkit/gnutls-build/releases/download/3.8.8-xcode/hogweed.xcframework.zip) | `48c300eadfbe61ab08b56a08fc5b979c84839c8bba665caf6515079949db0cbf` | `7f12b6b07ea2944ea80107f951a077b359e7d75ef61ee5727499f6af9ef87bb7` |

## gnutls

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/gnutls-build 3.8.8-xcode](https://github.com/mpvkit/gnutls-build/releases/download/3.8.8-xcode/gnutls.xcframework.zip) | `8be5568b3bcaa7378e470b6eb2b11f1af86b5d5637229d1d3eb725a2e0c4b9da` | `e60ba1f6437f0faa0303a779b895c174a569db868fb9e070ebf063901f48faee` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/gnutls-build 3.8.8-xcode](https://github.com/mpvkit/gnutls-build/releases/download/3.8.8-xcode/gnutls.xcframework.zip) | `8be5568b3bcaa7378e470b6eb2b11f1af86b5d5637229d1d3eb725a2e0c4b9da` | `0eb30ed3a07756511bb88e74e3acaceda9a4fd9cbe5bf99bd17b59bdecd7db83` |

## Libdav1d

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [edde746/libdav1d-build 1.5.3-neon](https://github.com/edde746/libdav1d-build/releases/download/1.5.3-neon/Libdav1d.xcframework.zip) | `7965ecf274af5448fa830bc1fec4e78257cf1d7509ed1cd95e32023b7bdff965` | `a9bb03e43bdba9d662fd05682b5d573f0883e2ac675b77aed1262b16db7e7bbf` |
| ios | `ios-arm64` | [edde746/libdav1d-build 1.5.3-neon](https://github.com/edde746/libdav1d-build/releases/download/1.5.3-neon/Libdav1d.xcframework.zip) | `7965ecf274af5448fa830bc1fec4e78257cf1d7509ed1cd95e32023b7bdff965` | `c595ac15b63f6e3f080d9d53e035ad78e42164217a41b3ab96a7ef4036d36208` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libdav1d-build 1.5.2-xcode](https://github.com/mpvkit/libdav1d-build/releases/download/1.5.2-xcode/Libdav1d.xcframework.zip) | `8a8b78e23e28ecc213232805f3c1936141fc9befe113e87234f4f897f430a532` | `583c9bd10607cb0c9fc3c8a74334c9c80607cea340fcb6aa84609f02ce2b801c` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libdav1d-build 1.5.2-xcode](https://github.com/mpvkit/libdav1d-build/releases/download/1.5.2-xcode/Libdav1d.xcframework.zip) | `8a8b78e23e28ecc213232805f3c1936141fc9befe113e87234f4f897f430a532` | `a97d6a026311de8e988729d8f60e01d169880acb7871b8029ed8317d5a369dcd` |

## Libuavs3d

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64` | [mpvkit/libuavs3d-build 1.2.1-xcode](https://github.com/mpvkit/libuavs3d-build/releases/download/1.2.1-xcode/Libuavs3d.xcframework.zip) | `1e69250279be9334cd2f6849abdc884c8e4bb29212467b6f071fdc1ac2010b6b` | `11371758bec7f3cd26cd1a314b6e8fc1df76dbbe79f4f13a4057b396162ff007` |
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/libuavs3d-build 1.2.1-xcode](https://github.com/mpvkit/libuavs3d-build/releases/download/1.2.1-xcode/Libuavs3d.xcframework.zip) | `1e69250279be9334cd2f6849abdc884c8e4bb29212467b6f071fdc1ac2010b6b` | `5f2c4b617c8b5051c06c771ccdd9d3b8bb5bd4b3373877440fb084329d03708f` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libuavs3d-build 1.2.1-xcode](https://github.com/mpvkit/libuavs3d-build/releases/download/1.2.1-xcode/Libuavs3d.xcframework.zip) | `1e69250279be9334cd2f6849abdc884c8e4bb29212467b6f071fdc1ac2010b6b` | `bd66184a61a2d170e18a1692010b77cf0c11e87b8f9428d2505806c663d46b77` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libuavs3d-build 1.2.1-xcode](https://github.com/mpvkit/libuavs3d-build/releases/download/1.2.1-xcode/Libuavs3d.xcframework.zip) | `1e69250279be9334cd2f6849abdc884c8e4bb29212467b6f071fdc1ac2010b6b` | `0a30f1e98cec9ae9b66e6ada267332f8abd3b66af7f1f0e8af855b43da640777` |

## Libuchardet

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/libuchardet-build 0.0.8-xcode](https://github.com/mpvkit/libuchardet-build/releases/download/0.0.8-xcode/Libuchardet.xcframework.zip) | `503202caa0dafb6996b2443f53408a713b49f6c2d4a26d7856fd6143513a50d7` | `10001ce8c72bb1bcc142281bf25763cca1b2bc305e6a7dfeb1277c808b23d7ed` |
| ios | `ios-arm64` | [mpvkit/libuchardet-build 0.0.8-xcode](https://github.com/mpvkit/libuchardet-build/releases/download/0.0.8-xcode/Libuchardet.xcframework.zip) | `503202caa0dafb6996b2443f53408a713b49f6c2d4a26d7856fd6143513a50d7` | `9fdd9567a1bc5cd4952d7353a46ae8d3b7ceba352f73326d556a1d6842cdf4bd` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libuchardet-build 0.0.8-xcode](https://github.com/mpvkit/libuchardet-build/releases/download/0.0.8-xcode/Libuchardet.xcframework.zip) | `503202caa0dafb6996b2443f53408a713b49f6c2d4a26d7856fd6143513a50d7` | `fb3c2aa3cc0c3886d2297af5013fc3134d70047d49294bd98551a6f44646c319` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libuchardet-build 0.0.8-xcode](https://github.com/mpvkit/libuchardet-build/releases/download/0.0.8-xcode/Libuchardet.xcframework.zip) | `503202caa0dafb6996b2443f53408a713b49f6c2d4a26d7856fd6143513a50d7` | `dca3e07c298f43f939cdf89101d14696d7f4fb6d2295a5bb13b370b783bfb64f` |

## Libbluray

| side | slice | source release | zip SHA-256 | binary SHA-256 |
|---|---|---|---|---|
| ios | `ios-arm64_x86_64-simulator` | [mpvkit/libbluray-build 1.4.0](https://github.com/mpvkit/libbluray-build/releases/download/1.4.0/Libbluray.xcframework.zip) | `bc037d34e2b0b5ab7f202fb371f5fb298136cc66fdf406c2172185d06f53f18d` | `c03dd901b3a5025b28c26e6b54e784a1ec359282f9cd04a0ad3768252b7e43f1` |
| ios | `ios-arm64` | [mpvkit/libbluray-build 1.4.0](https://github.com/mpvkit/libbluray-build/releases/download/1.4.0/Libbluray.xcframework.zip) | `bc037d34e2b0b5ab7f202fb371f5fb298136cc66fdf406c2172185d06f53f18d` | `8ba1ac333b59edb404f7e8973ae3e863363d362488c0d7e6a38266d6d84606ab` |
| tvos | `tvos-arm64_x86_64-simulator` | [mpvkit/libbluray-build 1.3.4-xcode](https://github.com/mpvkit/libbluray-build/releases/download/1.3.4-xcode/Libbluray.xcframework.zip) | `24d313a3a8808b95bd9bda7338ff9ec2141748cc172920b7733a435b2f39a690` | `87e616a22c6061e0ed7edaacc0dd06abeeb8f501579d13aeff82ba5789f89ae1` |
| tvos | `tvos-arm64_arm64e` | [mpvkit/libbluray-build 1.3.4-xcode](https://github.com/mpvkit/libbluray-build/releases/download/1.3.4-xcode/Libbluray.xcframework.zip) | `24d313a3a8808b95bd9bda7338ff9ec2141748cc172920b7733a435b2f39a690` | `2af5e53440c23a111ef55ccdebcfcc12c4fe7e6879b627d70f862bc3bb16bd9e` |
