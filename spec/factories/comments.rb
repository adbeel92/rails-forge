FactoryBot.define do
  factory :comment do
    user
    resource
    body { "This worked great for our API-only Rails 8 app." }
  end
end
