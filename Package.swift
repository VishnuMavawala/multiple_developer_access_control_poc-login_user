// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Login",
    platforms: [
        .iOS(.v15),
        .macOS(.v12)
    ],
    products: [
    .library(name: "Login", targets: ["Login"])
],
    dependencies: [],
    targets: [
        .target(
            name: "Login",
            dependencies: [],
            path: "Login"
        )
    ]
)
