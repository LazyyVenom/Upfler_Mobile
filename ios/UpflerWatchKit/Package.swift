// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "UpflerWatchKit",
    platforms: [.watchOS(.v10), .macOS(.v14)],
    products: [.library(name: "UpflerWatchKit", targets: ["UpflerWatchKit"])],
    targets: [
        .target(name: "UpflerWatchKit"),
        .testTarget(name: "UpflerWatchKitTests", dependencies: ["UpflerWatchKit"]),
    ]
)
