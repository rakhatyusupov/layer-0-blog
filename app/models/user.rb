class User < ApplicationRecord
  # Associations
  has_many :content_items, foreign_key: :author_id, dependent: :destroy
  has_many :forum_topics, foreign_key: :author_id, dependent: :destroy
  has_many :forum_posts, foreign_key: :author_id, dependent: :destroy
  has_many :reactions, dependent: :destroy
  
  # Validations
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :username, presence: true, uniqueness: true, length: { minimum: 3, maximum: 30 }
  validates :role, inclusion: { in: %w[user moderator admin] }, allow_nil: true
  
  # Callbacks
  before_validation :set_default_role, on: :create
  
  # Scopes
  scope :admins, -> { where(role: 'admin') }
  scope :moderators, -> { where(role: 'moderator') }
  
  private
  
  def set_default_role
    self.role ||= 'user'
  end
end
