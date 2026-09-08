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
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.0.1-1/Lynx.xcframework.zip",
      checksum: "9de320fa17e30bee723968fd3feff5ba39a071b97b4ce43cd6fcf6869466079d"
    ),
    .binaryTarget(
      name: "LynxBase",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.0.1-1/LynxBase.xcframework.zip",
      checksum: "5822c0a15739101ff8cd64a10ce7752f0977d7c657832628550aa2beaa7969cf"
    ),
    .binaryTarget(
      name: "LynxServiceAPI",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.0.1-1/LynxServiceAPI.xcframework.zip",
      checksum: "f7c2163d15d750148bff021a16abcded4ab89d4b132e3969b47c7a13b1cd3508"
    ),
    .binaryTarget(
      name: "PrimJS",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.0.1-1/PrimJS.xcframework.zip",
      checksum: "10efe36feca4f921780bedcbcdb621f59bba3521cc6b415f76989596bd9d11e7"
    ),
    .binaryTarget(
      name: "LynxService",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.0.1-1/LynxService.xcframework.zip",
      checksum: "5e28139ab997d635ad0f75dbc92d86ede16624d047473b893e00acddac9c41f4"
    ),
    .binaryTarget(
      name: "BaseDevtool",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.0.1-1/BaseDevtool.xcframework.zip",
      checksum: "64d40f4754f2561617a2213b81b58b59f2a07ad9f408aabb1b200df0c3d51559"
    ),
    .binaryTarget(
      name: "DebugRouter",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.0.1-1/DebugRouter.xcframework.zip",
      checksum: "643521909678d487652a5f2b1266e42313c92229802f5d5861552ee4910397b6"
    ),
    .binaryTarget(
      name: "LynxDevtool",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.0.1-1/LynxDevtool.xcframework.zip",
      checksum: "a6b71b33ab03fe8a59655ee244b523ee05f33eaafd158d7ebc235d1bcd73d45b"
    ),
    .binaryTarget(
      name: "XElement",
      url: "https://github.com/OhKanghoon/lynx-prebuild/releases/download/4.0.1-1/XElement.xcframework.zip",
      checksum: "d73f015167b8b30129c3c9a94eb8a2b406989e08ef17dfa75dbb4f4767d0fc92"
    ),
    .target(name: "_LynxStub"),
  ]
)
