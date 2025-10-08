class ContentItem < ApplicationRecord
  # Associations
  belongs_to :section
  belongs_to :author, class_name: 'User'
  has_many :reactions, as: :reactable, dependent: :destroy
  has_many :taggings, as: :taggable, dependent: :destroy
  has_many :tags, through: :taggings
  has_many_attached :attachments
  
  # Validations
  validates :title, presence: true, length: { minimum: 3, maximum: 200 }
  validates :slug, presence: true, uniqueness: { scope: :section_id }
  validates :status, inclusion: { in: %w[draft published archived] }
  
  # Callbacks
  before_validation :generate_slug, if: -> { slug.blank? && title.present? }
  before_validation :set_default_status, on: :create
  
  # Scopes
  scope :published, -> { where(status: 'published') }
  scope :draft, -> { where(status: 'draft') }
  scope :archived, -> { where(status: 'archived') }
  scope :recent, -> { order(created_at: :desc) }
  scope :by_section, ->(section_key) { joins(:section).where(sections: { key: section_key }) }
  
  # Instance methods
  def published?
    status == 'published'
  end
  
  def draft?
    status == 'draft'
  end
  
  def publish!
    update(status: 'published', published_at: Time.current)
  end
  
  def archive!
    update(status: 'archived')
  end
  
  private
  
  def generate_slug
    self.slug = title.parameterize
  end
  
  def set_default_status
    self.status ||= 'draft'
  end
end
