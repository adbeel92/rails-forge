require 'rails_helper'

RSpec.describe CollectionResource, type: :model do
  it "has a valid factory" do
    expect(build(:collection_resource)).to be_valid
  end

  it "does not allow adding the same resource to a collection twice" do
    collection = create(:collection)
    resource = create(:resource)
    create(:collection_resource, collection: collection, resource: resource)

    duplicate = build(:collection_resource, collection: collection, resource: resource)

    expect(duplicate).not_to be_valid
  end
end
