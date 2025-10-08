class Reaction < ApplicationRecord
  # Associations
  belongs_to :user
  belongs_to :reactable, polymorphic: true
  
  # Validations
  validates :kind, presence: true, inclusion: { in: %w[like dislike love bookmark] }
  validates :user_id, uniqueness: { scope: [:reactable_type, :reactable_id, :kind] }
  
  # Scopes
  scope :likes, -> { where(kind: 'like') }
  scope :dislikes, -> { where(kind: 'dislike') }
  scope :loves, -> { where(kind: 'love') }
  scope :bookmarks, -> { where(kind: 'bookmark') }
end
