FactoryBot.define do
  factory :resource do
    sequence(:name) { |n| "Resource #{n}" }
    sequence(:slug) { |n| "resource-#{n}" }
    kind { "gem" }
    summary { "A short description of what this resource does." }
    repo_url { "https://github.com/example/example" }
    docs_url { "https://example.com/docs" }
    status { "active" }
    rails_compatibility { [ "7.1", "8.0" ] }
    category
  end
end
