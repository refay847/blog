class Post < ApplicationRecord
    belongs_to :user
    def owned_by?(user)
        self.user == user
    end
    has_many :likes, dependent: :destroy
    has_many :comments, dependent: :destroy
end
