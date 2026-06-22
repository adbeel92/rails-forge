require 'rails_helper'

RSpec.describe SubmissionPolicy, type: :policy do
  let(:owner) { create(:user) }
  let(:submission) { create(:submission, user: owner) }

  permissions :create? do
    it "denies guests" do
      expect(described_class).not_to permit(nil, submission)
    end

    it "grants logged-in users" do
      expect(described_class).to permit(owner, submission)
    end
  end

  permissions :show? do
    it "grants the submission's owner" do
      expect(described_class).to permit(owner, submission)
    end

    it "denies other members" do
      expect(described_class).not_to permit(create(:user), submission)
    end

    it "grants admins" do
      expect(described_class).to permit(create(:user, :admin), submission)
    end
  end

  permissions :update? do
    it "denies the owner" do
      expect(described_class).not_to permit(owner, submission)
    end

    it "grants admins" do
      expect(described_class).to permit(create(:user, :admin), submission)
    end
  end

  describe ".scope" do
    it "only includes the user's own submissions for non-admins" do
      mine = create(:submission, user: owner)
      create(:submission)

      resolved = described_class::Scope.new(owner, Submission.all).resolve

      expect(resolved).to contain_exactly(mine)
    end

    it "includes every submission for admins" do
      create(:submission)
      create(:submission)

      resolved = described_class::Scope.new(create(:user, :admin), Submission.all).resolve

      expect(resolved.count).to eq(2)
    end
  end
end
