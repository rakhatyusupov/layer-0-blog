class ForumTopic < ApplicationRecord
  belongs_to :category
  belongs_to :author
end
