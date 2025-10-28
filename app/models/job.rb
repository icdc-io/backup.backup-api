class Job < ApplicationRecord
  include QuotaMixin

  belongs_to :user
  belongs_to :namespace
  belongs_to :storage
  belongs_to :provider
  belongs_to :schedule, dependent: :destroy

  belongs_to :instance, polymorphic: true

  validates :type, inclusion: { in: %w[Job::Template Job::Schedule] }
  validates :status, inclusion: { in: %w[queued ok error finished template] }
  validates :action, presence: true, inclusion: { in: %w[backup restore] }
end
