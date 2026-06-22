require "rails_helper"

RSpec.describe Resources::FilteredQuery do
  it "filters by category" do
    category = create(:category)
    match = create(:resource, category: category)
    create(:resource)

    result = described_class.call(Resource.all, category_id: category.id)

    expect(result).to contain_exactly(match)
  end

  it "filters by kind" do
    match = create(:resource, kind: "tool")
    create(:resource, kind: "gem")

    result = described_class.call(Resource.all, kind: "tool")

    expect(result).to contain_exactly(match)
  end

  it "filters by tag name" do
    match = create(:resource)
    create(:resource_tag, resource: match, tag: create(:tag, name: "background-jobs"))
    create(:resource)

    result = described_class.call(Resource.all, tag: "background-jobs")

    expect(result).to contain_exactly(match)
  end

  it "filters by Rails compatibility" do
    match = create(:resource, rails_compatibility: [ "8.0" ])
    create(:resource, rails_compatibility: [ "7.1" ])

    result = described_class.call(Resource.all, rails_version: "8.0")

    expect(result).to contain_exactly(match)
  end

  it "returns everything when no filters are given" do
    create_list(:resource, 2)

    result = described_class.call(Resource.all, {})

    expect(result.count).to eq(2)
  end
end
