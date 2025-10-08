class ForumPost < ApplicationRecord
  # Associations
  belongs_to :topic, class_name: 'ForumTopic'
  belongs_to :author, class_name: 'User'
  has_many :reactions, as: :reactable, dependent: :destroy
  
  # Validations
  validates :body, presence: true, length: { minimum: 10 }
  
  # Scopes
  scope :recent, -> { order(created_at: :desc) }
end
