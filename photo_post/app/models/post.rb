
class Post < ApplicationRecord
  belongs_to :user

  mount_uploader :image, ImageUploader

  validates :title, presence: true, length: { maximum: 20 }
  validates :content, length: { maximum: 200 }, allow_blank: true
end
