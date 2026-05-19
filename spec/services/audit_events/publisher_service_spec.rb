require "rails_helper"

RSpec.describe AuditEvents::PublisherService do
  describe ".publish" do
    it "logs the audit event" do
      event = {
        event_type: "user_created",
        user_id: 1
      }

      expect(Rails.logger).to receive(:info)

      described_class.publish(event:)
    end
  end
end
