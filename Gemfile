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
  gem 'bundler-audit', '~> 0.9.3'
  gem 'database_cleaner-active_record'
  gem 'debug', '~> 1.11'
  gem 'factory_bot', '~> 6.7'
  gem 'fasterer', '~> 0.11.0'
  gem 'kaminari'
  gem 'net-smtp'
  gem 'puma'
  gem 'rails', '~> 8.1', '>= 8.1.4.1'
  gem 'rake', '~> 13.4'
  gem 'rspec-rails', '~> 8.1'
  gem 'rubocop', '~> 1.93'
  gem 'rubocop-performance', '~> 1.27'
  gem 'rubocop-rails', '~> 2.38'
  gem 'rubocop-rspec', '~> 3.11'
  gem 'sqlite3', platform: :mri
end
