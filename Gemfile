source "https://rubygems.org"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 8.0.2"
# Use postgresql as the database for Active Record
gem "pg", "~> 1.5"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", "~> 7.1"
# Build JSON APIs with ease [https://github.com/rails/jbuilder]
# gem "jbuilder"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
# gem "tzinfo-data", platforms: %i[ windows jruby ]

# Use the database-backed adapters for Rails.cache, Active Job, and Action Cable
# gem "solid_cache"
# gem "solid_queue"
# gem "solid_cable"

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
# gem "kamal", require: false

# Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem "thruster", require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
# gem "image_processing", "~> 1.2"

# Use Rack CORS for handling Cross-Origin Resource Sharing (CORS), making cross-origin Ajax possible
gem "rack-cors", "~> 3.0"

gem "http_accept_language", "~> 2.1"
gem "rbac-ruby", "~> 2.0", require: "rbac"

group :development, :test do
  gem "brakeman", require: false
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"
  gem "rubocop-factory_bot", "~> 2.27"
  gem "rubocop-performance", "~> 1.25"
  gem "rubocop-rails", "~> 2.31"
  gem "rubocop-rails-omakase", require: false
  gem "rubocop-rspec", "~> 3.5"
  gem "rubocop-rspec_rails", "~> 2.31"

  gem "dotenv", "~> 3.1"
  gem "factory_bot_rails", "~> 6.5"
  gem "reek", "~> 6.5"
  gem "rspec-rails", "~> 8.0"

  gem "rspec-timecop", "~> 0.4.0"

  gem "bullet", "~> 8.0"
end

group :test do
  gem "simplecov", "~> 0.21", require: false
  gem "simplecov-cobertura", "~> 3.0", require: false

  gem "rspec-sidekiq", "~> 5.1"

  gem "rspec_junit_formatter", "~> 0.6.0", require: false
end

gem "rest-client", "~> 2.1"

gem "pry", "~> 0.15.2"

gem "sidekiq", "~> 8.0"
gem "sidekiq-cron", "~> 2.3"

gem "bunny", "~> 2.24"
