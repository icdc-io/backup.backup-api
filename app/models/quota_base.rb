class QuotaBase < ApplicationRecord
  self.table_name = "quotas"
  self.inheritance_column = :kind

  scope :default, -> { where(namespace_id: nil) }
end
