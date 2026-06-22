class Submission < ApplicationRecord
  include AASM

  belongs_to :user
  belongs_to :category
  belongs_to :reviewer, class_name: "User", optional: true

  normalizes :slug, with: ->(slug) { slug.strip.downcase }

  validates :name, :slug, :kind, presence: true

  aasm column: :state do
    state :pending, initial: true
    state :in_review
    state :approved
    state :rejected

    event :start_review do
      transitions from: :pending, to: :in_review
    end

    event :approve do
      transitions from: :in_review, to: :approved
    end

    event :reject do
      transitions from: :in_review, to: :rejected
    end
  end
end
