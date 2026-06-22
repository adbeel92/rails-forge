require 'rails_helper'

RSpec.describe ResourceSearchIndex, type: :model do
  def refresh_view
    ActiveRecord::Base.connection.execute("REFRESH MATERIALIZED VIEW resource_search_indices")
  end

  it "is read-only" do
    expect(build(:resource).readonly?).to be(false)
    expect(ResourceSearchIndex.new.readonly?).to be(true)
  end

  it "indexes a resource's name, summary and tag names into a tsvector once refreshed" do
    resource = create(:resource, name: "Sidekiq", summary: "Background job processing")
    create(:resource_tag, resource: resource, tag: create(:tag, name: "background-jobs"))

    refresh_view

    entry = ResourceSearchIndex.find(resource.id)

    expect(entry.document).to include("sidekiq", "background", "job")
  end

  it "counts non-deleted votes for the resource" do
    resource = create(:resource)
    create(:vote, votable: resource)
    withdrawn = create(:vote, votable: resource)
    withdrawn.destroy

    refresh_view

    expect(ResourceSearchIndex.find(resource.id).votes_count).to eq(1)
  end
end
