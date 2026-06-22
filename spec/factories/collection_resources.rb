FactoryBot.define do
  factory :collection_resource do
    collection
    resource
    sequence(:position)
  end
end
