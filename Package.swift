// swift-tools-version:5.9
// Cosmote ID SDK 4.0.1-beta.1 for iOS and tvOS. Built with Xcode 27.2.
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
        .binaryTarget(name: "CosmoteIDiOS", url: "https://libraries.thinkdesquared.com/CosmoteID/4.0.1-beta.1/CosmoteIDiOS.xcframework.zip", checksum: "bc7b92112a433f63e8d75945412645fb2b2d16202b8f53502a3eda605ef93e4d"),
        .binaryTarget(name: "CosmoteIDKotliniOS", url: "https://libraries.thinkdesquared.com/CosmoteID/4.0.1-beta.1/CosmoteIDKotliniOS.xcframework.zip", checksum: "a5b946e8393cabefbfc4dea4cbf5abbca717f99e0447ed84304cd01e06604240"),
        .binaryTarget(name: "CosmoteIDtvOS", url: "https://libraries.thinkdesquared.com/TelekomID-tvOS/4.0.1-beta.1/CosmoteIDtvOS.xcframework.zip", checksum: "47903af8adb0639c93b93e324c5b3b963085178875f1f37992775310bb458540"),
        .binaryTarget(name: "CosmoteIDKotlintvOS", url: "https://libraries.thinkdesquared.com/TelekomID-tvOS/4.0.1-beta.1/CosmoteIDKotlintvOS.xcframework.zip", checksum: "ceef2bb80253d67f310e0986152b04b7fb3fc2a83e3b0e22c59708bceab5e6cc"),
        .target(name: "CosmoteIDLink", dependencies: [
            .target(name: "CosmoteIDiOS", condition: .when(platforms: [.iOS])),
            .target(name: "CosmoteIDKotliniOS", condition: .when(platforms: [.iOS])),
            .target(name: "CosmoteIDtvOS", condition: .when(platforms: [.tvOS])),
            .target(name: "CosmoteIDKotlintvOS", condition: .when(platforms: [.tvOS])),
        ], path: "Sources/CosmoteIDLink")
    ]
)
