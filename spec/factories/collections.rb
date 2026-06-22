FactoryBot.define do
  factory :collection do
    sequence(:name) { |n| "Collection #{n}" }
    sequence(:slug) { |n| "collection-#{n}" }
    description { "A curated stack for a specific use case." }
  end
end
