FactoryBot.define do
  factory :comparison do
    sequence(:title) { |n| "Background Jobs Comparison #{n}" }
    sequence(:slug) { |n| "comparison-#{n}" }
  end
end
