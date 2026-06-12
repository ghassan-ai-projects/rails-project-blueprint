# Contributing to Rails Project Blueprint

Thank you for contributing to the Rails Project Blueprint. This document outlines the workflow for proposing improvements, fixing bugs, or adding new standards to the template.

## Development Workflow

1. **Fork and Clone**
   Fork the repository and clone it locally.
   ```bash
   git clone https://github.com/<your-username>/rails-project-blueprint.git
   cd rails-project-blueprint
   ```

2. **Install Dependencies**
   Ensure you have Ruby 3.4+, PostgreSQL 17, and Redis 7 installed, or use Docker Compose:
   ```bash
   docker-compose up -d
   make setup
   ```

3. **Create a Branch**
   Use a descriptive branch name following Conventional Commits:
   ```bash
   git checkout -b feat/add-new-rubocop-rule
   ```

4. **Make Your Changes**
   - Follow the conventions defined in `AGENTS.md`.
   - Keep changes atomic and focused on a single objective.
   - Update documentation if you are changing a standard or adding a tool.

5. **Run Quality Gates**
   Before committing, ensure all checks pass:
   ```bash
   make ci-check
   ```

6. **Commit and Push**
   Use Conventional Commits for your commit messages:
   ```bash
   git commit -m "feat: add strict RSpec nesting limits to .rubocop.yml"
   git push origin feat/add-new-rubocop-rule
   ```

7. **Open a Pull Request**
   - Fill out the PR template completely.
   - Link any related issues.
   - Ensure the GitHub Actions CI pipeline passes.

## Code Review Standards

All PRs will be reviewed against the following criteria:
- **Correctness:** Does the change do what it claims without breaking existing functionality?
- **Consistency:** Does it align with `AGENTS.md` and existing patterns?
- **Security:** Does it introduce any new attack vectors or dependency risks?
- **Test Coverage:** Are new standards or tools covered by tests (if applicable)?

## Reporting Bugs

If you find a bug in the blueprint's configuration or tooling, please open an issue using the [Bug Report Template](.github/ISSUE_TEMPLATE/bug_report.md).

## Suggesting Improvements

For feature requests or improvements to the blueprint itself, use the [Improvement Template](.github/ISSUE_TEMPLATE/improvement.md).
