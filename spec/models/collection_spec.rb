require 'rails_helper'

RSpec.describe Collection, type: :model do
  it "has a valid factory" do
    expect(build(:collection)).to be_valid
  end

  it "requires a unique slug among non-deleted collections" do
    create(:collection, slug: "api-only-stack")
    duplicate = build(:collection, slug: "api-only-stack")

    expect(duplicate).not_to be_valid
  end

  it "orders its resources by position" do
    collection = create(:collection)
    second = create(:resource)
    first = create(:resource)
    create(:collection_resource, collection: collection, resource: second, position: 1)
    create(:collection_resource, collection: collection, resource: first, position: 0)

    expect(collection.resources).to eq([ first, second ])
  end

  it "soft-deletes instead of removing the row" do
    collection = create(:collection)

    expect { collection.destroy }.to change(Collection, :count).by(-1)
    expect(Collection.unscoped.find(collection.id)).to be_present
  end
end
