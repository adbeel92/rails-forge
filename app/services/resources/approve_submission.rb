module Resources
  class ApproveSubmission < ApplicationService
    def initialize(submission:, reviewer:)
      @submission = submission
      @reviewer = reviewer
    end

    def call
      ApplicationRecord.transaction do
        submission.start_review! if submission.pending?
        submission.approve!
        submission.update!(reviewer: reviewer)

        resource = Resource.create!(
          name: submission.name,
          slug: submission.slug,
          kind: submission.kind,
          summary: submission.summary,
          repo_url: submission.repo_url,
          docs_url: submission.docs_url,
          rails_compatibility: submission.rails_compatibility,
          category: submission.category,
          status: "active"
        )

        AuditLog.create!(
          user: reviewer,
          action: "approved_submission",
          auditable: submission,
          metadata: { resource_id: resource.id }
        )

        resource
      end
    end

    private

    attr_reader :submission, :reviewer
  end
end
