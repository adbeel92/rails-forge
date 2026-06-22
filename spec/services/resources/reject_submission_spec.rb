require "rails_helper"

RSpec.describe Resources::RejectSubmission do
  it "moves the submission to rejected and records the reviewer and notes" do
    submission = create(:submission)
    reviewer = create(:user, :admin)

    described_class.call(submission: submission, reviewer: reviewer, notes: "Not Rails 8 compatible")

    submission.reload
    expect(submission).to be_rejected
    expect(submission.reviewer).to eq(reviewer)
    expect(submission.review_notes).to eq("Not Rails 8 compatible")
  end

  it "does not create a Resource" do
    submission = create(:submission)
    reviewer = create(:user, :admin)

    expect { described_class.call(submission: submission, reviewer: reviewer) }
      .not_to change(Resource, :count)
  end

  it "records an audit log entry" do
    submission = create(:submission)
    reviewer = create(:user, :admin)

    described_class.call(submission: submission, reviewer: reviewer, notes: "Duplicate")

    log = AuditLog.last
    expect(log.action).to eq("rejected_submission")
    expect(log.metadata["notes"]).to eq("Duplicate")
  end
end
