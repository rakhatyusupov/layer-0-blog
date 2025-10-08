class ForumTopic < ApplicationRecord
  # Associations
  belongs_to :category, class_name: 'ForumCategory'
  belongs_to :author, class_name: 'User'
  has_many :forum_posts, foreign_key: :topic_id, dependent: :destroy
  has_many :reactions, as: :reactable, dependent: :destroy
  
  # Validations
  validates :title, presence: true, length: { minimum: 3, maximum: 200 }
  validates :slug, presence: true, uniqueness: { scope: :category_id }
  
  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && title.present? }
  
  # Scopes
  scope :recent, -> { order(created_at: :desc) }
  scope :popular, -> { joins(:reactions).group(:id).order('COUNT(reactions.id) DESC') }
  
  private
  
  def generate_slug
    self.slug = title.parameterize
  end
end
