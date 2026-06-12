# AGENTS.md - Rails Project Blueprint

This is the canonical operating guide for coding agents working in this repository. Keep it specific, enforceable, and short enough to stay useful in every session.

---

## What This Is

This repository is a **template**: agent instructions, lint rules, CI, pre-commit hooks, and Make targets that Rails projects can adopt. The included files are scaffold, not the application.

---

## For Coding Agents

Before editing:

1. Read this file and the "Project Identity" section.
2. Read [README.md](README.md) for repository-specific context.
3. Check the worktree with `git status --short`; never overwrite user changes.
4. Run `make ci-check` before changes when feasible. If it fails because dependencies or tools are missing, report that and continue with the narrowest useful checks.
5. Follow the Test Mandate for every production-code change.

During work:

- Prefer small, reviewable changes over broad rewrites.
- Use existing app boundaries and local helpers before adding new abstractions.
- Explain any new dependency, generated artifact, skipped test, or changed public behavior in the handoff.
- If human feedback conflicts with this file, follow the human and propose a doc update.

Default workflow:

1. **Think**: restate the goal, constraints, relevant files, and risks.
2. **Plan**: outline the smallest safe change and the checks that will prove it works.
3. **Review plan**: pause for human review when the change is broad, ambiguous, security-sensitive, destructive, architectural, or dependency-changing. For small obvious fixes, proceed and summarize the plan in the handoff.
4. **Write tests**: add or update failing specs first for production-code behavior changes.
5. **Implement**: make the smallest cohesive change that satisfies the plan.
6. **Validate**: prove the change meets the Definition of Done below.
7. **Handoff**: summarize changed files, behavior, checks, skipped checks, and residual risk.

Definition of Done:

- **Scope is satisfied**: the requested behavior or documentation change is complete, with no unrelated refactors.
- **Tests are meaningful**: production-code changes include RSpec tests for the new or changed behavior, and modified app directories do not show 0% coverage.
- **Quality gates pass**: run `make ci-check` unless the change is documentation-only and a narrower check is clearly sufficient.
- **Formatting and hygiene pass**: run `git diff --check` and `bundle exec rubocop -A` when RuboCop is available.
- **Documentation is current**: update `README.md`, `AGENTS.md`, config examples, or reference docs when behavior, commands, setup, or agent expectations change.
- **Security is considered**: no secrets are added, credentials go in `config/credentials.yml.enc`, new inputs are validated, and security-sensitive changes receive plan review.
- **Automation matches prose**: Makefile targets, CI, hooks, and documented commands agree.
- **Handoff is complete**: final response or PR notes list changed files, validation performed, skipped checks with reasons, and residual risks.

Handoff checklist:

- State what changed and why.
- List tests/checks run, including failures and skipped checks.
- Call out migrations, configuration changes, security considerations, and follow-up work.

---

## For Humans Forking This Template

Setup checklist after forking or using this template:

1. Update the app name in `config/application.rb`.
2. Update the database name in `config/database.yml` to match your project.
3. Update the **Project Identity** section below with 1–2 paragraphs about your project.
4. Update copyright in `LICENSE` if not the template author.
5. Install the pre-commit hook: `pre-commit install`.
6. Run `make setup` to install dependencies and create databases.
7. Run `make ci-check` once to confirm everything is green.
8. Initialize git and make the first commit.
9. (Optional) Configure `config/initializers` for auth, payment, or external services.
10. Update `CLAUDE.md`, `GEMINI.md`, and `.github/copilot-instructions.md` only if your team needs tool-specific behavior beyond importing `AGENTS.md`.
11. Push to GitHub and verify CI passes.

Keep `AGENTS.md` canonical. Tool-specific files should bridge to it instead of duplicating rules.

---

## Agent Configuration Strategy

- `AGENTS.md` is the cross-agent source of truth.
- Codex reads `AGENTS.md` natively. Do not add a `CODEX.md` duplicate.
- `CLAUDE.md` imports `AGENTS.md` for Claude Code.
- `GEMINI.md` points Gemini CLI at `AGENTS.md`.
- `.github/copilot-instructions.md` points GitHub Copilot at the same rules.
- Use `.codex/config.toml` for Codex settings such as sandbox, MCP servers, hooks, models, or approval defaults; keep repository conventions in `AGENTS.md`.
- Add path-specific or workflow-specific agent files only when a rule is too narrow to load into every session.
- Keep durable facts in files, not chat history: build commands, project identity, architecture, test commands, security rules, and review expectations.
- Do not put secrets, credentials, private customer data, or environment-specific machine paths in committed agent instructions.

