require 'rails_helper'

RSpec.describe Vote, type: :model do
  it "has a valid factory" do
    expect(build(:vote)).to be_valid
  end

  it "does not allow a user to vote twice for the same resource" do
    user = create(:user)
    resource = create(:resource)
    create(:vote, user: user, votable: resource)

    duplicate = build(:vote, user: user, votable: resource)

    expect(duplicate).not_to be_valid
  end

  it "allows voting again after a previous vote was withdrawn" do
    user = create(:user)
    resource = create(:resource)
    first_vote = create(:vote, user: user, votable: resource)
    first_vote.destroy

    expect(build(:vote, user: user, votable: resource)).to be_valid
  end

  it "soft-deletes instead of removing the row" do
    vote = create(:vote)

    expect { vote.destroy }.to change(Vote, :count).by(-1)
    expect(Vote.unscoped.find(vote.id)).to be_present
  end
end
