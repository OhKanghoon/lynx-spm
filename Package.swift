// swift-tools-version: 5.9

import PackageDescription

let lynxVersion = "4.3.0"
let prebuildTag = "4.3.0"

/// A framework from lynx-family's own release, with the checksum lynx-spm publishes for it.
func official(_ name: String, checksum: String) -> Target {
  .binaryTarget(
    name: name,
    url: "https://github.com/lynx-family/lynx/releases/download/\(lynxVersion)/\(name)-\(lynxVersion).xcframework.zip",
    checksum: checksum
  )
}

/// A static framework built by lynx-prebuild against the official frameworks above.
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
    official("Lynx", checksum: "a005e813614bfbca76e5f74026b8f52ccebd7e87f1c597e3dea44b2a25c3a792"),
    official("LynxBase", checksum: "376ba5223aef6c30103ee3d447b4c3e5e8557736a43341f9d137167c24fca5fd"),
    official("LynxServiceAPI", checksum: "d7920f1a70ef6bff69122ff84e06fcd06e640c92fa6a1c2dab29569e48b7b6d5"),
    official("PrimJS", checksum: "215e13a5acf47cd25a9c8482387e1dc720af197d2a09665c7e8b4e4d8f1aafb8"),
    official("BaseDevtool", checksum: "254b1213613d8953a040e2726f922f0a52be2fe5dbd364c597e949dc5b95e270"),
    official("DebugRouter", checksum: "8f703586e1f26c01a27949fe912710395cf1b5cb4a4a50c58db3416add2c7ee2"),
    official("LynxDevtool", checksum: "9fe345ad8bda9f60ff4e69f1e3179e594d9a5c0e6e97093a83147f3143ccd8ce"),
    prebuilt("LynxService", checksum: "749c4cb4f89c76e94d26b98f1a5454714292a97cf9b41680a37421e02fe1310d"),
    prebuilt("XElement", checksum: "5f051bd7335218ac6dcb63cb762a35141ebff2c3300f7918d42786e1fda08112"),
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
