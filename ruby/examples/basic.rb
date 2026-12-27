# frozen_string_literal: true

# Credentials come from HITECHCLOUD_TOKEN.
# Run: ruby -Ilib examples/basic.rb

require "hitechcloud/software_licenses"

client = HiTechCloudSoftwareLicenses::Client.new
begin
  puts client.services.service.inspect
rescue HiTechCloudSoftwareLicenses::Error => e
  warn "#{e.class}: #{e.message}"
end
