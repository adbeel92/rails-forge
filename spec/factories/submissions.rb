FactoryBot.define do
  factory :submission do
    user
    category
    sequence(:name) { |n| "Submitted Gem #{n}" }
    sequence(:slug) { |n| "submitted-gem-#{n}" }
    kind { "gem" }
    summary { "A gem proposed by the community." }
    repo_url { "https://github.com/example/example" }
    docs_url { "https://example.com/docs" }
    rails_compatibility { [ "8.0" ] }
  end
end
