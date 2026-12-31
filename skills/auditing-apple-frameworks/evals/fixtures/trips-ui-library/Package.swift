// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "TripsUI",
    platforms: [.iOS(.v17)],
    products: [.library(name: "TripsUI", targets: ["TripsUI"])],
    targets: [.target(name: "TripsUI", path: "Sources")]
)
