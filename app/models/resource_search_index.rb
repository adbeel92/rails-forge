class ResourceSearchIndex < ApplicationRecord
  self.primary_key = "resource_id"

  belongs_to :resource

  def readonly?
    true
  end
end
