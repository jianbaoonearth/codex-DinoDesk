// swift-tools-version: 6.1

import PackageDescription

let package = Package(
    name: "DinoDesk",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .library(name: "DinoDesk", targets: ["DinoDesk"]),
        .executable(name: "DinoDeskApp", targets: ["DinoDeskApp"]),
        .executable(name: "DinoDeskSmoke", targets: ["DinoDeskSmoke"])
    ],
    targets: [
        .target(
            name: "DinoDesk",
            path: "DinoDesk"
        ),
        .executableTarget(
            name: "DinoDeskApp",
            dependencies: ["DinoDesk"],
            path: "DinoDeskApp"
        ),
        .executableTarget(
            name: "DinoDeskSmoke",
            dependencies: ["DinoDesk"],
            path: "Tools/DinoDeskSmoke"
        ),
        .testTarget(
            name: "DinoDeskTests",
            dependencies: ["DinoDesk"],
            path: "DinoDeskTests"
        )
    ]
)
