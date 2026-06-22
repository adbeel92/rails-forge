require "rails_helper"

RSpec.describe Resources::TrendingQuery do
  it "orders resources by vote count, most voted first" do
    quiet = create(:resource)
    popular = create(:resource)
    create_list(:vote, 2, votable: popular)
    create(:vote, votable: quiet)

    expect(described_class.call(Resource.all)).to eq([ popular, quiet ])
  end

  it "breaks ties by recency, newest first" do
    older = create(:resource, created_at: 1.day.ago)
    newer = create(:resource, created_at: 1.hour.ago)

    expect(described_class.call(Resource.all)).to eq([ newer, older ])
  end
end
