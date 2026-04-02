source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.2.0"

gem "rails", "~> 7.1.0"
gem "pg", "~> 1.1"
gem "puma", ">= 5.0"
gem "bootsnap", require: false
gem "rack-cors"
gem "active_model_serializers", "~> 0.10"
gem "sidekiq", "~> 7.0"

group :development, :test do
  gem "debug", platforms: %i[ mri windows ]
end