---

## Project Identity

> *Replace this section with 1–2 paragraphs describing your specific project: what it does, who it serves, what stack it uses, what its boundaries are. This is the first thing an agent reads to ground itself.*

| Field | Value |
|-------|-------|
| **Project name** | `rails-project-blueprint` (rename me) |
| **Purpose** | Industry-best agent configuration files for Rails projects |
| **Language** | Ruby 3.4+ |
| **Framework** | Rails 8.x |
| **Runtime** | Puma + PostgreSQL + Redis |
| **License** | MIT |

---

## Naming Conventions

Strict. Non-negotiable for new code. Reviewers will flag violations.

| Element | Convention | Example |
|---|---|---|
| Files | `snake_case.rb` | `user_service.rb` |
| Test files | `_spec.rb` | `user_service_spec.rb` |
| Classes / Modules | `CamelCase` | `UserService`, `Api::V1::UsersController` |
| Methods | `snake_case` | `find_by_email`, `process_order!` |
| Predicate methods | `?` suffix | `valid?`, `active?`, `persisted?` |
| Dangerous methods | `!` suffix | `save!`, `destroy!`, `process_order!` |
| Variables (local) | `snake_case` | `order_items`, `current_user` |
| Instance variables | `@snake_case` | `@user`, `@order_items` |
| Constants | `SCREAMING_SNAKE_CASE` | `MAX_RETRIES`, `DEFAULT_TIMEOUT` |
| Controllers | plural `CamelCase` | `UsersController`, `OrdersController` |
| Models | singular `CamelCase` | `User`, `OrderItem`, `PaymentMethod` |
| Migrations | `YYYYMMDDHHMMSS_snake_case.rb` | `20260612120000_create_users.rb` |
| Services | `app/services/` | `CreateOrderService`, `ProcessPaymentService` |
| Serializers | `XxxSerializer` | `UserSerializer`, `OrderSerializer` |
| Policies | `XxxPolicy` | `UserPolicy`, `OrderPolicy` |
| Forms | `XxxForm` | `RegistrationForm`, `CheckoutForm` |
| Factories | `snake_case.rb` | `users.rb`, `orders.rb` |
| Traits | `snake_case` | `:with_address`, `:paid` |

**Acronyms: UPPERCASE, consistent.** `HTTP`, `JSON`, `XML`, `YAML`, `API`, `URL`, `URI`, `UUID`, `CSV`, `HTML`, `SSL`, `TLS`, `DB`, `SQL`, `JWT`, `MCP`, `A2A`. Do **not** mix `Api` and `API` in the same project.

---

## Project Structure

Default layout for Rails projects adopting this blueprint:

```
.
├── app/
│   ├── controllers/        ← thin controllers: parse params → authorize → call service → respond
│   │   └── concerns/
│   ├── models/              ← validations, associations, scopes, sparing callbacks
│   │   └── concerns/
│   ├── services/            ← business logic layer (Rails app/services/)
│   ├── serializers/         ← response shaping (Alba, Blueprinter, or jbuilder)
│   ├── policies/            ← authorization (Pundit)
│   ├── forms/               ← form objects for complex inputs
│   └── views/               ← view templates (API-only apps may skip this)
├── config/                  ← Rails configuration
│   ├── locales/             ← I18n translation files
│   └── environments/        ← environment-specific config
├── db/
│   ├── migrate/             ← database migrations
│   ├── schema.rb            ← schema snapshot (or structure.sql for production)
│   └── seeds.rb             ← seed data
├── lib/                     ← shared code not specific to this app
│   └── tasks/               ← custom Rake tasks
├── spec/                    ← RSpec tests
│   ├── models/
│   ├── services/
│   ├── requests/            ← integration/request specs
│   ├── policies/
│   ├── forms/
│   ├── factories/           ← FactoryBot factories
│   └── support/             ← spec helpers, shared contexts
├── .github/
│   ├── workflows/ci.yml     ← CI pipeline
│   └── ISSUE_TEMPLATE/      ← issue templates
├── AGENTS.md                ← this file
├── CLAUDE.md                ← Claude Code bridge
├── GEMINI.md                ← Gemini bridge
├── Makefile                 ← development commands
├── Gemfile                  ← dependency manifest
├── Rakefile                 ← Rails Rakefile
├── .rubocop.yml             ← RuboCop configuration (Shopify-inherited)
├── .erb-lint.yml            ← ERB linting
├── .pre-commit-config.yaml  ← pre-commit hooks
├── .editorconfig            ← editor settings
├── .gitignore               ← file ignores
├── docker-compose.yml       ← local services (PostgreSQL, Redis)
└── README.md                ← project readme
```

