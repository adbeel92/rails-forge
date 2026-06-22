module Search
  class ReindexResourceJob < ApplicationJob
    queue_as :default

    def perform
      Search::ReindexResource.call
    end
  end
end
