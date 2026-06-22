require "rails_helper"

RSpec.describe Collections::Reorder do
  it "updates the position of each resource to match the given order" do
    collection = create(:collection)
    first = create(:resource)
    second = create(:resource)
    create(:collection_resource, collection: collection, resource: first, position: 0)
    create(:collection_resource, collection: collection, resource: second, position: 1)

    described_class.call(collection: collection, resource_ids: [ second.id, first.id ])

    expect(collection.resources).to eq([ second, first ])
  end
end
