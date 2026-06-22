class Tag < ApplicationRecord
  acts_as_paranoid

  has_many :resource_tags, dependent: :destroy
  has_many :resources, through: :resource_tags

  normalizes :name, with: ->(name) { name.strip.downcase }

  validates :name, presence: true, uniqueness: true
end
