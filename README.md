# Lynx

A Swift Package Manager distribution of the Lynx iOS SDK. The repository holds only the manifest and the resource bundles Lynx needs; every binary is downloaded from a GitHub release.

## Binaries

Most frameworks come straight from lynx-family's own release, the same artifacts [lynx-family/lynx-spm](https://github.com/lynx-family/lynx-spm) uses. That package cannot be used as is, because it bundles third-party libraries (`SocketRocket`, `SDWebImage`, `SDWebImageWebPCoder`, `libwebp`) under the same target names as their own packages, and SwiftPM refuses a graph with two targets of the same name. Its `XElement` and `LynxService` binaries also carry every subspec, so they are rebuilt by [lynx-prebuild](https://github.com/OhKanghoon/lynx-prebuild) instead.

| Target | Source |
| --- | --- |
| `Lynx`, `LynxBase`, `LynxServiceAPI`, `PrimJS` | lynx-family release |
| `LynxDevtool`, `BaseDevtool`, `DebugRouter` | lynx-family release |
| `LynxService` (`Devtool` subspec only) | lynx-prebuild release |
| `XElement` (`BlurView`, `Input`, `Overlay`, `ScrollCoordinator`, `Video`, `ViewPager`, `WebView`) | lynx-prebuild release |

All of them are static frameworks. `LynxDevtool` references `SocketRocket` without bundling it, so the app that links the `LynxDevtool` product provides `SocketRocket` itself.

## Products

| Product | Targets |
| --- | --- |
| `Lynx` | `Lynx`, `LynxBase`, `LynxServiceAPI`, `LynxPackageSupport` |
| `PrimJS` | `PrimJS` |
| `LynxDevtool` | `LynxService`, `BaseDevtool`, `DebugRouter`, `LynxDevtool` |
| `XElement` | `XElement` |

## Resources

Static frameworks cannot carry resources, so `LynxPackageSupport` ships `LynxResources.bundle`, `LynxDebugResources.bundle` and `LynxBaseDevToolResources.bundle`, copied from lynx-family/lynx-spm at the same version, together with the system frameworks and libraries the binaries link. Lynx looks the bundles up inside `Lynx_LynxPackageSupport.bundle`, which SwiftPM derives from the package and target names, so neither name can change.

## Updating

1. Release `XElement` and `LynxService` for the new version from lynx-prebuild.
2. Update `lynxVersion`, `prebuildTag` and every checksum in `Package.swift`. lynx-family's checksums are in `spm/PackageArtifacts.json` of lynx-family/lynx-spm at the version tag; lynx-prebuild's are in its release notes.
3. Replace the resource bundles under `Sources/LynxPackageSupport/Resources` with the ones from lynx-family/lynx-spm at the version tag.
4. Tag this repository with the new version.

## Installation

```swift
dependencies: [
    .package(url: "https://github.com/OhKanghoon/lynx-spm.git", exact: "4.3.0")
]
```

## License

Lynx is available under the Apache License 2.0. See the [Lynx repository](https://github.com/lynx-family/lynx) for details.
