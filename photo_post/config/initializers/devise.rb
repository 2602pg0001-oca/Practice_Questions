# frozen_string_literal: true

Devise.setup do |config|
  config.authentication_keys = [:name]
  config.case_insensitive_keys = [:name]
  config.strip_whitespace_keys = [:name]

  # Keep all the other existing Devise configuration here.
end