### Layer Rules

Imports flow **downward only**. Never circular.

| Layer | Accepts input from | Delegates to | Must not |
|---|---|---|---|
| Controllers | HTTP request | Services, Forms, Policies | Business logic, direct DB calls |
| Services | Controllers, Jobs | Models, external APIs | Active Record queries, HTTP directly |
| Models | Services | DB via AR, scopes | External API calls, HTTP |
| Forms | Controllers | Validation, persistence | Business logic |
| Policies | Controllers | Authorization checks | Persistence |
| Serializers | Controllers | Response shaping | Business logic |
| `lib/` | Anywhere | Framework-agnostic utils | Rails/AR dependencies |

**Key rules:**
- Controllers parse params, authorize (via Pundit), delegate to services, serialize responses. No business logic.
- Services contain business logic as plain Ruby objects. They depend on models via ActiveRecord.
- Models handle validations, associations, scopes, and sparing callbacks. No external HTTP calls.
- `lib/` must be completely decoupled from Rails and Active Record.
- Shared behavior lives in `ActiveSupport::Concern` within the appropriate app directory.

---

## Quality Gates

All gates must pass before merge. `make ci-check` runs the local core pipeline. GitHub Actions runs the same core gates.

| Gate | Command | Required |
|---|---|---|
| Lint | `bundle exec rubocop` | clean (Shopify standard) |
| Security | `bundle exec brakeman -q` | clean |
| Deps audit | `bundle exec bundler-audit` | clean (after database update) |
| Test | `bundle exec rspec` | passes |
| Coverage | `COVERAGE=true bundle exec rspec` | meets layer targets |
| DB ready | `make db-prepare` | services running, schema loaded |
| CI | `make ci-check` | green |

---

## Test Mandate

**Every code-writing task MUST produce `_spec.rb` files alongside production code.** This is non-negotiable. CI enforces the runnable checks; reviewers enforce package-level coverage expectations and the presence of meaningful tests.

### Requirements

- Every **app directory modified** must have corresponding `spec/` files committed in the same push.
- Use `RSpec.describe`, `let`/`let!`, `subject`, `context`, `it`, and `expect` idioms.
- Use `described_class` to reference the class under test.
- Use FactoryBot for model fixtures; keep factories in `spec/factories/`.
- Use `build(:factory)` over `create(:factory)` when DB persistence is not needed.
- Request specs for every endpoint: test success, validation errors, authorization failures, edge cases.
- Model specs for every validation, association, scope, and custom method.
- Service specs for every public method: test happy path, errors, edge cases.
- Use `travel_to` for time-dependent tests. Never use `sleep`.

Coverage targets by layer (enforced by review, not CI):

| Layer | Coverage |
|---|---|
| `app/models/` | 90%+ |
| `app/services/` | 80%+ |
| `app/policies/` | 90%+ |
| `app/forms/` | 90%+ |
| `app/controllers/` | 70%+ |
| `app/serializers/` | 80%+ |

### Rejection Process

If `bundle exec rspec` fails or any modified directory shows <80% coverage, the work is rejected until fixed. There is no "we'll add tests later."

### Standard RSpec Pattern

Use this template for every new spec file. Adapt block names, but keep the shape.

```ruby
# frozen_string_literal: true

RSpec.describe TargetClass do
  describe "#method_name" do
    subject(:result) { described_class.new(params).call }

    context "with valid params" do
      let(:params) { { key: "value" } }
      it { is_expected.to be_success }
    end

    context "with invalid params" do
      let(:params) { { key: nil } }
      it { is_expected.to be_failure }
    end

    context "when record does not exist" do
      let(:params) { { key: "missing" } }
      it { expect { result }.to raise_error(ActiveRecord::RecordNotFound) }
    end
  end
end
```

---

## Coding Rules

