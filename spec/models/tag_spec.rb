require 'rails_helper'

RSpec.describe Tag, type: :model do
  it "has a valid factory" do
    expect(build(:tag)).to be_valid
  end

  it "requires a name" do
    expect(build(:tag, name: nil)).not_to be_valid
  end

  it "normalizes the name to a stripped, downcased value" do
    tag = create(:tag, name: "  Rails ")

    expect(tag.name).to eq("rails")
  end

  it "requires a unique name among non-deleted tags" do
    create(:tag, name: "rails")
    duplicate = build(:tag, name: "rails")

    expect(duplicate).not_to be_valid
  end

  it "soft-deletes instead of removing the row" do
    tag = create(:tag)

    expect { tag.destroy }.to change(Tag, :count).by(-1)
    expect(Tag.unscoped.find(tag.id)).to be_present
  end
end
