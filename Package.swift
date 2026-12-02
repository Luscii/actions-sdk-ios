// swift-tools-version: 5.10

import PackageDescription

let package = Package(
    name: "ActionsKit",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "ActionsKit",
            targets: ["ActionsKit"]
        )
    ],
    targets: [
        .binaryTarget(
            name: "Actions",
            url: "https://github.com/Luscii/actions-sdk-ios/releases/download/2.5.0-beta.1/Actions.xcframework.zip",
            checksum: "b7b07c02695ed0c70597ab09fe822298f1e9cdb367f2367106146adce161fe75"
        ),
        .binaryTarget(
            name: "Centraal",
            url: "https://github.com/Luscii/actions-sdk-ios/releases/download/2.5.0-beta.1/Centraal.xcframework.zip",
            checksum: "5530e29a693bcff400b8f5e8168d003221afb0b259eb382fa1822536880de5c9"
        ),
        .binaryTarget(
            name: "HTTPii",
            url: "https://github.com/Luscii/actions-sdk-ios/releases/download/2.5.0-beta.1/HTTPii.xcframework.zip",
            checksum: "4f2fd0aa2a84d2e7922ade3d2466d0b6eb12ed3ec730ee30ed3850ce9766a8d3"
        ),
        .binaryTarget(
            name: "Measurements",
            url: "https://github.com/Luscii/actions-sdk-ios/releases/download/2.5.0-beta.1/Measurements.xcframework.zip",
            checksum: "3a148912e2b58943c8a71db4167a5846b1746f4d9c21e4893fd213f9e40fde37"
        ),
        .target(
            name: "ActionsKit",
            dependencies: ["Actions", "Centraal", "HTTPii", "Measurements"]
        ),
    ]
)
