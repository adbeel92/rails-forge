require "rails_helper"

RSpec.describe ApplicationService do
  it "instantiates the subclass with the given arguments and invokes #call" do
    dummy = Class.new(ApplicationService) do
      def initialize(value)
        @value = value
      end

      def call
        @value * 2
      end
    end

    expect(dummy.call(21)).to eq(42)
  end
end
