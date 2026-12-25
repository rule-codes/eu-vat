// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "eu-vat",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "EU VAT", targets: ["EU VAT"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/eu-publications", branch: "main")
    ],
    targets: [
        .target(
            name: "EU VAT",
            dependencies: [
                .product(name: "EU", package: "eu-publications")
            ]
        ),
        .testTarget(
            name: "EU VAT Tests",
            dependencies: [
                .target(name: "EU VAT")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
