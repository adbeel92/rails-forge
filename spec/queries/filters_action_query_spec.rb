require "rails_helper"

RSpec.describe FiltersActionQuery do
  it "normalizes filters into a compacted, symbol-keyed hash" do
    dummy = Class.new(FiltersActionQuery) do
      def call
        filters
      end
    end

    result = dummy.call(:some_scope, "kind" => "gem", "tag" => nil)

    expect(result).to eq(kind: "gem")
  end
end
