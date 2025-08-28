class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :post

  has_many :children, class_name: "Comment", foreign_key: "parent_id", inverse_of: :parent
  belongs_to :parent, class_name: "Comment", inverse_of: :children

  validates :body, presence: true
end
