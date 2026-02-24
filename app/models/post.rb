class Post < ApplicationRecord
    belongs_to :user
    def owned_by?(user)
        self.user == user
    end
end
