module Api
  module V1
    class QuotasController < ApplicationController
      def index
        @quotas = QuotaBase.rbac_filtered
        render json: format_quotas_and_limits(@quotas), status: :ok
      end

      private

      def format_quotas_and_limits(quotas)
        return [] if quotas.empty?

        quotas.group_by(&:kind).transform_keys do |key|
          case key.downcase
          when "quota"
            "quotas"
          when "limit"
            "limits"
          else
            key.pluralize
          end
        end
      end
    end
  end
end
