// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MultichainMemoAddressValidator",
    platforms: [
        .macOS(.v12),
        .iOS(.v15),
        .tvOS(.v15),
        .watchOS(.v8)
    ],
    products: [
        .library(
            name: "MultichainMemoAddressValidator",
            targets: ["MultichainMemoAddressValidator"]
        )
    ],
    targets: [
        .target(
            name: "MultichainMemoAddressValidator",
            dependencies: []
        ),
        .testTarget(
            name: "MultichainMemoAddressValidatorTests",
            dependencies: ["MultichainMemoAddressValidator"]
        )
    ]
)
