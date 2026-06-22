require 'rails_helper'

RSpec.describe Bookmark, type: :model do
  it "has a valid factory" do
    expect(build(:bookmark)).to be_valid
  end

  it "does not allow bookmarking the same resource twice" do
    user = create(:user)
    resource = create(:resource)
    create(:bookmark, user: user, resource: resource)

    duplicate = build(:bookmark, user: user, resource: resource)

    expect(duplicate).not_to be_valid
  end
end
