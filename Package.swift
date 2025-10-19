// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "ViewerSession",
    products: [
        .library( name: "ViewerSession", targets: ["ViewerSession"]),
    ],
    targets: [
        .target(name: "ViewerSession"),
    ],
)
