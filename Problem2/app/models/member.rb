class Member < ApplicationRecord

  validates :name,
    presence: true,
    length: { minimum: 1, maximum: 20 },
    uniqueness: true

  validates :height,
    presence: { message: "を入力してください。" },
    numericality: {
      greater_than_or_equal_to: 1,
      message: "は1以上を入力してください。"
    }

  validates :weight,
    presence: { message: "を入力してください。" },
    numericality: {
      greater_than_or_equal_to: 1,
      message: "は1以上を入力してください。"
    }

end