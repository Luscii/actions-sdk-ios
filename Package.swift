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
            url: "https://github.com/Luscii/actions-sdk-ios/releases/download/2.5.0-beta.2/Actions.xcframework.zip",
            checksum: "1d677647b199c63ca5ab6a96be226390cb7f68f35a4bdf3f65c08934fde8a2ee"
        ),
        .binaryTarget(
            name: "Centraal",
            url: "https://github.com/Luscii/actions-sdk-ios/releases/download/2.5.0-beta.2/Centraal.xcframework.zip",
            checksum: "f69dab187a651be9cca96a175d86b617cac0a01733bb536ec8cae63c36fd7e40"
        ),
        .binaryTarget(
            name: "HTTPii",
            url: "https://github.com/Luscii/actions-sdk-ios/releases/download/2.5.0-beta.2/HTTPii.xcframework.zip",
            checksum: "42c67ed69ab56f49a03e114496a640bdd8ebeb39784b728daba5aefe3a42ff91"
        ),
        .binaryTarget(
            name: "Measurements",
            url: "https://github.com/Luscii/actions-sdk-ios/releases/download/2.5.0-beta.2/Measurements.xcframework.zip",
            checksum: "aec19848713ad5aa642694413ac52f4c085909b5d4ea2fb8d82963fac28a305a"
        ),
        .target(
            name: "ActionsKit",
            dependencies: ["Actions", "Centraal", "HTTPii", "Measurements"]
        ),
    ]
)
