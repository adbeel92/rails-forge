class Resource < ApplicationRecord
  acts_as_paranoid
  include PgSearch::Model

  belongs_to :category
  has_many :resource_tags, dependent: :destroy
  has_many :tags, through: :resource_tags
  has_many :votes, as: :votable, dependent: :destroy
  has_many :bookmarks, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :comparison_scores, dependent: :destroy

  enum :kind, { gem: "gem", tool: "tool", architecture: "architecture", pattern: "pattern" }
  enum :status, { active: "active", archived: "archived", pending_review: "pending_review" }, default: "pending_review"

  normalizes :slug, with: ->(slug) { slug.strip.downcase }
  normalizes :repo_url, with: ->(url) { url.strip }
  normalizes :docs_url, with: ->(url) { url.strip }

  validates :name, presence: true
  validates :slug, presence: true, uniqueness: true

  pg_search_scope :search_full_text,
                   against: { name: "A", summary: "B" },
                   associated_against: { tags: :name },
                   using: { tsearch: { prefix: true } }
end
