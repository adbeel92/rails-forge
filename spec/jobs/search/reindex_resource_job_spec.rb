require "rails_helper"

RSpec.describe Search::ReindexResourceJob do
  it "delegates to Search::ReindexResource" do
    expect(Search::ReindexResource).to receive(:call)

    described_class.perform_now
  end
end
