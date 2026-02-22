// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "PoPS",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "PoPSCore",
            targets: ["PoPSCore"]
        ),
    ],
    dependencies: [
        // NFC passport reading
        // ZK proof generation dependencies will be added as they stabilize
    ],
    targets: [
        .target(
            name: "PoPSCore",
            dependencies: [],
            path: "PoPS/Core"
        ),
        .testTarget(
            name: "PoPSCoreTests",
            dependencies: ["PoPSCore"],
            path: "Tests"
        ),
    ]
)
