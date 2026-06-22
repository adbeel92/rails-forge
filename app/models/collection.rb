class Collection < ApplicationRecord
  acts_as_paranoid

  has_many :collection_resources, -> { order(:position) }, dependent: :destroy
  has_many :resources, through: :collection_resources

  normalizes :slug, with: ->(slug) { slug.strip.downcase }

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true
end
