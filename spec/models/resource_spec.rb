require 'rails_helper'

RSpec.describe Resource, type: :model do
  it "has a valid factory" do
    expect(build(:resource)).to be_valid
  end

  it "requires a name, slug and category" do
    resource = build(:resource, name: nil, slug: nil, category: nil)

    expect(resource).not_to be_valid
    expect(resource.errors.attribute_names).to include(:name, :slug, :category)
  end

  it "requires a unique slug among non-deleted resources" do
    create(:resource, slug: "sidekiq")
    duplicate = build(:resource, slug: "sidekiq")

    expect(duplicate).not_to be_valid
  end

  it "normalizes the slug to a stripped, downcased value" do
    resource = create(:resource, slug: "  Sidekiq ")

    expect(resource.slug).to eq("sidekiq")
  end

  it "defaults to the pending_review status" do
    resource = Resource.new(name: "X", slug: "x", kind: "gem", category: build(:category))

    expect(resource.status).to eq("pending_review")
  end

  it "exposes string-backed kind and status enums" do
    resource = create(:resource, kind: "tool", status: "archived")

    expect(resource.tool?).to be(true)
    expect(resource.archived?).to be(true)
  end

  it "finds resources by name or summary via full text search" do
    match = create(:resource, name: "Sidekiq", summary: "Background jobs for Ruby")
    create(:resource, name: "GoodJob", summary: "Postgres-based jobs")

    expect(Resource.search_full_text("Sidekiq")).to contain_exactly(match)
  end

  it "finds resources by an associated tag name via full text search" do
    match = create(:resource)
    tag = create(:tag, name: "background-jobs")
    create(:resource_tag, resource: match, tag: tag)

    expect(Resource.search_full_text("background-jobs")).to contain_exactly(match)
  end

  it "soft-deletes instead of removing the row" do
    resource = create(:resource)

    expect { resource.destroy }.to change(Resource, :count).by(-1)
    expect(Resource.unscoped.find(resource.id)).to be_present
  end
end
