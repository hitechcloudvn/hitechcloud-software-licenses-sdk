# hitechcloud-software-licenses (Rust)

Official Rust SDK for HiTechCloud Software Licenses. Async (Tokio + reqwest with rustls); enable the `blocking` feature for `BlockingClient`.

```toml
[dependencies]
hitechcloud-software-licenses = { git = "https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk" }
tokio = { version = "1", features = ["macros", "rt-multi-thread"] }
```

```rust
use hitechcloud_software_licenses::{Client, Options};

# async fn run() -> Result<(), hitechcloud_software_licenses::Error> {
let client = Client::new(Options::default())?; // reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
# Ok(()) }
```

See the repository README and https://developers.hitechcloud.vn/sdk.
