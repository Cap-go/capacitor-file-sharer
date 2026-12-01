// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorFileSharer",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorFileSharer",
            targets: ["FileSharerPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "FileSharerPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/FileSharerPlugin"),
        .testTarget(
            name: "FileSharerPluginTests",
            dependencies: ["FileSharerPlugin"],
            path: "ios/Tests/FileSharerPluginTests")
    ]
)
