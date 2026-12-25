// swift-tools-version: 5.9
import PackageDescription

let package = Package(
  name: "AdSurgeADNAdapterForTopOn",
  platforms: [
    .iOS(.v12)
  ],
  products: [
    .library(
      name: "AdSurgeADNAdapterForTopOn",
      targets: ["AdSurgeADNAdapterForTopOnTarget"]
    )
  ],
  dependencies: [
    .package(url: "https://github.com/ODCFrontend/adsurge-adn-ios.git", exact: "2.1.0"),
  ],
  targets: [
    .target(
      name: "AdSurgeADNAdapterForTopOnTarget",
      dependencies: [
        .target(name: "AdSurgeADNAdapterForTopOn"),
        .product(name: "AdSurgeSDK", package: "adsurge-adn-ios"),
      ],
      path: "AdSurgeADNAdapterForTopOnTarget"
    ),
    .binaryTarget(
      name: "AdSurgeADNAdapterForTopOn",
      url:
        "https://github.com/ODCFrontend/adsurge-topon-adapter-ios/releases/download/2.1.0/AdSurgeADNAdapterForTopOn.zip",
      checksum: "3c9ac7564bae2f88734c11044a15c1eed94bf15b4ec92edcc46dcc5f2bc93bbb"
    ),
  ]
)
