require "rails_helper"

RSpec.describe ApplicationJob do
  it "is the abstract base class for all jobs" do
    expect(described_class.ancestors).to include(ActiveJob::Base)
  end
end
