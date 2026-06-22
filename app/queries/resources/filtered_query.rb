module Resources
  class FilteredQuery < FiltersActionQuery
    def call
      relation = scope
      relation = relation.where(category_id: filters[:category_id]) if filters[:category_id]
      relation = relation.where(kind: filters[:kind]) if filters[:kind]
      relation = relation.joins(:tags).where(tags: { name: filters[:tag] }) if filters[:tag]

      if filters[:rails_version]
        relation = relation.where("rails_compatibility @> ?", [ filters[:rails_version] ].to_json)
      end

      relation
    end
  end
end
