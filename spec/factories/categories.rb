FactoryBot.define do
  factory :category do
    sequence(:name) { |n| "Category #{n}" }
    sequence(:slug) { |n| "category-#{n}" }

    trait :with_parent do
      parent { create(:category) }
    end
  end
end
