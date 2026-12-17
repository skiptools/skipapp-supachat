// swift-tools-version: 6.1
// This is a Skip (https://skip.dev) package.
import PackageDescription

let package = Package(
    name: "skipapp-supachat",
    defaultLocalization: "en",
    platforms: [.iOS(.v17), .macOS(.v14), .tvOS(.v17), .watchOS(.v10), .macCatalyst(.v17)],
    products: [
        .library(name: "Supachat", type: .dynamic, targets: ["Supachat"]),
        .library(name: "SupachatModel", type: .dynamic, targets: ["SupachatModel"]),
    ],
    dependencies: [
        .package(url: "https://github.com/skiptools/skip.git", from: "1.5.6"),
        .package(url: "https://github.com/skiptools/skip-fuse-ui.git", from: "1.0.0"),
        .package(url: "https://github.com/skiptools/skip-keychain.git", "0.0.0"..<"2.0.0"),
        .package(url: "https://github.com/skiptools/skip-fuse.git", from: "1.0.0"),
        .package(url: "https://github.com/supabase/supabase-swift.git", from: "2.26.1")
    ],
    targets: [
        .target(name: "Supachat", dependencies: [
            "SupachatModel",
            .product(name: "SkipFuseUI", package: "skip-fuse-ui")
        ], resources: [.process("Resources")], plugins: [.plugin(name: "skipstone", package: "skip")]),
        .target(name: "SupachatModel", dependencies: [
            .product(name: "SkipKeychain", package: "skip-keychain"),
            .product(name: "SkipFuse", package: "skip-fuse"),
            .product(name: "Supabase", package: "supabase-swift")
        ], resources: [.process("Resources")], plugins: [.plugin(name: "skipstone", package: "skip")]),
    ],
    swiftLanguageModes: [.v5]
)
