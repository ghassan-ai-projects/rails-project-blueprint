source "https://rubygems.org"
ruby ">= 3.4"

# Rails core
gem "rails", "~> 8.0"
gem "puma", "~> 6.0"
gem "pg", "~> 1.6"
gem "redis", "~> 5.0"
gem "bootsnap", require: false

group :development, :test do
  gem "rspec-rails", "~> 7.0"
  gem "factory_bot_rails", "~> 6.0"
  gem "faker", "~> 3.0"
  gem "pry-byebug", "~> 3.10"
  gem "shoulda-matchers", "~> 8.0"
  gem "simplecov", require: false
end

group :development do
  gem "rubocop", "~> 1.73"
  gem "rubocop-shopify", "~> 2.15"
  gem "rubocop-rails", "~> 2.28"
  gem "rubocop-rspec", "~> 3.4"
  gem "rubocop-performance", "~> 1.24"
  gem "rubocop-capybara", "~> 2.21"
  gem "rubocop-factory_bot", "~> 2.27"
  gem "erb_lint", "~> 0.6.0"
  gem "annotaterb", "~> 4.0"
end

group :test do
  gem "brakeman", "~> 6.0"
  gem "bundler-audit", "~> 0.9.0"
  gem "database_cleaner-active_record", "~> 2.0"
  gem "webmock", "~> 3.0"
  gem "vcr", "~> 6.0"
end
