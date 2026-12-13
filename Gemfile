# frozen_string_literal: true

source 'https://rubygems.org'
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

# Declare your gem's dependencies in sn-foil-rails.gemspec.
# Bundler will treat runtime dependencies like base dependencies, and
# development dependencies will be added by default to the :development group.
gemspec

# Declare any dependencies that are still in development here instead of in
# your gemspec. These might include edge Rails or gems from your path or
# Git. Remember to move these dependencies to your gemspec before releasing
# your gem to rubygems.org.

# To use a debugger
# gem 'byebug', group: [:development, :test]

group :development, :test do
  gem 'blueprinter'
  gem 'bundler-audit', '~> 0.9.0'
  gem 'database_cleaner-active_record'
  gem 'debug', '~> 1.10'
  gem 'factory_bot', '~> 6.0'
  gem 'fasterer', '~> 0.11.0'
  gem 'kaminari'
  gem 'net-smtp'
  gem 'puma'
  gem 'rake', '~> 13.0'
  gem 'rubocop', '~> 1.81'
  gem 'rubocop-performance', '~> 1.25'
  gem 'rubocop-rails', '~> 2.30'
  gem 'rubocop-rspec', '~> 3.9'
  gem 'sqlite3', platform: :mri

  # CI sets RAILS_VERSION (for example 7.1) to test the oldest supported Rails.
  rails_version = ENV.fetch('RAILS_VERSION', '')
  if rails_version.empty?
    gem 'rails', '~> 8.1', '>= 8.1.4.1'
    gem 'rspec-rails', '~> 8.0'
  else
    gem 'rails', "~> #{rails_version}.0"
    gem 'rspec-rails', '~> 7.0'
    # Rails before 8.1 passes quirks_mode to JSON.generate, which json 3 rejects
    gem 'json', '< 3'
  end
end
