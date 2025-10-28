class ComputeInstance < ApplicationRecord
  validates :compute_ref, :ovirt_ref, :name, presence: true, uniqueness: true

  has_many :jobs, as: :instance, dependent: :destroy
end
