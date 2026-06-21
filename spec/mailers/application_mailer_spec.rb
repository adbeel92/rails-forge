require "rails_helper"

RSpec.describe ApplicationMailer do
  it "defaults the from address and layout for all mailers" do
    expect(described_class.default[:from]).to be_present
    expect(described_class._layout).to eq("mailer")
  end
end
