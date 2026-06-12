.PHONY: help setup lint lint-fix annotate security audit test test-coverage db-prepare db-migrate db-rollback db-reset ci-check clean

help:
	@echo "Available targets:"
	@echo "  setup          - Install dependencies and prepare the database"
	@echo "  lint           - Run RuboCop"
	@echo "  lint-fix       - Run RuboCop with auto-correct"
	@echo "  annotate       - Update model/schema annotations (annotaterb)"
	@echo "  security       - Run Brakeman security scanner"
	@echo "  audit          - Run Bundler Audit for vulnerable gems"
	@echo "  test           - Run RSpec test suite"
	@echo "  test-coverage  - Run RSpec with SimpleCov coverage report"
	@echo "  db-prepare     - Create database and load schema from scratch"
	@echo "  db-migrate     - Run pending database migrations"
	@echo "  db-rollback    - Rollback the last database migration"
	@echo "  db-reset       - Drop, create, and migrate the database"
	@echo "  ci-check       - Run full CI pipeline (lint + security + audit + test)"
	@echo "  clean          - Remove tmp/, log/*, and coverage/"

setup:
	bin/setup

lint:
	bundle exec rubocop

lint-fix:
	bundle exec rubocop -A

annotate:
	bundle exec annotaterb

security:
	bundle exec brakeman -q

audit:
	bundle exec bundler-audit

test:
	bundle exec rspec

test-coverage:
	COVERAGE=true bundle exec rspec

db-prepare:
	@echo "Checking PostgreSQL..."
	@pg_isready -q || (echo "PostgreSQL is not running" && exit 1)
	@echo "Checking Redis..."
	@redis-cli ping > /dev/null || (echo "Redis is not running" && exit 1)
	@echo "Creating database and loading schema..."
	@bin/rails db:create db:schema:load
	@echo "Database is ready."

db-migrate:
	bundle exec rails db:migrate

db-rollback:
	bundle exec rails db:rollback

db-reset:
	bundle exec rails db:reset

ci-check: lint security audit test

clean:
	rm -rf tmp/cache/*
	rm -rf log/*
	rm -rf coverage/
	touch log/.keep tmp/.keep
