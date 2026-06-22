FactoryBot.define do
  factory :user do
    sequence(:email) { |n| "user#{n}@example.com" }
    password { "password123" }
    role { "member" }

    trait :admin do
      role { "admin" }
    end

    trait :guest do
      role { "guest" }
    end
  end
end
