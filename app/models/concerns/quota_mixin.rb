module QuotaMixin
  extend ActiveSupport::Concern

  included do
    before_create :validate_quotas
    scope :namespaced, ->(namespace_id) { where(namespace_id:) }
  end

  # rubocop:disable Metrics
  def validate_quotas
    errors = metrics.filter_map do |metric|
      quota = Quota.order(:namespace_id).find_by(namespace_id: [ namespace_id, nil ], metric:)&.value || -1
      next if quota == -1

      field = metric.split(".")[1]&.to_sym
      method = field.nil? ? :count : :sum
      used_quota = klass.namespaced(namespace_id).public_send(method, field)

      requested = field.nil? ? 1 : public_send(field)
      next unless used_quota + requested.to_f > quota

      "Quota '#{metric}' exceeded used: #{used_quota}, requested: #{requested.to_f}, quota #{quota}"
    end

    raise errors.join(". ") if errors.any?
  end
  # rubocop:enable Metrics

  private

  def klass = self.class

  def metrics = klass.const_defined?(:QUOTA_METRICS) ? klass::QUOTA_METRICS : [ klass.table_name ]
end
