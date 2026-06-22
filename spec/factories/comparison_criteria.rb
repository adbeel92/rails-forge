FactoryBot.define do
  factory :comparison_criterion do
    comparison
    sequence(:name) { |n| "Criterion #{n}" }
    sequence(:position)
  end
end
