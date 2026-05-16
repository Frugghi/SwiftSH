// swift-tools-version: 5.8
import PackageDescription

let package = Package(
    name: "SwiftSH",
    platforms: [
        .macOS(.v13), // You can change this if you want iOS support
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "SwiftSH",
            targets: ["SwiftSH"]
        ),
    ],
    dependencies: [
        // Add dependencies if needed, for example SwiftNIO
        .package(url: "https://github.com/MyTechBlitz3000/SwiftSH.git", from: "1.0.0")
    ],
    targets: [
        .target(
            name: "SwiftSH",
            dependencies: [
                .product(name: "NIO", package: "swift-nio") // Example: adjust if you use NIO
            ],
            path: ".", // The root folder has the SwiftSH.swift file
            exclude: ["Tests", "README.md", "LICENSE.md"], // exclude non-source files
            sources: ["SwiftSH.swift"], // all main source files here
            publicHeadersPath: nil
        ),
        .testTarget(
            name: "SwiftSHTests",
            dependencies: ["SwiftSH"],
            path: "Tests" // Create this folder if you want tests
        )
    ]
)
