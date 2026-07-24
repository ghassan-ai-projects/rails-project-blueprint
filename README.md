# Rails Project Blueprint

> **Author:** [Ghassan Alhamoud](https://ghassan-alhamoud.com)

A comprehensive, production-ready template and reference standard for building new Ruby on Rails applications. This blueprint enforces strict quality gates, modern Ruby 3.4+ practices, and Rails 8.x conventions out of the box.

## What This Is

This repository is a **template**, not a standalone application. It provides the foundational configuration, tooling, and coding standards that derived projects should inherit. It is designed to be cloned or copied as the starting point for new Rails services.

## Quickstart

### Prerequisites
- Ruby 3.4+
- PostgreSQL 17
- Redis 7
- Docker & Docker Compose (optional, for local dev environment)

### Setup
1. Clone the repository:
   ```bash
   git clone https://github.com/ghassan-ai-projects/rails-project-blueprint.git
   cd rails-project-blueprint
   ```
2. Install dependencies and set up the database:
   ```bash
   make setup
   ```
3. Verify the baseline is green:
   ```bash
   make ci-check
   ```

## Quality Gates

This blueprint enforces a strict CI pipeline. All code must pass the following checks before merging:

| Check | Tool | Purpose |
|-------|------|---------|
| **Format** | `rubocop -A` | Auto-fix safe style violations |
| **Lint** | `rubocop` | Enforce style and catch potential bugs |
| **Security** | `brakeman` | Scan for Rails-specific security vulnerabilities |
| **Audit** | `bundler-audit` | Check `Gemfile.lock` for known CVEs |
| **Test** | `rspec` | Run the full test suite |
| **Coverage** | `simplecov` | Ensure test coverage meets layer-specific thresholds |

Run all checks locally via:
```bash
make ci-check
```

## Agent Contract

This repository is optimized for AI coding agents. The canonical source of truth for all agent behavior, naming conventions, and project structure is **[AGENTS.md](./AGENTS.md)**.

Bridge files (`CLAUDE.md`, `GEMINI.md`, `.github/copilot-instructions.md`) point exclusively to `AGENTS.md` to ensure consistent behavior across all AI tools.

## Project Structure

The blueprint extends standard Rails conventions with service-oriented patterns:
- `app/services/` - Business logic and use cases (Plain Ruby or dry-rb)
- `app/forms/` - Complex validation and multi-model form objects
- `app/policies/` - Authorization rules (Pundit-compatible)
- `app/serializers/` - JSON representation layer
- `spec/` - RSpec tests mirroring the `app/` structure

## Available Make Targets

Run `make help` to see all available commands. Key targets include:
- `make setup` - Install gems and prepare the database
- `make lint` / `make lint-fix` - Run or auto-fix RuboCop
- `make security` - Run Brakeman
- `make audit` - Run Bundler Audit
- `make test` / `make test-coverage` - Run RSpec with or without coverage
- `make db-migrate` / `make db-reset` - Database management
- `make ci-check` - Run the full CI pipeline locally

## Contributing

See [CONTRIBUTING.md](./CONTRIBUTING.md) for the development workflow.

## Security

See [SECURITY.md](./SECURITY.md) for the vulnerability reporting policy.

## License

This project is licensed under the MIT License. See the [LICENSE](./LICENSE) file for details.
