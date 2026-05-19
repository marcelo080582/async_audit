require 'rails_helper'

RSpec.describe "Users", type: :request do
  describe "POST /users" do
    describe "creating a user" do
      let(:params) do
        {
          user: {
            name: "Marcelo",
            email: "marcelo@email.com"
          }
        }
      end

      it "creates a user" do
        expect do
          post "/users", params: params
        end.to change(User, :count).by(1)
      end

      it "returns created status" do
        post "/users", params: params

        expect(response).to have_http_status(:created)
      end

      it "returns the user data" do
        post "/users", params: params

        body = JSON.parse(response.body)

        expect(body["email"]).to eq(
          "marcelo@email.com"
        )
      end

      it "publishes an audit event" do
        expect(AuditEvents::PublisherService)
          .to receive(:publish)

        post "/users", params: params
      end
    end
  end
end
