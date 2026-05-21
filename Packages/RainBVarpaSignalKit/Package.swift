// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "RainBVarpaSignalKit",
    platforms: [
        .iOS(.v16),
        .macOS(.v10_15)
    ],
    products: [
        .library(
            name: "RainBVarpaSignalKit",
            targets: ["RainBVarpaSignalKit"]
        )
    ],
    targets: [
        .target(name: "RainBVarpaSignalKit")
    ]
)
