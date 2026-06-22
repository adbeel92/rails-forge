FactoryBot.define do
  factory :vote do
    user
    votable factory: :resource
  end
end
