require 'rails_helper'

RSpec.describe Submission, type: :model do
  it "has a valid factory" do
    expect(build(:submission)).to be_valid
  end

  it "starts in the pending state" do
    expect(create(:submission)).to be_pending
  end

  it "moves from pending to in_review to approved" do
    submission = create(:submission)

    submission.start_review!
    expect(submission).to be_in_review

    submission.approve!
    expect(submission).to be_approved
  end

  it "moves from in_review to rejected" do
    submission = create(:submission)
    submission.start_review!

    submission.reject!

    expect(submission).to be_rejected
  end

  it "does not allow approving a submission that hasn't started review" do
    submission = create(:submission)

    expect { submission.approve! }.to raise_error(AASM::InvalidTransition)
  end
end
