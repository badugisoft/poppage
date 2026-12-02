// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "PopPage",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "PopPage", targets: ["PopPage"])
    ],
    dependencies: [
        .package(url: "https://github.com/sparkle-project/Sparkle", from: "2.6.0")
    ],
    targets: [
        .executableTarget(
            name: "PopPage",
            dependencies: [
                .product(name: "Sparkle", package: "Sparkle")
            ],
            path: "Sources/PopPage",
            swiftSettings: [
                .swiftLanguageMode(.v5)
            ]
        )
    ]
)
