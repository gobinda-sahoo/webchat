class Chat < ApplicationRecord
  enum chat_type: { direct: 0, group: 1 }

  has_many :participants, dependent: :destroy
  has_many :users, through: :participants
  has_many :messages, dependent: :destroy

  validates :chat_type, presence: true

  def self.direct_between(user1, user2)
    joins(:participants)
    .where(participants: { user_id: [ user1.id, user2.id ] })
    .group("chats.id")
    .having("COUNT(chats.id) = 2")
    .first
  end

  def add_participant(user)
    participants.find_or_create_by!(user: user)
  end
end
