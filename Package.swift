// swift-tools-version:5.9
// Cosmote ID SDK 4.0.1 for iOS and tvOS. Built with Xcode 27.3.
// Generated with each release — do not edit by hand.
import PackageDescription

let package = Package(
    name: "CosmoteID",
    platforms: [ .iOS(.v14), .tvOS(.v17) ],
    products: [
        // One library for both platforms. CosmoteIDLink links the binaries of the platform being
        // built and no other. (SPM still downloads all four zips when it resolves the package.)
        // Their modules are CosmoteID and CosmoteIDKotlin on both platforms.
        .library(name: "CosmoteID", targets: ["CosmoteIDLink"])
    ],
    targets: [
        .binaryTarget(name: "CosmoteIDiOS", url: "https://libraries.thinkdesquared.com/CosmoteID/4.0.1/CosmoteIDiOS.xcframework.zip", checksum: "c54c1bc16fedd5c270da571a83a38d6b5fd3934b68605e9016e39e60795e6268"),
        .binaryTarget(name: "CosmoteIDKotliniOS", url: "https://libraries.thinkdesquared.com/CosmoteID/4.0.1/CosmoteIDKotliniOS.xcframework.zip", checksum: "0957c45a9b287e6d5c79ac7e08077ae6dc21a16936d092624334ea15110d0be1"),
        .binaryTarget(name: "CosmoteIDtvOS", url: "https://libraries.thinkdesquared.com/TelekomID-tvOS/4.0.1/CosmoteIDtvOS.xcframework.zip", checksum: "8500d265fea6449575be046198e485bdd490e17a47a72550a4f20419842180d1"),
        .binaryTarget(name: "CosmoteIDKotlintvOS", url: "https://libraries.thinkdesquared.com/TelekomID-tvOS/4.0.1/CosmoteIDKotlintvOS.xcframework.zip", checksum: "f7822ce14bc47f952d13552b3a9131072cf31e7f4f0a1f7b310deadf3b266408"),
        .target(name: "CosmoteIDLink", dependencies: [
            .target(name: "CosmoteIDiOS", condition: .when(platforms: [.iOS])),
            .target(name: "CosmoteIDKotliniOS", condition: .when(platforms: [.iOS])),
            .target(name: "CosmoteIDtvOS", condition: .when(platforms: [.tvOS])),
            .target(name: "CosmoteIDKotlintvOS", condition: .when(platforms: [.tvOS])),
        ], path: "Sources/CosmoteIDLink")
    ]
)
