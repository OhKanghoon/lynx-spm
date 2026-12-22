# Lynx

A Swift Package Manager distribution of the Lynx iOS SDK. The repository holds only the manifest and the resource bundles Lynx needs; every binary is downloaded from a GitHub release.

## Binaries

Every binary comes from a [lynx-prebuild](https://github.com/OhKanghoon/lynx-prebuild) release. Most are lynx-family's own frameworks, the same artifacts [lynx-family/lynx-spm](https://github.com/lynx-family/lynx-spm) uses, with their debug info stripped: it is almost all of their size, 3.9 GB of the `Lynx` simulator slice, and tools that hash whole files, such as Tuist, fail on archives past 2 GB. Crash reports still resolve Lynx frames to function names.

lynx-family/lynx-spm cannot be used as is, because it bundles third-party libraries (`SocketRocket`, `SDWebImage`, `SDWebImageWebPCoder`, `libwebp`) under the same target names as their own packages, and SwiftPM refuses a graph with two targets of the same name. Its `XElement` and `LynxService` binaries also carry every subspec, so lynx-prebuild rebuilds them instead.

| Target | Source |
| --- | --- |
| `Lynx`, `LynxBase`, `LynxServiceAPI`, `PrimJS` | lynx-family release, stripped |
| `LynxDevtool`, `BaseDevtool`, `DebugRouter` | lynx-family release, stripped |
| `LynxService` (`Devtool` subspec only) | built by lynx-prebuild |
| `XElement` (`BlurView`, `Input`, `Overlay`, `ScrollCoordinator`, `Video`, `ViewPager`, `WebView`) | built by lynx-prebuild |

All of them are static frameworks. `LynxDevtool` references `SocketRocket` without bundling it, so the app that links the `LynxDevtool` product provides `SocketRocket` itself.

## Products

| Product | Targets |
| --- | --- |
| `Lynx` | `Lynx`, `LynxBase`, `LynxServiceAPI`, `LynxPackageSupport` |
| `PrimJS` | `PrimJS` |
| `LynxDevtool` | `LynxService`, `BaseDevtool`, `DebugRouter`, `LynxDevtool` |
| `XElement` | `XElement` |

## Resources

Static frameworks cannot carry resources, so they ship separately, copied from lynx-family/lynx-spm at the same version.

`LynxPackageSupport` ships `LynxResources.bundle` together with the system frameworks and libraries the binaries link. Lynx looks the bundle up inside `Lynx_LynxPackageSupport.bundle`, which SwiftPM derives from the package and target names, so neither name can change.

`DevToolResources` holds `LynxDebugResources.bundle` and `LynxBaseDevToolResources.bundle`, which belong to no target. LogBox and the recorder only look at the root of the main bundle, where SwiftPM cannot place a target's resources. An app that links the `LynxDevtool` product must add both bundles to its own resources, and an app that does not link it does not ship them.

## Updating

1. Release the new version from lynx-prebuild.
2. Update `prebuildTag` and every checksum in `Package.swift` from the lynx-prebuild release notes.
3. Replace the resource bundles under `Sources/LynxPackageSupport/Resources` and `DevToolResources` with the ones from lynx-family/lynx-spm at the version tag.
4. Tag this repository with the Lynx version, adding a `-N` suffix like `4.3.0-1` when the binaries or this package change without a new Lynx version.

## Installation

```swift
dependencies: [
    .package(url: "https://github.com/OhKanghoon/lynx-spm.git", exact: "4.3.0-2")
]
```

## License

Lynx is available under the Apache License 2.0. See the [Lynx repository](https://github.com/lynx-family/lynx) for details.
