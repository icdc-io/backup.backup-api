class User < ApplicationRecord
  has_many :storages, dependent: :destroy
  validates :username, presence: true, uniqueness: true
end
