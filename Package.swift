// swift-tools-version: 5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "LearnSwift",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .executable(
            name: "LearnSwift",
            targets: ["LearnSwift"])
    ],
    targets: [
        .executableTarget(
            name: "LearnSwift",
            path: "Sources")
    ]
)
