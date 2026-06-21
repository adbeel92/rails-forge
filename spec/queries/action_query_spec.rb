require "rails_helper"

RSpec.describe ActionQuery do
  it "exposes the given scope to subclasses" do
    dummy = Class.new(ActionQuery) do
      def call
        scope
      end
    end

    expect(dummy.call(:some_scope)).to eq(:some_scope)
  end
end
