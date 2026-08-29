// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "LoginApp",
    platforms: [.iOS(.v26), .watchOS(.v26), .tvOS(.v26), .macOS(.v26)],
    products: [
        .library(
            name: "LoginApp",
            targets: ["LoginApp"]
        )
    ],
    dependencies: [
        .package(
            url: "https://github.com/brennobemoura/navigation-kit.git",
            from: "1.0.0"
        ),
        .package(
            url: "https://github.com/pointfreeco/swift-composable-architecture.git",
            from: "1.26.2"
        ),
        .package(
            url: "https://github.com/hmlongco/Factory.git",
            from: "3.3.2"
        ),
        .package(
            url: "https://github.com/request-dl/request-dl-nio.git",
            from: "4.1.2"
        ),
        .package(path: "../../Modules/SuperKit"),
        .package(path: "../../Modules/SuperUI")
    ],
    targets: [
        // MARK: - Core targets
        .target(
            name: "LoginDomain",
            dependencies: [
                .product(name: "FactoryKit", package: "Factory"),
                "SuperKit"
            ]
        ),
        .target(
            name: "LoginData",
            dependencies: [
                .product(name: "FactoryKit", package: "Factory"),
                "SuperKit",
                "LoginDomain"
            ]
        ),
        .target(
            name: "LoginStorage",
            dependencies: [
                .product(name: "FactoryKit", package: "Factory"),
                "SuperKit",
                "LoginDomain",
                "LoginData"
            ]
        ),
        .target(
            name: "LoginNetworking",
            dependencies: [
                .product(name: "FactoryKit", package: "Factory"),
                "SuperKit",
                "LoginDomain",
                "LoginData",
                .product(name: "RequestDL", package: "request-dl-nio")
            ]
        ),
        .target(
            name: "LoginScenes",
            dependencies: [
                .product(name: "NavigationKit", package: "navigation-kit"),
                .product(name: "ComposableArchitecture", package: "swift-composable-architecture"),
                .product(name: "FactoryKit", package: "Factory"),
                "SuperKit",
                "SuperUI",
                "LoginDomain"
            ]
        ),
        // MARK: - Features targets
        .target(
            name: "CoreFeature",
            dependencies: [
                .product(name: "NavigationKit", package: "navigation-kit"),
                .product(name: "ComposableArchitecture", package: "swift-composable-architecture"),
                .product(name: "FactoryKit", package: "Factory"),
                "SuperKit",
                "SuperUI",
                "LoginDomain",
                "LoginScenes",
            ],
            path: "Sources/Features/CoreFeature"
        ),
        // MARK: - App target
        .target(
            name: "LoginApp",
            dependencies: [
                .product(name: "NavigationKit", package: "navigation-kit"),
                .product(name: "ComposableArchitecture", package: "swift-composable-architecture"),
                .product(name: "FactoryKit", package: "Factory"),
                "SuperKit",
                "SuperUI",

                "LoginDomain",
                "LoginData",
                "LoginStorage",
                "LoginNetworking",
                "LoginScenes",

                "CoreFeature"
            ]
        )
    ]
)
