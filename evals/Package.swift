// swift-tools-version: 6.1
import PackageDescription

let package = Package(
    name: "nitpick-eval",
    platforms: [.macOS("26.0")],
    targets: [
        .executableTarget(name: "nitpick-eval", path: "Sources/nitpick-eval")
    ]
)
