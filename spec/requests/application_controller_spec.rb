require "rails_helper"

RSpec.describe "Centralized error handling", type: :request do
  before do
    test_controller = Class.new(ApplicationController) do
      def not_authorized
        raise Pundit::NotAuthorizedError
      end

      def not_found
        raise ActiveRecord::RecordNotFound
      end
    end

    Rails.application.routes.draw do
      root to: "home#index"
      get "/__test/not_authorized", to: test_controller.action(:not_authorized)
      get "/__test/not_found", to: test_controller.action(:not_found)
    end
  end

  after { Rails.application.reload_routes! }

  it "redirects back to the root when a Pundit authorization check fails" do
    get "/__test/not_authorized"

    expect(response).to redirect_to(root_path)
  end

  it "renders the 404 page when a record is missing" do
    get "/__test/not_found"

    expect(response).to have_http_status(:not_found)
  end
end
