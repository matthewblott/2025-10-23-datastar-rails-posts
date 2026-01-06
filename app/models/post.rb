class Post < ApplicationRecord
  scope :recent_first, -> { order(created_at: :desc) }

  validates :title, presence: true, length: {minimum: 2, maximum: 50}
  validates :body, presence: true, length: {minimum: 2, maximum: 500}
end
