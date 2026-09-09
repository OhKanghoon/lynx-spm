// swift-tools-version: 5.6

import PackageDescription

let package = Package(
  name: "Lynx",
  platforms: [.iOS("13.0")],
  products: [
    .library(
      name: "Lynx",
      targets: [
        "Lynx",
        "LynxBase",
        "LynxServiceAPI",
        "_LynxStub"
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
        "LynxDevtool"
      ]
    ),
    .library(
      name: "XElement",
      targets: ["XElement"]
    ),
  ],
  targets: [
    .binaryTarget(
      name: "Lynx",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.1.0-1/Lynx.xcframework.zip",
      checksum: "5f2621287bc39494fc812e0596b37fd6be6bbc9e9eadd4469b2c9b6f0dabaf2a"
    ),
    .binaryTarget(
      name: "LynxBase",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.1.0-1/LynxBase.xcframework.zip",
      checksum: "7905b865c722a934b71dc8af3c8ee5340434f8e0aa6b60c6ba5648b7d6efc335"
    ),
    .binaryTarget(
      name: "LynxServiceAPI",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.1.0-1/LynxServiceAPI.xcframework.zip",
      checksum: "c7aa4e7b0d93a1be52bad75fbee56451c4f87d429cde0299edd607deb8943976"
    ),
    .binaryTarget(
      name: "PrimJS",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.1.0-1/PrimJS.xcframework.zip",
      checksum: "fbbd2c4e108a38e932f9ac89130c53b61a8cc3389a76d71c8786045b7d55b0a0"
    ),
    .binaryTarget(
      name: "LynxService",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.1.0-1/LynxService.xcframework.zip",
      checksum: "459a0e7fdfbe8c4d277ba8597bae0872690d65af4e2a89c52972ef4f1f0846fe"
    ),
    .binaryTarget(
      name: "BaseDevtool",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.1.0-1/BaseDevtool.xcframework.zip",
      checksum: "5c0b378aca7424bf1864e51ad535bc88ae3a7ab1b0838066a8f9a86d284e7c07"
    ),
    .binaryTarget(
      name: "DebugRouter",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.1.0-1/DebugRouter.xcframework.zip",
      checksum: "5044c7c4ea2007a43c16283ce799b9413b0012b2b51da49bad14d54fcdf73cef"
    ),
    .binaryTarget(
      name: "LynxDevtool",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.1.0-1/LynxDevtool.xcframework.zip",
      checksum: "5b928fa1a22cc09be8590c666c0ce02d2f3a6a403e2824941ee7704ff254c13c"
    ),
    .binaryTarget(
      name: "XElement",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.1.0-1/XElement.xcframework.zip",
      checksum: "82a532a1663fea342bdf01dbe911fbca2d3a59c80a238b23f5d258706f40d21c"
    ),
    .target(name: "_LynxStub"),
  ]
)
