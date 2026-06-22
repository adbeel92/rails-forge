require 'rails_helper'

RSpec.describe AuditLog, type: :model do
  it "has a valid factory" do
    expect(build(:audit_log)).to be_valid
  end

  it "requires an action" do
    expect(build(:audit_log, action: nil)).not_to be_valid
  end

  it "can be attached to any auditable record" do
    resource = create(:resource)
    log = create(:audit_log, auditable: resource, action: "edited")

    expect(log.auditable).to eq(resource)
  end
end
