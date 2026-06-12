# GitHub Copilot Instructions

For all coding, review, and generation tasks in this repository, please refer to the canonical agent instructions:

[AGENTS.md](../AGENTS.md)

Copilot should:
- Suggest Ruby code that complies with `rubocop` rules defined in `.rubocop.yml`.
- Default to writing RSpec tests for any new methods or classes.
- Avoid suggesting broad exception rescues or inline SQL string concatenation.