Strict. Reviewers will flag violations.

### DO

- **DO** use `config/credentials.yml.enc` for secrets. Never commit plaintext secrets.
- **DO** use `app/services/` for business logic. Keep controllers thin.
- **DO** use Strong Parameters in every controller action.
- **DO** use `find_by!(...)` over `find_by(...)` with custom nil checks — or use `find` when the primary key is used.
- **DO** use `save!`, `update!`, `destroy!`, `create!` — raise on failure unless you explicitly handle the non-bang return.
- **DO** use scopes over class methods for query encapsulation: `scope :active, -> { where(active: true) }`.
- **DO** use `delegate` for Law of Demeter compliance.
- **DO** use `includes`, `eager_load`, or `preload` to avoid N+1 queries.
- **DO** use `Time.current` and `Date.current` over `Time.now` and `Date.today` (timezone-aware).
- **DO** use `ActiveRecord::Base.transaction` for multi-step database operations.
- **DO** use `I18n.l` and `I18n.t` for locale-aware output.
- **DO** use `Rails.cache.fetch` with explicit `expires_in` for caching.
- **DO** use `enum` with hash syntax: `enum status: { active: 0, archived: 1 }`.
- **DO** use `NOT NULL`, `UNIQUE`, and `FOREIGN KEY` constraints at the database level, mirrored by model validations.
- **DO** write reversible migrations: use the `change` method, or provide `up`/`down` when `change` cannot infer reversal.
- **DO** use `has_secure_password` for password hashing.
- **DO** use Pundit for authorization in API apps; use `before_action :authenticate_user!` in session-based apps.
- **DO** use `ActiveJob` with Solid Queue, Sidekiq, or GoodJob for background jobs.
- **DO** use `.order(id: :asc)` when ordering is required (PostgreSQL default ordering is undefined).
- **DO** use `.strict_loading!` for models that should never lazy-load associations.
- **DO** use `validate :custom_method` for complex validations that span multiple attributes.
- **DO** use `ActiveSupport::Concern` for shared behavior in models/controllers.
- **DO** freeze string literals with `# frozen_string_literal: true` at the top of every Ruby file.
- **DO** raise custom error classes in services (e.g., `Users::Create::InvalidEmailError`).
- **DO** add database indexes for foreign keys and frequently queried columns.
- **DO** make all lines of your methods operate on the same level of abstraction (Single Level of Abstraction Principle).

### DO NOT

- **DO NOT** put business logic in controllers or views — use services.
- **DO NOT** skip database-level constraints — never rely solely on model validations.
- **DO NOT** use `before_action :verify_authenticity_token` as a security shortcut. Use proper CSRF tokens or API tokens.
- **DO NOT** use `update_attribute` — it bypasses validations. Use `update` or `update!`.
- **DO NOT** introduce N+1 queries. Use Bullet in development to catch them.
- **DO NOT** skip request specs for API endpoints.
- **DO NOT** use instance variables in API controllers — use serializers/view objects.
- **DO NOT** use `rescue_from Exception` at the application level — only rescue known exception classes.
- **DO NOT** store secrets, API keys, or passwords in source code, `.env`, or committed config files.
- **DO NOT** skip migration reversibility.
- **DO NOT** add commented-out code to the repository.
- **DO NOT** use `link_to`, `button_to`, `form_for`, or `form_tag` in API-only mode.
- **DO NOT** use `eval`, `send`, `method_missing` for dynamic dispatch unless absolutely necessary and protected by an allowlist.
- **DO NOT** add `binding.pry` or `debugger` to committed code.
- **DO NOT** use `&.` (safe navigation) to suppress nil errors without handling the nil case explicitly.
- **DO NOT** use `default_scope` — it makes queries unpredictable and tests leaky.
- **DO NOT** write callbacks that create side effects (send emails, call external APIs). Use service objects instead.
- **DO NOT** put conditional logic in views — extract to presenters or helpers.
- **DO NOT** use `sleep` in code or tests — use `travel_to` or WebMock delays.
- **DO NOT** add new top-level Ruby gems without justification in the PR description.
- **DO NOT** rescue `Exception` or `StandardError` broadly; rescue specific error classes.
- **DO NOT** use `rails console` output as proof of correctness — write a test.

### Security Defaults

