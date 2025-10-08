class ForumCategory < ApplicationRecord
  # Associations
  has_many :forum_topics, foreign_key: :category_id, dependent: :destroy
  
  # Validations
  validates :name, presence: true, uniqueness: true
  validates :slug, presence: true, uniqueness: true
  
  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && name.present? }
  
  private
  
  def generate_slug
    self.slug = name.parameterize
  end
end
