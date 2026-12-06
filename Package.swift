// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapacitorCommunityKeepAwake",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapacitorCommunityKeepAwake",
            targets: ["KeepAwakePlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "KeepAwakePlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/KeepAwakePlugin"),
        .testTarget(
            name: "KeepAwakePluginTests",
            dependencies: ["KeepAwakePlugin"],
            path: "ios/Tests/KeepAwakePluginTests")
    ]
)
