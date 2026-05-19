require "rails_helper"

RSpec.describe AuditEvents::PublisherService do
  describe ".publish" do
    let(:sqs_client) do
      instance_double(Aws::SQS::Client)
    end

    let(:event) do
      {
        event_type: "user_created",
        user_id: 1
      }
    end

    before do
      described_class.instance_variable_set(
        :@sqs_client,
        nil
      )

      allow(Aws::SQS::Client)
        .to receive(:new)
        .and_return(sqs_client)

      allow(sqs_client)
        .to receive(:send_message)
    end

    it "sends message to SQS" do
      described_class.publish(event:)

      expect(sqs_client).to have_received(
        :send_message
      ).with(
        queue_url: ENV.fetch("AWS_SQS_QUEUE_URL"),
        message_body: event.to_json
      )
    end
  end
end