- Treat all external input as untrusted.
- Validate request params at the controller boundary (Strong Params) and at the model/form level.
- Use parameterized queries or ActiveRecord's query interface — never raw SQL interpolation.
- Set `config.force_ssl = true` in production.
- Use `config.hosts` allowlist in production to prevent DNS rebinding.
- Keep `protect_from_forgery` enabled in non-API apps. Do not disable it.
- Use `has_secure_token` or `SecureRandom` for API token generation.
- Set `config.active_record.query_log_tags_enabled = true` for observability.
- Log no secrets, tokens, passwords, or session cookies.
- Prefer allowlists over denylists for commands, paths, enum values, and external integrations.
- Keep secrets out of source, test fixtures, logs, screenshots, and agent memory files.

---

## Build & Run

### Prerequisites

| Tool | Version | Install |
|---|---|---|
| Ruby | 3.4+ | `rbenv install 3.4.x` or `asdf install ruby 3.4.x` |
| Rails | 8.x | `gem install rails` |
| Node.js | 20+ | `brew install node@20` (if using JS bundler) |
| PostgreSQL | 17+ | `brew install postgresql@17` |
| Redis | 7+ | `brew install redis` |
| Bundler | latest | `gem install bundler` |
| `pre-commit` | latest | `brew install pre-commit` |

CI pins Ruby version in `.github/workflows/ci.yml`. When updating Ruby or Rails versions, update the matching CI environment variables in the same change.

### Common Commands

```bash
make help             # show all available targets
make setup            # bin/setup (bundle install + db create + migrate + seed)
make lint             # bundle exec rubocop
make lint-fix         # bundle exec rubocop -A (auto-correct)
make annotate         # update model/schema annotations
make security         # bundle exec brakeman -q
make audit            # bundle exec bundler-audit
make test             # bundle exec rspec
make test-coverage    # COVERAGE=true bundle exec rspec
make ci-check         # lint + security + audit + test
make db-prepare       # check services + create DB + load schema
make db-migrate       # rails db:migrate
make db-rollback      # rails db:rollback
make db-reset         # rails db:reset (drop + create + migrate + seed)
make clean            # rm -rf tmp/, log/*, coverage/
```

Use `make help` as the command index. If a Make target and this document disagree, fix the document or the target in the same change.

---

## Pre-commit Hook

The pre-commit hook runs on every commit and is the **first line of defense** before CI.

### Install

```bash
pre-commit install
```

### What It Does

| Hook | Purpose |
|---|---|
| `trailing-whitespace` | Strips trailing whitespace |
| `end-of-file-fixer` | Ensures files end with a newline |
| `check-yaml` | Validates YAML syntax |
| `check-merge-conflict` | Blocks commits with conflict markers |
| `check-added-large-files` | Rejects files over 1 MB |
| `check-case-conflict` | Blocks case-insensitive filename collisions |
| `mixed-line-ending` | Ensures LF line endings |
| `rubocop` | Runs RuboCop on staged Ruby files (timeout 2m) |

If any of these fail, the commit is **blocked**. Fix the issues and re-commit.

Run all hooks manually with:

```bash
pre-commit run --all-files
```

---

## Style References

The definitive Ruby/Rails style guides (in order of authority for this project):

1. [**Shopify Ruby Style Guide**](https://ruby-style-guide.shopify.dev/) — the Shopify standard (used via `rubocop-shopify`).
2. [**Ruby Style Guide**](https://rubystyle.guide) — the community Ruby standard.
3. [**Rails Style Guide**](https://rails.rubystyle.guide) — community Rails conventions.
4. [**RSpec Style Guide**](https://rspec.rubystyle.guide) — community RSpec conventions.
5. [**Better Specs**](https://www.betterspecs.org) — RSpec best practices with rationale.

Style references are ordered by authority. When `rubocop-shopify` and the community guide disagree, `rubocop-shopify` wins.

---

## Commit Style (Conventional Commits)

Use [Conventional Commits](https://www.conventionalcommits.org/). Examples:

- `feat:` — new feature for user/agent
- `fix:` — bug fix
- `chore:` — dependency bumps, tooling, CI
- `docs:` — documentation only
- `refactor:` — code change with no behavior change
- `test:` — adding or correcting tests
- `perf:` — performance improvement
- `ci:` — CI/CD changes
- `build:` — build system or external dependency changes

---

## License

MIT — see [`LICENSE`](LICENSE).
