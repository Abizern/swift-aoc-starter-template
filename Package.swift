// swift-tools-version: 6.4
import PackageDescription

let dependencies: [Target.Dependency] = [
  .product(name: "Algorithms", package: "swift-algorithms"),
  .product(name: "ArgumentParser", package: "swift-argument-parser"),
  .product(name: "Collections", package: "swift-collections"),
  .product(name: "Parsing", package: "swift-parsing"),
]

let package = Package(
  name: "AdventOfCode",
  platforms: [.macOS(.v15)],
  dependencies: [
    .package(
      url: "https://github.com/apple/swift-algorithms.git", .upToNextMinor(from: "1.2.0"),
    ),
    .package(
      url: "https://github.com/apple/swift-argument-parser.git", .upToNextMinor(from: "1.8.0"),
    ),
    .package(
      url: "https://github.com/apple/swift-collections.git", .upToNextMinor(from: "1.7.0"),
    ),
    .package(
      url: "https://github.com/pointfreeco/swift-parsing", .upToNextMinor(from: "0.15.3"),
    ),
    .package(path: "NewDayPlugin"),
  ],
  targets: [
    .executableTarget(
      name: "AdventOfCode",
      dependencies: dependencies,
      resources: [.copy("Data")],
    ),
    .testTarget(
      name: "AdventOfCodeTests",
      dependencies: ["AdventOfCode"],
    ),
  ],
)
