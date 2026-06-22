class ComparisonScore < ApplicationRecord
  belongs_to :comparison_criterion
  belongs_to :resource

  validates :value, presence: true
  validates :resource_id, uniqueness: { scope: :comparison_criterion_id }
end
