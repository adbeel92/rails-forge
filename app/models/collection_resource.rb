class CollectionResource < ApplicationRecord
  belongs_to :collection
  belongs_to :resource

  validates :resource_id, uniqueness: { scope: :collection_id }
end
