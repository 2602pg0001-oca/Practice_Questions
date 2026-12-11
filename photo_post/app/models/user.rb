class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  mount_uploader :icon, IconUploader

  has_many :posts, dependent: :destroy

  validates :name, presence: true,
                   length: { maximum: 20 },
                   uniqueness: { case_sensitive: false }
end