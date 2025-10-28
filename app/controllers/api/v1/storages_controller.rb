module Api
  module V1
    class StoragesController < ApplicationController
      before_action :set_storage, only: %i[show update destroy]
      def index
        @storages = Storage.rbac_filtered
        render json: @storages, status: :ok
      rescue => error; render_error_unhandled(code: "EBA009", error:)
      end

      def show
        render json: @storage, status: :ok
      rescue => error; render_error_unhandled(code: "EBA010", error:)
      end

      def create
        @storage = Storage.create(storage_params.merge(user_id:, namespace_id:))
        errors = @storage.errors.full_messages

        return render json: @storage, status: :ok if errors.empty?

        render_error(message: "Invalid attributes", status: 422,
                     code: "EBA005", errors:)
      rescue => error; render_error_unhandled(code: "EBA011", error:)
      end

      def update
        @storage.update(storage_params.merge(user_id:, namespace_id:))
        errors = @storage.errors.full_messages

        return render json: @storage, status: :ok if errors.empty?

        render_error(message: "Invalid attributes", status: 422,
                     code: "EBA005", errors:)
      rescue => error; render_error_unhandled(code: "EBA012", error:)
      end

      def destroy
        @storage.destroy!
        render nothing: true, status: :no_content
      rescue => error; render_error_unhandled(code: "EBA013", error:)
      end

      private

      def storage_params
        params.expect(storage: %i[name description storage_type local_path
                                  s3_endpoint s3_bucket s3_access_key s3_secret_key s3_region
                                  namespace_id user_id])
      end

      def set_storage
        @storage = Storage.rbac_filtered.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render_error(message: "Storage not found", status: 404, code: "EBA014")
      rescue => error; render_error_unhandled(code: "EBA015", error:)
      end
    end
  end
end
