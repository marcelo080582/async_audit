require "rails_helper"

RSpec.describe Users::CreateService do
  describe ".call" do
    let(:params) do
      {
        name: "Marcelo",
        email: "marcelo@email.com"
      }
    end

    it "creates a user" do
      expect do
        described_class.call(params:)
      end.to change(User, :count).by(1)
    end

    it "publishes an audit event" do
      expect(AuditEvents::PublisherService)
        .to receive(:publish)

      described_class.call(params:)
    end
  end
end
