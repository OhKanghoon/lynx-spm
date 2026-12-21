// swift-tools-version: 5.9

import PackageDescription

let prebuildTag = "4.3.0-1"

/// A static framework released by lynx-prebuild without debug info.
func prebuilt(_ name: String, checksum: String) -> Target {
  .binaryTarget(
    name: name,
    url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/\(prebuildTag)/\(name).xcframework.zip",
    checksum: checksum
  )
}

let package = Package(
  name: "Lynx",
  platforms: [.iOS(.v15)],
  products: [
    .library(
      name: "Lynx",
      targets: [
        "Lynx",
        "LynxBase",
        "LynxServiceAPI",
        "LynxPackageSupport",
      ]
    ),
    .library(
      name: "PrimJS",
      targets: ["PrimJS"]
    ),
    .library(
      name: "LynxDevtool",
      targets: [
        "LynxService",
        "BaseDevtool",
        "DebugRouter",
        "LynxDevtool",
      ]
    ),
    .library(
      name: "XElement",
      targets: ["XElement"]
    ),
  ],
  targets: [
    prebuilt("Lynx", checksum: "bbb5aab47bf4cbcf546d13e684e8231afb7d48fbd5a0690689e5a6f189502295"),
    prebuilt("LynxBase", checksum: "1849e73b304b063f65fcb6fe387fc26339a83c32dad7b46a474cc031a5d58d73"),
    prebuilt("LynxServiceAPI", checksum: "94c086360dba46bb347e0a379e8d2763177bc5a079ab3631633f76ff25ab40ef"),
    prebuilt("PrimJS", checksum: "7e96ef219fc56c9b4b15d504deb8f6236d40deba5caa23c8f4ee5e30afdad2e5"),
    prebuilt("BaseDevtool", checksum: "ae5ee464975ae4fb3bad0e84eadaeb265f904699283f97d282d023cca635b53c"),
    prebuilt("DebugRouter", checksum: "3ef7e5d7bfa98e726010e6bfd10a3ea2ad19fb7dd1000caab12d53fa537d4255"),
    prebuilt("LynxDevtool", checksum: "e771949accbf59d73c6a0797a539162d2fd5555a4db29c403fcb563e2f9bdbef"),
    prebuilt("LynxService", checksum: "6a30777bf41391d644a41d181a216bc14102ca3d01b92e4b879ff6998b1b56be"),
    prebuilt("XElement", checksum: "48d274015daeac7143783492d87256f40beeaf0d207521e42a3d5080a01fef4f"),
    .target(
      name: "LynxPackageSupport",
      resources: [
        .copy("Resources/LynxResources.bundle"),
        .copy("Resources/LynxDebugResources.bundle"),
        .copy("Resources/LynxBaseDevToolResources.bundle"),
      ],
      linkerSettings: [
        .linkedFramework("AVFoundation"),
        .linkedFramework("Accelerate"),
        .linkedFramework("AudioToolbox"),
        .linkedFramework("CoreGraphics"),
        .linkedFramework("CoreImage"),
        .linkedFramework("CoreMedia"),
        .linkedFramework("CoreTelephony"),
        .linkedFramework("CoreText"),
        .linkedFramework("IOKit"),
        .linkedFramework("ImageIO"),
        .linkedFramework("JavaScriptCore"),
        .linkedFramework("MapKit"),
        .linkedFramework("NaturalLanguage"),
        .linkedFramework("Network"),
        .linkedFramework("QuartzCore"),
        .linkedFramework("Security"),
        .linkedFramework("SystemConfiguration"),
        .linkedFramework("UIKit"),
        .linkedFramework("VideoToolbox"),
        .linkedFramework("WebKit"),
        .linkedLibrary("c++"),
        .linkedLibrary("iconv"),
        .linkedLibrary("icucore"),
        .linkedLibrary("z"),
      ]
    ),
  ]
)
