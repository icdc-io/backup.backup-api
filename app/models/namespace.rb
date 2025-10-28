class Namespace < ApplicationRecord
  has_many :storages, dependent: :destroy
  has_many :quotas, dependent: :destroy
  has_many :limits, dependent: :destroy

  validates :name, presence: true, uniqueness: true
  accepts_nested_attributes_for :quotas, allow_destroy: true
  accepts_nested_attributes_for :limits, allow_destroy: true

  validates_associated :quotas, :limits
end
