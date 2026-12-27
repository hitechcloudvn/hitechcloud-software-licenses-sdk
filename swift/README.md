# HiTechCloud Software Licenses — Swift SDK

Swift client with `async`/`await` on `URLSession`: iOS 15+, macOS 12+, tvOS 15+, watchOS 8+ and Linux (Swift 5.9+). Module `HiTechCloudSoftwareLicenses`.

## Install (Swift Package Manager)

`Package.swift` sits at the repository root, so the package is used directly from the git tag:

```swift
dependencies: [
    .package(url: "https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk.git", from: "0.2.0"),
],
targets: [
    .target(name: "App", dependencies: [.product(name: "HiTechCloudSoftwareLicenses", package: "hitechcloud-software-licenses-sdk")]),
]
```

In Xcode: File → Add Package Dependencies… → `https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk` → product `HiTechCloudSoftwareLicenses`.

## Quick start

```swift
import HiTechCloudSoftwareLicenses

let client = try SoftwareLicenses(options: ClientOptions(apiKey: ProcessInfo.processInfo.environment["HITECHCLOUD_TOKEN"]))
do {
    let result = try await client.services.service()
    print(result)
} catch let error as APIError {
    print(error.kind, error.status, error.code ?? "", error.message)
}
```

`ClientOptions()` with no arguments reads `HITECHCLOUD_*` from the environment (on iOS pass the key explicitly, for example from the Keychain). Endpoint methods are grouped by resource (`client.<group>.<method>(pathParam: ..., params: [...])`), take `JSONValue` parameters written as literals (`["label": "web", "id": 7]`) and return `JSONValue` (or `Data` / `String` for binary and text endpoints). Use `client.request(method, path, RequestOptions(...))` for any other path.

Errors: `APIError` with `kind` (`.authentication`, `.permissionDenied`, `.notFound`, `.conflict`, `.validation`, `.rateLimit`, `.server`, `.api`, `.network`, `.timeout`, `.configuration`), `status`, `code`, `message`, `body`, `headers` and `retryAfter`.

Example: [`Examples/Basic/BasicExample.swift`](Examples/Basic/BasicExample.swift) (`swift run HiTechCloudSoftwareLicensesExample`). Build and test from the repository root: `swift build && swift test`. See the repository [README](../README.md) for the full guide.
