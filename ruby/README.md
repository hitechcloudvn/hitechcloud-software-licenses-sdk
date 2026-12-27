# hitechcloud-software-licenses (Ruby)

Official Ruby SDK for HiTechCloud Software Licenses. Ruby 3.0+, standard library only.

```ruby
# Gemfile
gem "hitechcloud-software-licenses", git: "https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk", glob: "ruby/*.gemspec"
```

```ruby
require "hitechcloud/software_licenses"

client = HiTechCloudSoftwareLicenses::Client.new # reads HITECHCLOUD_API_URL, HITECHCLOUD_TOKEN
```

Errors inherit from `HiTechCloudSoftwareLicenses::Error` (`APIError` subclasses carry `status`, `code`, `body`, `retry_after`).
See the repository README and https://developers.hitechcloud.vn/sdk.
