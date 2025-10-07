# frozen_string_literal: true

require_relative "logbull/version"

# LogBull is a Ruby client library for sending logs to LogBull server.
#
# This is an early placeholder release to reserve the gem name.
# Full implementation coming soon.
#
# For more information, visit: https://github.com/logbull/logbull-ruby
module LogBull
  class Error < StandardError; end

  # Placeholder configuration class
  class Config
    attr_accessor :project_id, :host, :api_key, :log_level

    def initialize(project_id:, host:, api_key: nil, log_level: :info)
      @project_id = project_id
      @host = host
      @api_key = api_key
      @log_level = log_level
    end
  end

  # Placeholder logger class
  class Logger
    def initialize(config)
      @config = config
      warn "[LogBull] This is a placeholder release. Full implementation coming soon."
    end

    def debug(message, fields = {})
      log(:debug, message, fields)
    end

    def info(message, fields = {})
      log(:info, message, fields)
    end

    def warning(message, fields = {})
      log(:warning, message, fields)
    end

    def error(message, fields = {})
      log(:error, message, fields)
    end

    def critical(message, fields = {})
      log(:critical, message, fields)
    end

    def shutdown
      # Placeholder
    end

    private

    def log(level, message, fields)
      # Placeholder implementation - just prints to console
      puts "[LogBull][#{level.upcase}] #{message} #{fields.inspect unless fields.empty?}"
    end
  end
end
