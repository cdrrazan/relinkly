# coding: utf-8
lib = File.expand_path('../lib', __FILE__)
$LOAD_PATH.unshift(lib) unless $LOAD_PATH.include?(lib)
require 'relinkly/version'

Gem::Specification.new do |spec|
  spec.name          = "relinkly"
  spec.version       = Relinkly::VERSION
  spec.authors       = ["Rajan Bhattarai"]
  spec.email         = ["rajan@rajanbhattarai.com"]

  spec.summary       = "A Ruby wrapper for the Rebrandly API"
  spec.description   = "Easily create short links on your ruby apps using Rebrandly API."
  spec.homepage      = "https://github.com/cdrrazan/relinkly"
  spec.license       = "MIT"

  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "source_code_uri" => "https://github.com/cdrrazan/relinkly",
    "changelog_uri" => "https://github.com/cdrrazan/relinkly/blob/master/CHANGELOG.md",
    "bug_tracker_uri" => "https://github.com/cdrrazan/relinkly/issues",
    "rubygems_mfa_required" => "true"
  }

  # Ship only the library and its user-facing docs; repo tooling
  # (.github/, docs/, specs, CLAUDE.md) stays out of the gem.
  spec.files         = `git ls-files -z`.split("\x0").select do |f|
    f.start_with?("lib/") || %w[LICENSE.txt README.md CHANGELOG.md].include?(f)
  end
  spec.bindir        = "exe"
  spec.executables   = spec.files.grep(%r{^exe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  spec.add_development_dependency "bundler", "~> 2.6.2"
  spec.add_development_dependency "rake", "~> 13.2.1"
  spec.add_development_dependency "rspec", "~> 3.13.0"
  spec.add_development_dependency "standard", "~> 1.57"
  spec.add_dependency 'httparty', '~> 0.22.0'
  spec.add_dependency 'json', '>= 2.9.1', '< 3.3.0'
end
