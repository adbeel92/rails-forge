require 'rails_helper'

RSpec.describe Category, type: :model do
  it "has a valid factory" do
    expect(build(:category)).to be_valid
  end

  it "requires a name" do
    expect(build(:category, name: nil)).not_to be_valid
  end

  it "requires a unique slug among non-deleted categories" do
    create(:category, slug: "background-jobs")
    duplicate = build(:category, slug: "background-jobs")

    expect(duplicate).not_to be_valid
  end

  it "normalizes the slug to a stripped, downcased value" do
    category = create(:category, slug: "  Background-Jobs ")

    expect(category.slug).to eq("background-jobs")
  end

  it "allows nesting categories under a parent" do
    parent = create(:category)
    child = create(:category, parent: parent)

    expect(parent.children).to include(child)
  end

  it "soft-deletes instead of removing the row" do
    category = create(:category)

    expect { category.destroy }.to change(Category, :count).by(-1)
    expect(Category.unscoped.find(category.id)).to be_present
  end
end
