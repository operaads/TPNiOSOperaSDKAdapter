// swift-tools-version: 5.9
//
// TPNiOSOperaSDKAdapter 的 Swift Package Manager 配置
//
// 版本号规则：SPM 只支持三段语义化版本，适配器版本 A.B.C.D 映射为 SPM 版本 A.B.(C×100+D)，
// 例如 2.16.1.0 -> 2.16.100、2.16.0.1 -> 2.16.1。四段 tag 仍供 CocoaPods 使用。
//
// 适配器为静态库，由聚合平台在运行时按类名加载，集成方需在 Other Linker Flags 中添加 -ObjC。

import PackageDescription

let package = Package(
    name: "TPNiOSOperaSDKAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(
            name: "TPNiOSOperaSDKAdapter",
            targets: ["TPNiOSOperaSDKAdapterTarget"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/operaads/iOS-sdk", exact: "2.16.1"),
        .package(url: "https://github.com/topon-packages/TPNiOS_SPM", "6.5.86"..<"7.0.0"),
    ],
    targets: [
        .target(
            name: "TPNiOSOperaSDKAdapterTarget",
            dependencies: [
                .target(name: "OpAdxAdapterTopon"),
                .product(name: "OpAdxSdk", package: "iOS-sdk"),
                .product(name: "TPNiOS", package: "TPNiOS_SPM"),
            ],
            path: "Sources/TPNiOSOperaSDKAdapterTarget"
        ),
        .binaryTarget(
            name: "OpAdxAdapterTopon",
            path: "OpAdxAdapterTopon.xcframework"
        ),
    ]
)
