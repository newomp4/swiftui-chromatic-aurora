// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "ChromaticAurora",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "ChromaticAurora", targets: ["ChromaticAurora"]),
    ],
    targets: [
        .target(name: "ChromaticAurora"),
    ]
)
