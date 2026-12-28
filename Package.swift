// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "AirPodsMotionHelper",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "AirPodsMotionHelper", targets: ["AirPodsMotionHelper"])
    ],
    targets: [
        .target(name: "AirPodsMotionHelper")
    ]
)
