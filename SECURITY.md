# Security Policy

## Supported Versions

The Rails Project Blueprint is a template repository. We recommend that projects generated from this blueprint keep their Ruby and Rails versions up to date with the latest secure releases.

| Component | Recommended Version |
|-----------|---------------------|
| Ruby | 3.4+ |
| Ruby on Rails | 8.x |
| PostgreSQL | 17 |
| Redis | 7 |

## Reporting a Vulnerability

If you discover a security vulnerability within this blueprint's configuration, tooling, or default setups, please send an email to the repository maintainers. **Do not open a public issue.**

- **Email:** [Maintainer Email / Security Contact]
- **Response Time:** We will acknowledge receipt within 48 hours and aim to provide a fix or mitigation plan within 7 days.

## Automated Security Checks

This blueprint includes automated security checks to prevent vulnerabilities from entering derived projects:
1. **Brakeman:** Runs on every PR to detect Rails-specific security anti-patterns.
2. **Bundler Audit:** Runs on every PR to check `Gemfile.lock` against the RubySec advisory database.
3. **Dependabot:** Configured to automatically open PRs for gem and GitHub Actions updates.

## Best Practices for Derived Projects

If you are using this blueprint for your own application, ensure you:
- Never commit secrets, API keys, or credentials to the repository.
- Use `credentials.yml.enc` or environment variables for sensitive configuration.
- Run `make audit` and `make security` locally before deploying.
- Keep Dependabot enabled and merge security updates promptly.
