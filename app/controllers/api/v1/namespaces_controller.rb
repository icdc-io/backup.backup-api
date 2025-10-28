module Api
  module V1
    class NamespacesController < ApplicationController
      def create
        @namespace = Namespace.create(namespace_params)

        errors = @namespace.errors.full_messages

        if errors.any?
          return render_error(message: "Invalid attributes", status: 422,
                              code: "EBA004", errors:)
        end

        render json: @namespace, status: :created
      end

      private

      # rubocop:disable Rails/StrongParametersExpect, Layout/HashAlignment
      def namespace_params
        params.require(:namespace).permit(:name, quotas_attributes: %i[metric value],
                                          limits_attributes: %i[metric value])
      end
      # rubocop:enable Rails/StrongParametersExpect, Layout/HashAlignment
    end
  end
end
