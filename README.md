# LogBull Ruby

<div align="center">

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
[![Gem Version](https://badge.fury.io/rb/logbull.svg)](https://badge.fury.io/rb/logbull)

A Ruby library for sending logs to [LogBull](https://github.com/logbull/logbull) - a simple log collection system.

</div>

## ⚠️ Early Development Notice

This is an **early placeholder release** to reserve the gem name. The full implementation is coming soon.

For production use, please check back later or watch this repository for updates.

## Planned Features

- **Simple API**: Easy-to-use logging interface
- **Async sending**: Non-blocking log transmission with automatic batching
- **Context support**: Attach persistent context to logs
- **Thread-safe**: Safe for concurrent use
- **Multiple integrations**: Support for popular Ruby logging frameworks

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'logbull'
```

And then execute:

```bash
bundle install
```

Or install it yourself as:

```bash
gem install logbull
```

## Quick Start (Planned API)

```ruby
require 'logbull'

# Initialize logger
config = LogBull::Config.new(
  project_id: 'YOUR_PROJECT_ID',
  host: 'http://localhost:4005',
  api_key: 'YOUR_API_KEY', # optional
  log_level: :info
)

logger = LogBull::Logger.new(config)

# Log messages
logger.info('User logged in', { user_id: '12345', username: 'john_doe' })
logger.error('Database error', { error: 'Connection timeout', database: 'users_db' })

# Shutdown
logger.shutdown
```

## Development Status

This gem is currently in early development. The API shown above is planned but not yet fully implemented.

## Contributing

We welcome contributions! Please feel free to submit issues and pull requests to the [GitHub repository](https://github.com/logbull/logbull-ruby).

## Related Projects

- [LogBull Server](https://github.com/logbull/logbull) - The main LogBull server
- [LogBull Go](https://github.com/logbull/logbull-go) - Go client library (production ready)
- [LogBull Python](https://github.com/logbull/logbull-python) - Python client library
- [LogBull JavaScript](https://github.com/logbull/logbull-js) - JavaScript/TypeScript client library

## License

Apache 2.0 License - see [LICENSE](LICENSE) file for details.

## Links

- [GitHub Repository](https://github.com/logbull/logbull-ruby)
- [Issue Tracker](https://github.com/logbull/logbull-ruby/issues)
- [LogBull Documentation](https://logbull.com)
