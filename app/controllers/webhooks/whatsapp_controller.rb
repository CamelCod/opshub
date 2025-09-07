class Webhooks::WhatsappController < ActionController::API
  skip_forgery_protection

  def create
    payload = params.to_unsafe_h
    
    # TODO: map phone number to Account; for now, single-tenant dev mode
    account = Account.first
    
    if account.nil?
      head :unprocessable_entity
      return
    end
    
    # Extract contact info from WhatsApp webhook payload
    contact_name = payload.dig("entry", 0, "changes", 0, "value", "contacts", 0, "profile", "name") || "unknown"
    phone_number = payload.dig("entry", 0, "changes", 0, "value", "contacts", 0, "wa_id")
    
    # Create or find conversation
    conversation = Conversation.find_or_create_by!(
      account: account,
      channel: "whatsapp",
      contact_name: "#{contact_name} (#{phone_number})"
    ) do |conv|
      conv.status = "open"
    end
    
    # Extract message text
    message_text = payload.dig("entry", 0, "changes", 0, "value", "messages", 0, "text", "body") || payload.to_json
    
    # Create message record
    Message.create!(
      conversation: conversation,
      direction: "in",
      channel_message_id: payload.dig("entry", 0, "changes", 0, "value", "messages", 0, "id"),
      body: message_text,
      metadata: payload,
      ai_flag: false
    )
    
    head :ok
  rescue => e
    Rails.logger.error "WhatsApp webhook error: #{e.message}"
    head :internal_server_error
  end
end