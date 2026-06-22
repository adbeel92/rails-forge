class ComparisonCriterion < ApplicationRecord
  belongs_to :comparison
  has_many :comparison_scores, dependent: :destroy

  validates :name, presence: true
end
