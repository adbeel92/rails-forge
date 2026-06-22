module Search
  class ReindexResource < ApplicationService
    def call
      ActiveRecord::Base.connection.execute(
        "REFRESH MATERIALIZED VIEW resource_search_indices"
      )
    end
  end
end
