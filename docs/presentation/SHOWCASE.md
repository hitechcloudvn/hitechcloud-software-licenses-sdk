<p align="center"><img src="images/banner-en.png" alt="HiTechCloud Software Licenses SDK"></p>

# HiTechCloud Software Licenses SDK: showcase

**English** · [Tiếng Việt](SHOWCASE.vi.md) · [Back to README](../../README.md)

Status, details and keys of software licences bought at HiTechCloud, from code.

Download: [PowerPoint](hitechcloud-software-licenses-sdk-en.pptx) · [PDF](hitechcloud-software-licenses-sdk-en.pdf)

## Licence keys where the server is built

| Before | With this project |
| --- | --- |
| The key is copied from the portal into a setup script | The setup script asks the API for the key |
| An expired licence is noticed when the panel locks | A daily check lists licences and due dates |
| Each language in the company needs its own client code | One manifest generates 11 clients with the same groups and behaviour |
| Timeouts and rate limits are handled differently in every script | 30 s timeout, up to 3 retries and typed errors in every language |

## Licence data and lifecycle

<img src="images/features-en.png" alt="Status; Details; Key; Renewal; One API in 11 languages; OTE sandbox">

## Licensing a new server

<img src="images/flow-en.png" alt="Order → Find it → Read the key → Activate">

## What the repository contains

| Part | What it does |
| --- | --- |
| 11 language folders | Client source, README, example and unit tests for each language |
| sdk-manifest.json | The API description that all clients are generated from: 13 endpoints |
| Endpoint groups: 3 | services, openProviderLicenses, softwareLicensing |
| hitechcloud-software-licenses-laravel | Separate Laravel package built on the PHP client |
| GitHub releases | Built packages, checksums and the changelog of each version |

## First call in a few minutes

1. Create a personal access token at my.hitechcloud.vn (API & MCP)
2. Install the package for your language, see the Install table
3. Set HITECHCLOUD_TOKEN and HITECHCLOUD_ENV=ote
4. Run the example in the examples folder of your language

```bash
# PHP (Packagist) and Rust (crates.io)
composer require hitechcloud/software-licenses-sdk
cargo add hitechcloud-software-licenses

# Python and Go, from the release tag
REPO=github.com/hitechcloudvn/hitechcloud-software-licenses-sdk
pip install "git+https://$REPO@v0.3.0#subdirectory=python"
go get $REPO/go@v0.3.0

export HITECHCLOUD_TOKEN=hbuat_...
export HITECHCLOUD_ENV=ote   # sandbox, remove for production
```

## Before you go live

- **Not your own licences.** To license software that you write, use the HiTechCloud Licensing SDK
- **Treat keys as secrets.** Do not write licence keys to logs or build output
- **Not on every registry yet.** PHP and Rust are on public registries; npm, PyPI, Maven, NuGet, RubyGems and pub.dev install from the release

## Deck preview

[<img src="images/deck-en.png" alt="Deck preview">](hitechcloud-software-licenses-sdk-en.pdf)
