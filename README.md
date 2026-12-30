<p align="center"><img src="docs/presentation/images/banner-en.png" alt="HiTechCloud Software Licenses SDK: Status, details and keys of software licences bought at HiTechCloud, from code"></p>

# HiTechCloud Software Licenses SDK

**English** · [Tiếng Việt](README.vi.md)

Client libraries for software licences in the HiTechCloud User API: control panels, web server, security and backup software, and Microsoft products. For hosting providers who install licences on many servers. You need a my.hitechcloud.vn account with a personal access token.

**Showcase**: [features, flow, components](docs/presentation/SHOWCASE.md) · **Overview deck**: [PowerPoint](docs/presentation/hitechcloud-software-licenses-sdk-en.pptx), [PDF](docs/presentation/hitechcloud-software-licenses-sdk-en.pdf)

<p align="center"><img src="docs/presentation/images/features-en.png" alt="Licence data and lifecycle: Status; Details; Key; Renewal; One API in 11 languages; OTE sandbox"></p>

## How it works

<p align="center"><img src="docs/presentation/images/flow-en.png" alt="Order → Find it → Read the key → Activate"></p>

## At a glance

[![CI](https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk/actions/workflows/ci.yml/badge.svg)](https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

| Item | Value |
| --- | --- |
| API base URL | `https://api.hitechcloud.vn/api` |
| Authentication | Bearer token: personal access token `hbuat_…`, or a JWT |
| Portal (keys, settings) | <https://my.hitechcloud.vn> |
| Documentation | <https://developers.hitechcloud.vn/user-api> |
| Products | [/cloudlinux-license](https://hitechcloud.vn/cloudlinux-license), [/cpanel-whm](https://hitechcloud.vn/cpanel-whm), [/dich-vu-developer-module-hostbill-whmcs-chuyen-nghiep](https://hitechcloud.vn/dich-vu-developer-module-hostbill-whmcs-chuyen-nghiep), [/directadmin-license](https://hitechcloud.vn/directadmin-license), [/hitechcloud-x-microsoft](https://hitechcloud.vn/hitechcloud-x-microsoft), [/imunify360-license](https://hitechcloud.vn/imunify360-license), [/jetbackup-license](https://hitechcloud.vn/jetbackup-license), [/litespeed-enterprise](https://hitechcloud.vn/litespeed-enterprise), [/plesk-obsidian-license](https://hitechcloud.vn/plesk-obsidian-license), [/softaculous-license](https://hitechcloud.vn/softaculous-license) |
| Laravel package | [hitechcloudvn/hitechcloud-software-licenses-laravel](https://github.com/hitechcloudvn/hitechcloud-software-licenses-laravel) |

## Install

Packages are built and attached to every [GitHub release](https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk/releases); PHP packages are on Packagist, Rust crates on crates.io, Kotlin artifacts on GitHub Packages, and the Swift package is used straight from the git tag; publishing to npm, PyPI, Maven Central, NuGet, RubyGems and pub.dev is prepared and switches on once those registry accounts are configured.

| Language | Install |
|---|---|
| TypeScript / JavaScript (Node.js 18+) | `npm install https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk/releases/download/v0.3.0/hitechcloud-software-licenses-0.3.0.tgz` |
| Python 3.10+ | `pip install "hitechcloud-software-licenses @ git+https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk@v0.3.0#subdirectory=python"` |
| Go 1.21+ | `go get github.com/hitechcloudvn/hitechcloud-software-licenses-sdk/go@v0.3.0` |
| PHP 8.1+ | `composer require hitechcloud/software-licenses-sdk` ([Packagist](https://packagist.org/packages/hitechcloud/software-licenses-sdk)) |
| Java 17+ | download `hitechcloud-software-licenses-0.3.0.jar` from the release (Maven `vn.hitechcloud:hitechcloud-software-licenses:0.3.0` once published) |
| C# / .NET 8 | download `HiTechCloud.SoftwareLicenses.0.3.0.nupkg` from the release (`dotnet add package HiTechCloud.SoftwareLicenses` once published) |
| Ruby 3.1+ | `gem "hitechcloud-software-licenses", git: "https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk", tag: "v0.3.0", glob: "ruby/*.gemspec"` |
| Rust (stable) | `cargo add hitechcloud-software-licenses` ([crates.io](https://crates.io/crates/hitechcloud-software-licenses)) |
| Kotlin (JVM 8+, Android) | `implementation("vn.hitechcloud:hitechcloud-software-licenses-kotlin:0.3.0")` from GitHub Packages ([setup](kotlin/README.md#install); Maven Central once published) |
| Swift 5.9+ (iOS 15+, macOS 12+, Linux) | `.package(url: "https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk.git", from: "0.3.0")`, product `HiTechCloudSoftwareLicenses` |
| Dart 3.3+ / Flutter | `hitechcloud_software_licenses: {git: {url: https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk.git, path: dart, ref: v0.3.0}}` (`dart pub add hitechcloud_software_licenses` once on pub.dev) |

## Quick start

**TypeScript**

```ts
import { SoftwareLicenses } from "hitechcloud-software-licenses";

const client = new SoftwareLicenses({ apiKey: process.env.HITECHCLOUD_TOKEN });
const result = await client.services.service();
```

**Python**

```python
from hitechcloud_software_licenses import SoftwareLicenses

client = SoftwareLicenses()  # reads HITECHCLOUD_* from the environment
result = client.services.service()
```

**Go**

```go
client, err := softwarelicenses.NewClient(softwarelicenses.Options{}) // reads HITECHCLOUD_*
result, err := client.Services.Service(ctx)
```

**Kotlin**

```kotlin
val client = SoftwareLicenses() // reads HITECHCLOUD_*
val result = client.services.service() // suspend
```

**Swift**

```swift
let client = try SoftwareLicenses() // reads HITECHCLOUD_*
let result = try await client.services.service()
```

**Dart / Flutter**

```dart
final client = SoftwareLicenses(); // reads HITECHCLOUD_*
final result = await client.services.service();
```

Every language folder ([`typescript/`](typescript/), [`python/`](python/), [`go/`](go/), [`php/`](php/), [`java/`](java/), [`csharp/`](csharp/), [`ruby/`](ruby/), [`rust/`](rust/), [`kotlin/`](kotlin/), [`swift/`](swift/), [`dart/`](dart/)) has its own README, an example and tests.

## Configuration

| Environment variable | Meaning |
|---|---|
| `HITECHCLOUD_API_URL` | Base URL or preset name (default `https://api.hitechcloud.vn/api`) |
| `HITECHCLOUD_ENV` | Preset used when no base URL is set: `production` (https://api.hitechcloud.vn/api), `ote` (https://ote.hitechcloud.vn/api) |
| `HITECHCLOUD_TOKEN` | Token: personal access token `hbuat_…`, or a JWT |

Every option can also be passed to the client constructor. Requests time out after 30 s. `429` responses are retried for every method and `502`/`503`/`504` or network errors only for idempotent requests (GET, or calls marked idempotent), up to 3 times, honouring `Retry-After` and otherwise using exponential backoff with jitter; a requested wait longer than 30 s is returned as an error instead.

> Create a personal access token at my.hitechcloud.vn (API & MCP). To sign in with email, password and 2FA, with automatic refresh, use the [User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk).

## OTE sandbox

`ote` (https://ote.hitechcloud.vn/api) is the Operational Test Environment of the User API. Sign in with your own my.hitechcloud.vn credentials or token: read endpoints return your real data, read-only; every write (orders, payments, renewals, cancellations, DNS and infrastructure actions) is simulated in a private sandbox with ids 700000000–799999999 and never touches your real account. Reset the sandbox with `POST /ote/reset` and inspect it with `GET /ote/state` (that is `https://ote.hitechcloud.vn/api/ote/reset` and `/ote/state`); responses carry `X-HiTechCloud-Environment: ote`. Reference: <https://ote.hitechcloud.vn/docs>.

Select it with `HITECHCLOUD_ENV=ote` (or `HITECHCLOUD_API_URL=ote`), or in code:

| Language | Option |
|---|---|
| TypeScript | `new SoftwareLicenses({ baseUrl: "ote" })` |
| Python | `SoftwareLicenses(base_url="ote")` |
| Go | `softwarelicenses.NewClient(softwarelicenses.Options{BaseURL: "ote"})` |
| PHP | `new SoftwareLicensesClient(['baseUrl' => 'ote'])` |
| Java | `ClientOptions.builder().baseUrl("ote").build()` |
| C# | `new SoftwareLicensesClient(new ClientOptions { BaseUrl = "ote" })` |
| Ruby | `HiTechCloudSoftwareLicenses::Client.new(base_url: "ote")` |
| Rust | `Options { base_url: Some("ote".into()), ..Default::default() }` |
| Kotlin | `SoftwareLicenses(ClientOptions(baseUrl = "ote"))` |
| Swift | `SoftwareLicenses(options: ClientOptions(baseURL: "ote"))` |
| Dart | `SoftwareLicenses(ClientOptions(baseUrl: 'ote'))` |

## Products

Filter your services by product with `servicesByProduct(key)` (TypeScript), `services_by_product(key)` (Python), `ServicesByProduct(ctx, key)` (Go) or `servicesByProduct(key)` (Kotlin, Swift, Dart); the helpers call `GET /service` and keep the services whose `category_url` belongs to the product.

| Key | Product | Portal categories |
|---|---|---|
| `cpanel` | [cPanel/WHM](https://hitechcloud.vn/cpanel-whm) | `cpanel-whm` |
| `directadmin` | [DirectAdmin](https://hitechcloud.vn/directadmin-license) | `directadmin-license` |
| `plesk` | [Plesk](https://hitechcloud.vn/plesk-obsidian-license) | `plesk-obsidian` |
| `cloudlinux` | [CloudLinux](https://hitechcloud.vn/cloudlinux-license) | `cloudlinux-license` |
| `jetbackup` | [JetBackup](https://hitechcloud.vn/jetbackup-license) | `jetbackup` |
| `imunify360` | [Imunify360](https://hitechcloud.vn/imunify360-license) | `imunify360` |
| `litespeed` | [LiteSpeed Enterprise](https://hitechcloud.vn/litespeed-enterprise) | `litespeed` |
| `softaculous` | [Softaculous](https://hitechcloud.vn/softaculous-license) | `softaculous` |
| `kaspersky` | [Kaspersky](https://hitechcloud.vn/hitechcloud-x-microsoft) | `phan-mem-kaspersky`, `kaspersky` |
| `microsoft` | [Microsoft](https://hitechcloud.vn/hitechcloud-x-microsoft) | `microsoft-365`, `microsoft-copilot`, `microsoft-dynamics-365`, `microsoft-power-platform`, `microsoft-security`, `microsoft-teams`, `microsoft-spla`, `microsoft-volume-licensing`, `microsoft-applications`, `microsoft-windows`, `microsoft-nonprofit`, `microsoft-azure` |
| `hostbill-whmcs-module` | [Module HostBill and WHMCS](https://hitechcloud.vn/dich-vu-developer-module-hostbill-whmcs-chuyen-nghiep) | `module-hostbill` |

## Endpoints

| Group | Method | Path | Description |
|---|---|---|---|
| `services` | GET | `/service` | List services |
| `services` | GET | `/service/{id}` | Service details |
| `services` | GET | `/service/{id}/methods` | List service methods |
| `services` | POST | `/service/{id}/cancel` | Cancel Service **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/label` | Service label |
| `services` | POST | `/service/{id}/label` | Change service label |
| `services` | POST | `/service/{id}/renew` | Manual Service Renew **(real, billable or irreversible)** |
| `services` | GET | `/service/{id}/cycle` | List Billing Cycle |
| `services` | POST | `/service/{id}/cycle` | Change Billing Cycle |
| `openProviderLicenses` | GET | `/service/{id}/openproviderlicenses/details` | License Details |
| `openProviderLicenses` | GET | `/service/{id}/openproviderlicenses/key` | License Key |
| `softwareLicensing` | GET | `/service/{id}/licensing/status` | License Status |
| `softwareLicensing` | GET | `/service/{id}/licensing/details` | License Details |

Call any other path with the generic `request` method of each client.

## Errors

HTTP errors raise typed errors carrying `status`, the machine-readable `code` from the response body, `message`, `body` and headers: authentication (401), permission denied (403), not found (404), conflict (409), validation (400/422), rate limit (429, with `retryAfter`) and server errors (5xx). Network failures and timeouts raise a network error. The service returns errors as `{"error": ["<code>"]}`.

## Development

The SDKs are generated by `hitechcloud-sdk-generator` from [`sdk-manifest.json`](sdk-manifest.json); fix the manifest or the generator rather than editing generated files. CI runs the linters and unit tests of every language plus CodeQL on each pull request.

## Related

[HiTechCloud User API SDK](https://github.com/hitechcloudvn/hitechcloud-sdk) · [CLI](https://github.com/hitechcloudvn/hitechcloud-cli) · [Developer docs](https://developers.hitechcloud.vn/sdk) · [Customer MCP](https://developers.hitechcloud.vn/mcp-khach-hang)

## License

[MIT](LICENSE)

## Project documents

[License](LICENSE) · [Security policy](SECURITY.md) · [Contributing](CONTRIBUTING.md) · [Code of conduct](CODE_OF_CONDUCT.md) · [Support](SUPPORT.md) · [Changelog](CHANGELOG.md)
