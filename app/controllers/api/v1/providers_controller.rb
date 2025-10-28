module Api
  module V1
    class ProvidersController < ApplicationController
      def index
        @providers = Provider.all
        render json: @providers, status: :ok
      rescue => error; render_error_unhandled(code: "EBA005", error:)
      end
    end
  end
end
