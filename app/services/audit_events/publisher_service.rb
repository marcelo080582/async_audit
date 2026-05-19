module AuditEvents
  class PublisherService
    def self.publish(event:)
      sqs_client.send_message(
        queue_url: ENV.fetch("AWS_SQS_QUEUE_URL"),
        message_body: event.to_json
      )
    end

    def self.sqs_client
      Aws::SQS::Client.new
    end
  end
end
