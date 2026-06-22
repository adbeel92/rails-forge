require "rails_helper"

RSpec.describe Search::ReindexResource do
  it "refreshes the materialized view with newly created resources" do
    resource = create(:resource, name: "Sidekiq")

    described_class.call

    expect(ResourceSearchIndex.find_by(resource_id: resource.id)).to be_present
  end
end
