module Users
  class CreateService
    def self.call(params:)
      user = User.create!(params)

      AuditEvents::PublisherService.publish(
        event: {
          event_type: "user_created",
          user_id: user.id,
          email: user.email
        }
      )

      user
    end
  end
end
