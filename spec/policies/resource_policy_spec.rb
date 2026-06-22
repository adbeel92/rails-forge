require 'rails_helper'

RSpec.describe ResourcePolicy, type: :policy do
  let(:resource) { create(:resource) }

  permissions :index?, :show? do
    it "grants access to guests" do
      expect(described_class).to permit(nil, resource)
    end
  end

  permissions :create?, :update?, :destroy? do
    it "denies access to guests and members" do
      expect(described_class).not_to permit(nil, resource)
      expect(described_class).not_to permit(build_stubbed(:user), resource)
    end

    it "grants access to admins" do
      expect(described_class).to permit(build_stubbed(:user, :admin), resource)
    end
  end

  describe ".scope" do
    it "only includes active resources for non-admins" do
      active = create(:resource, status: "active")
      create(:resource, status: "pending_review")

      resolved = described_class::Scope.new(nil, Resource.all).resolve

      expect(resolved).to contain_exactly(active)
    end

    it "includes every resource for admins" do
      create(:resource, status: "active")
      create(:resource, status: "pending_review")

      resolved = described_class::Scope.new(build_stubbed(:user, :admin), Resource.all).resolve

      expect(resolved.count).to eq(2)
    end
  end
end
