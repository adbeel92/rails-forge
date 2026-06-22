FactoryBot.define do
  factory :audit_log do
    user
    action { "approved" }
    auditable factory: :submission
    metadata { { reason: "meets quality bar" } }
  end
end
