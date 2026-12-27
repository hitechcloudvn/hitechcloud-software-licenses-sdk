// swift-tools-version:5.9
// Swift Package for the HiTechCloud Software Licenses SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudSoftwareLicenses",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudSoftwareLicenses", targets: ["HiTechCloudSoftwareLicenses"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudSoftwareLicenses",
            path: "swift/Sources/HiTechCloudSoftwareLicenses"
        ),
        .testTarget(
            name: "HiTechCloudSoftwareLicensesTests",
            dependencies: ["HiTechCloudSoftwareLicenses"],
            path: "swift/Tests/HiTechCloudSoftwareLicensesTests"
        ),
        .executableTarget(
            name: "HiTechCloudSoftwareLicensesExample",
            dependencies: ["HiTechCloudSoftwareLicenses"],
            path: "swift/Examples/Basic"
        ),
    ]
)
