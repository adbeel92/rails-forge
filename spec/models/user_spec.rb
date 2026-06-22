require 'rails_helper'

RSpec.describe User, type: :model do
  it "has a valid factory" do
    expect(build(:user)).to be_valid
  end

  it "defaults to the member role" do
    expect(create(:user).role).to eq("member")
  end

  it "normalizes email to a stripped, downcased value" do
    user = create(:user, email: "  Test@Example.com ")

    expect(user.email).to eq("test@example.com")
  end

  it "does not allow duplicate emails among non-deleted users" do
    create(:user, email: "duplicate@example.com")
    duplicate = build(:user, email: "duplicate@example.com")

    expect(duplicate).not_to be_valid
  end

  it "allows reusing the email of a soft-deleted user" do
    deleted_user = create(:user, email: "reused@example.com")
    deleted_user.destroy

    expect(build(:user, email: "reused@example.com")).to be_valid
  end

  it "soft-deletes instead of removing the row" do
    user = create(:user)

    expect { user.destroy }.to change(User, :count).by(-1)
    expect(User.unscoped.find(user.id)).to be_present
  end
end
