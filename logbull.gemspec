Gem::Specification.new do |spec|
  spec.name          = "logbull"
  spec.version       = "0.0.1"
  spec.authors       = ["LogBull Team"]
  spec.email         = ["support@logbull.com"]

  spec.summary       = "Ruby client library for LogBull log collection system"
  spec.description   = "A Ruby library for sending logs to LogBull - a simple log collection system. This is an early placeholder release."
  spec.homepage      = "https://github.com/logbull/logbull-ruby"
  spec.license       = "Apache-2.0"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/logbull/logbull-ruby"
  spec.metadata["changelog_uri"] = "https://github.com/logbull/logbull-ruby/blob/main/CHANGELOG.md"
  spec.metadata["bug_tracker_uri"] = "https://github.com/logbull/logbull-ruby/issues"
  spec.metadata["documentation_uri"] = "https://github.com/logbull/logbull-ruby"

  # Specify which files should be added to the gem when it is released.
  spec.files = Dir["lib/**/*", "LICENSE", "README.md"]
  spec.require_paths = ["lib"]

  # Runtime dependencies
  # spec.add_dependency "example-gem", "~> 1.0"

  # Development dependencies
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rspec", "~> 3.0"
end
