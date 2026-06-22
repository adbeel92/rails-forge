FactoryBot.define do
  factory :comparison_score do
    comparison_criterion
    resource
    value { "Excellent" }
    notes { "Backed by Redis, battle-tested in production." }
  end
end
