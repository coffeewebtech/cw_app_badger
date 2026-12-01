// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "cw_app_badger",
    platforms: [
        .iOS("15.0")
    ],
    products: [
        .library(name: "cw-app-badger", targets: ["cw_app_badger"])
    ],
    dependencies: [],
    targets: [
        .target(
            name: "cw_app_badger",
            dependencies: [],
            resources: [
                .process("PrivacyInfo.xcprivacy"),
            ]
        )
    ]
)
