class ContentItem < ApplicationRecord
  belongs_to :section
  belongs_to :author
end
