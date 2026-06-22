module Resources
  class TrendingQuery < ActionQuery
    def call
      scope
        .left_joins(:votes)
        .group(:id)
        .order(Arel.sql("COUNT(votes.id) DESC, resources.created_at DESC"))
    end
  end
end
