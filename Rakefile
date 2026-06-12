# Add your own tasks in files placed in lib/tasks ending in .rake,
# for example lib/tasks/capistrano.rake, and they will automatically be available to Rake.

require_relative "config/application"

Rails.application.load_tasks

namespace :ci do
  desc "Run all CI checks locally"
  task all: %w[rubocop brakeman bundler:audit spec]
end
