require 'rails_helper'

RSpec.describe Comparison, type: :model do
  it "has a valid factory" do
    expect(build(:comparison)).to be_valid
  end

  it "requires a unique slug" do
    create(:comparison, slug: "background-jobs")
    duplicate = build(:comparison, slug: "background-jobs")

    expect(duplicate).not_to be_valid
  end

  it "exposes the distinct resources scored across its criteria" do
    comparison = create(:comparison)
    criterion = create(:comparison_criterion, comparison: comparison)
    resource = create(:resource)
    create(:comparison_score, comparison_criterion: criterion, resource: resource)

    expect(comparison.resources).to contain_exactly(resource)
  end
end
