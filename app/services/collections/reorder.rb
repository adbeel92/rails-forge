module Collections
  class Reorder < ApplicationService
    def initialize(collection:, resource_ids:)
      @collection = collection
      @resource_ids = resource_ids
    end

    def call
      ApplicationRecord.transaction do
        resource_ids.each_with_index do |resource_id, index|
          collection.collection_resources.find_by!(resource_id: resource_id).update!(position: index)
        end
      end

      collection.reload
    end

    private

    attr_reader :collection, :resource_ids
  end
end
