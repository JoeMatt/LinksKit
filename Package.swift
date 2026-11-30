// swift-tools-version: 5.9
import Foundation
import PackageDescription

let binaryRelease: (version: String, checksums: [String: String])? = ("1.2.1", ["LinksKit": "04768573b07cac28902df59583b02d93785a0b8b171444166fc8919eba91d783"])
let environment = ProcessInfo.processInfo.environment
let buildFromSource = binaryRelease == nil || environment["PV_BUILD_FROM_SOURCE"] != nil
let libraryType: Product.Library.LibraryType? = environment["PV_XCFRAMEWORK_BUILD"] == nil ? nil : .dynamic

let binaryTargets: [Target] = binaryRelease.map { release in
   release.checksums.map { module, checksum in
      .binaryTarget(
         name: module,
         url: "https://github.com/JoeMatt/LinksKit/releases/download/\(release.version)/\(module).xcframework.zip",
         checksum: checksum
      )
   }
} ?? []

let package = Package(
   name: "LinksKit",
   defaultLocalization: "en",
   platforms: [.iOS(.v16), .macOS(.v13), .tvOS(.v17), .visionOS(.v1), .watchOS(.v9)],
   products: [.library(name: "LinksKit", type: buildFromSource ? libraryType : nil, targets: ["LinksKit"])],
   targets: buildFromSource ? [.target(name: "LinksKit", resources: [.process("Localizable.xcstrings")])] : binaryTargets
)
