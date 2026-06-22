class ResourceTag < ApplicationRecord
  belongs_to :resource
  belongs_to :tag

  validates :tag_id, uniqueness: { scope: :resource_id }
end
