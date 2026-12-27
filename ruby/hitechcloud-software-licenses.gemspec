# frozen_string_literal: true

require_relative "lib/hitechcloud/software_licenses/version"

Gem::Specification.new do |spec|
  spec.name = "hitechcloud-software-licenses"
  spec.version = HiTechCloudSoftwareLicenses::VERSION
  spec.authors = ["HiTechCloud"]
  spec.summary = "Official Ruby SDK for HiTechCloud Software Licenses"
  spec.description = "Ruby client for HiTechCloud Software Licenses with request signing, retries and typed errors."
  spec.homepage = "https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.0"
  spec.metadata = {
    "source_code_uri" => "https://github.com/hitechcloudvn/hitechcloud-software-licenses-sdk",
    "documentation_uri" => "https://developers.hitechcloud.vn/sdk",
    "rubygems_mfa_required" => "true"
  }
  spec.files = Dir["lib/**/*.rb", "README.md"]
  spec.require_paths = ["lib"]
end
