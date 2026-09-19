source "https://rubygems.org"

# Bundle edge Rails instead: gem "rails", github: "rails/rails", branch: "main"
gem "rails", "~> 8.0.2"
# The modern asset pipeline for Rails [https://github.com/rails/propshaft]
gem "propshaft"
# Use postgresql as the database for Active Record
gem "pg", "~> 1.1"
# Use the Puma web server [https://github.com/puma/puma]
gem "puma", ">= 5.0"
# Bundle and transpile JavaScript [https://github.com/rails/jsbundling-rails]
gem "jsbundling-rails"
# Hotwire's SPA-like page accelerator [https://turbo.hotwired.dev]
gem "turbo-rails"
# Hotwire's modest JavaScript framework [https://stimulus.hotwired.dev]
gem "stimulus-rails"
# Bundle and process CSS [https://github.com/rails/cssbundling-rails]
gem "cssbundling-rails"
# Build JSON APIs with ease [https://github.com/rails/jbuilder]
gem "jbuilder"

# Use Active Model has_secure_password [https://guides.rubyonrails.org/active_model_basics.html#securepassword]
# gem "bcrypt", "~> 3.1.7"

# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem "tzinfo-data", platforms: %i[ windows jruby ]

# Reduces boot times through caching; required in config/boot.rb
gem "bootsnap", require: false

# Deploy this application anywhere as a Docker container [https://kamal-deploy.org]
gem "kamal", require: false

# Add HTTP asset caching/compression and X-Sendfile acceleration to Puma [https://github.com/basecamp/thruster/]
gem "thruster", require: false

# Use Active Storage variants [https://guides.rubyonrails.org/active_storage_overview.html#transforming-images]
# gem "image_processing", "~> 1.2"

# Authorization policies, scoped by role (guest/member/admin)
gem "pundit"
# State machines for Submission and Resource#status
gem "aasm"
# Pagination for catalog and admin listings
gem "pagy"
# Decorators for Resource presentation
gem "draper"
# Soft-delete for Resource, Category, Tag, Comment, Vote
gem "paranoia"
# Full-text search over name/summary/tags via tsvector
gem "pg_search"

# Admin auth + omniauth for public login (Google/GitHub)
gem "devise"
gem "omniauth-google-oauth2"
gem "omniauth-github"
gem "omniauth-rails_csrf_protection"

# Background jobs (gem health refresh, search reindexing) and Action Cable backend
gem "redis"
gem "sidekiq", "~> 7.0"
gem "sidekiq-cron"
gem "sidekiq-unique-jobs"
# Pinned below 3.0: connection_pool 3.0.x has a syntax incompatibility with Ruby 3.3.0
# (anonymous **rest forwarding inside a block raises a SyntaxError at require time).
gem "connection_pool", "~> 3.0"

# Error tracking
gem "sentry-ruby"
gem "sentry-rails"

# Swagger/OpenAPI docs for the public API (Phase 2), generated from request specs
gem "rswag-api"
gem "rswag-ui"

group :development, :test do
  # See https://guides.rubyonrails.org/debugging_rails_applications.html#debugging-with-the-debug-gem
  gem "debug", platforms: %i[ mri windows ], require: "debug/prelude"

  # Static analysis for security vulnerabilities [https://brakemanscanner.org/]
  gem "brakeman", require: false

  # Omakase Ruby styling [https://github.com/rails/rubocop-rails-omakase/]
  gem "rubocop-rails-omakase", require: false

  # Testing: RSpec + factories + HTTP stubbing + coverage
  gem "rspec-rails"
  gem "factory_bot_rails"
  gem "webmock"
  gem "vcr"
  gem "simplecov", require: false

  # Generates Swagger/OpenAPI docs from request specs (spec/requests/api/**)
  gem "rswag-specs"
end

group :development do
  # Use console on exceptions pages [https://github.com/rails/web-console]
  gem "web-console"
end
