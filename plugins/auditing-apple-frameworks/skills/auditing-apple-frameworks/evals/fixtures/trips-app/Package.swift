// swift-tools-version: 5.9
import AppleProductTypes
import PackageDescription

let package = Package(
    name: "Trips",
    platforms: [.iOS("17.0")],
    products: [
        .iOSApplication(
            name: "Trips",
            targets: ["Trips"],
            displayVersion: "1.0",
            bundleVersion: "1",
            supportedDeviceFamilies: [.phone],
            supportedInterfaceOrientations: [.portrait]
        )
    ],
    targets: [.executableTarget(name: "Trips", path: "Sources")]
)
