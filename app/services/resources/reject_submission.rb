module Resources
  class RejectSubmission < ApplicationService
    def initialize(submission:, reviewer:, notes: nil)
      @submission = submission
      @reviewer = reviewer
      @notes = notes
    end

    def call
      ApplicationRecord.transaction do
        submission.start_review! if submission.pending?
        submission.reject!
        submission.update!(reviewer: reviewer, review_notes: notes)

        AuditLog.create!(
          user: reviewer,
          action: "rejected_submission",
          auditable: submission,
          metadata: { notes: notes }
        )
      end

      submission
    end

    private

    attr_reader :submission, :reviewer, :notes
  end
end
