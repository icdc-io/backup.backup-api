class Quota < QuotaBase
  belongs_to :namespace, optional: true
end
