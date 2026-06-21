require "rails_helper"

RSpec.describe ApplicationRecord do
  it "is the abstract base class for all models" do
    expect(described_class.abstract_class).to be(true)
  end
end
