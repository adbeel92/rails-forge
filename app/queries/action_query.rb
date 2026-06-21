class ActionQuery
  def self.call(...)
    new(...).call
  end

  def initialize(scope)
    @scope = scope
  end

  private

  attr_reader :scope
end
