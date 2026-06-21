class FiltersActionQuery < ActionQuery
  def initialize(scope, filters = {})
    super(scope)
    @filters = filters.to_h.symbolize_keys.compact_blank
  end

  private

  attr_reader :filters
end
