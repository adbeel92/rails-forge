require 'rails_helper'

RSpec.describe ComparisonCriterion, type: :model do
  it "has a valid factory" do
    expect(build(:comparison_criterion)).to be_valid
  end

  it "requires a name" do
    expect(build(:comparison_criterion, name: nil)).not_to be_valid
  end
end
