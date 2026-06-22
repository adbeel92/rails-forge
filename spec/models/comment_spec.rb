require 'rails_helper'

RSpec.describe Comment, type: :model do
  it "has a valid factory" do
    expect(build(:comment)).to be_valid
  end

  it "requires a body" do
    expect(build(:comment, body: nil)).not_to be_valid
  end

  it "soft-deletes instead of removing the row" do
    comment = create(:comment)

    expect { comment.destroy }.to change(Comment, :count).by(-1)
    expect(Comment.unscoped.find(comment.id)).to be_present
  end
end
