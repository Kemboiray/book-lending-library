# Ruby on Rails Agent Instructions

This document outlines the key conventions and commands for working with this Ruby on Rails application.

## Build, Lint, and Test

- **Build:** This is a standard Rails application. No special build command is needed.
- **Lint:** Run `bin/rubocop -A` to automatically fix style issues.
- **Tests:**
  - Run all tests: `bin/rails test test:system`
  - Run a single test file: `bin/rails test path/to/test_file.rb`
  - Run a single test: `bin/rails test path/to/test_file.rb:line_number`

## Code Style

- **Style Guide:** We use `rubocop-rails-omakase` for code style.
- **Formatting:** Adhere to the RuboCop rules. Use two spaces for indentation.
- **Naming:**
  - Use `snake_case` for variables and methods.
  - Use `CamelCase` for classes and modules.
- **Error Handling:** Use standard Rails error handling with `errors.add` in models and `respond_to` blocks in controllers.
- **Imports:** Use `require` for gems and `require_relative` for local files.
- **Types:** This project does not use a static type checker.
- **Security:** Run `bin/brakeman --no-pager` to scan for security vulnerabilities.
- **Dependencies:** Run `bin/importmap audit` to scan for vulnerable JavaScript dependencies.
