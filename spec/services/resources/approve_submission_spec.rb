require "rails_helper"

RSpec.describe Resources::ApproveSubmission do
  it "publishes the submission as an active Resource" do
    submission = create(:submission, name: "Sidekiq", slug: "sidekiq")
    reviewer = create(:user, :admin)

    resource = described_class.call(submission: submission, reviewer: reviewer)

    expect(resource).to be_a(Resource)
    expect(resource).to be_active
    expect(resource.name).to eq("Sidekiq")
  end

  it "moves the submission to approved and records the reviewer" do
    submission = create(:submission)
    reviewer = create(:user, :admin)

    described_class.call(submission: submission, reviewer: reviewer)

    expect(submission.reload).to be_approved
    expect(submission.reviewer).to eq(reviewer)
  end

  it "records an audit log entry" do
    submission = create(:submission)
    reviewer = create(:user, :admin)

    resource = described_class.call(submission: submission, reviewer: reviewer)

    log = AuditLog.last
    expect(log.action).to eq("approved_submission")
    expect(log.user).to eq(reviewer)
    expect(log.auditable).to eq(submission)
    expect(log.metadata["resource_id"]).to eq(resource.id)
  end

  it "works directly from the in_review state" do
    submission = create(:submission)
    submission.start_review!
    reviewer = create(:user, :admin)

    expect { described_class.call(submission: submission, reviewer: reviewer) }.not_to raise_error
  end
end
