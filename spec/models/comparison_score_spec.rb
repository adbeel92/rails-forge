require 'rails_helper'

RSpec.describe ComparisonScore, type: :model do
  it "has a valid factory" do
    expect(build(:comparison_score)).to be_valid
  end

  it "does not allow scoring the same resource twice for the same criterion" do
    criterion = create(:comparison_criterion)
    resource = create(:resource)
    create(:comparison_score, comparison_criterion: criterion, resource: resource)

    duplicate = build(:comparison_score, comparison_criterion: criterion, resource: resource)

    expect(duplicate).not_to be_valid
  end
end
