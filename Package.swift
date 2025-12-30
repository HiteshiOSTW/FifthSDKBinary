// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "FifthSDK",
    platforms: [.iOS(.v12)],
    products: [
        .library(name: "FifthSDK", targets: ["FifthSDK"])
    ],
    targets: [
        .binaryTarget(
            name: "FifthSDK",
            path: "FifthSDK.xcframework"
        )
    ]
)
