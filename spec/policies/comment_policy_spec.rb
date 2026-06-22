require 'rails_helper'

RSpec.describe CommentPolicy, type: :policy do
  let(:owner) { create(:user) }
  let(:comment) { create(:comment, user: owner) }

  permissions :create? do
    it "denies guests" do
      expect(described_class).not_to permit(nil, comment)
    end

    it "grants logged-in users" do
      expect(described_class).to permit(owner, comment)
    end
  end

  permissions :update?, :destroy? do
    it "grants the comment's author" do
      expect(described_class).to permit(owner, comment)
    end

    it "denies other members" do
      expect(described_class).not_to permit(create(:user), comment)
    end

    it "grants admins" do
      expect(described_class).to permit(create(:user, :admin), comment)
    end
  end
end
