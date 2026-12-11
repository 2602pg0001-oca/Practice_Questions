class Post < ApplicationRecord
    has_many :favorites, dependent: :destroy
end
