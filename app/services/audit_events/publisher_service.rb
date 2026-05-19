module AuditEvents
  class PublisherService
    def self.publish(event:)
      Rails.logger.info(
        "[AUDIT EVENT] #{event.to_json}"
      )
    end
  end
end
