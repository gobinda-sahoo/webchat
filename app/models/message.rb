class Message < ApplicationRecord
  belongs_to :chat
  belongs_to :user

  validates :content, presence: true

  # after_create_commit :broadcast_message

  # private

  # def broadcast_message
  #   # Render the message partial to HTML (server-side) so clients can insert directly
  #   message_html = ApplicationController.render(
  #     partial: "messages/message",
  #     locals: { message: self }
  #   )

  #   ChatChannel.broadcast_to(chat, {
  #     message_html: message_html,
  #     chat_id: chat.id,
  #     message_id: id
  #   })
  # end
end
