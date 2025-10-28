class Storage < ApplicationRecord
  include QuotaMixin

  belongs_to :namespace
  belongs_to :user

  validates :name, presence: true
  validates :storage_type, presence: true, inclusion: { in: %w[s3 local] }

  validates :local_path, presence: true, if: -> { storage_type == "local" }

  validates :s3_endpoint,
            :s3_bucket,
            :s3_bucket,
            :s3_access_key,
            :s3_secret_key,
            :s3_region,
            presence: true, if: -> { storage_type == "s3" }

  before_save :clear_unused_fields

  private

  def clear_unused_fields
    case storage_type
    when "s3"
      self.local_path = nil
    when "local"
      self.s3_endpoint = nil
      self.s3_bucket = nil
      self.s3_access_key = nil
      self.s3_secret_key = nil
      self.s3_region = nil
    end
  end
end
