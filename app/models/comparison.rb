class Comparison < ApplicationRecord
  has_many :comparison_criteria, -> { order(:position) }, dependent: :destroy
  has_many :comparison_scores, through: :comparison_criteria
  has_many :resources, -> { distinct.reorder(nil) }, through: :comparison_scores

  normalizes :slug, with: ->(slug) { slug.strip.downcase }

  validates :title, presence: true
  validates :slug, presence: true, uniqueness: true
end
