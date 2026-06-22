require 'rails_helper'

RSpec.describe ResourceTag, type: :model do
  it "has a valid factory" do
    expect(build(:resource_tag)).to be_valid
  end

  it "does not allow tagging the same resource with the same tag twice" do
    resource = create(:resource)
    tag = create(:tag)
    create(:resource_tag, resource: resource, tag: tag)

    duplicate = build(:resource_tag, resource: resource, tag: tag)

    expect(duplicate).not_to be_valid
  end
end
