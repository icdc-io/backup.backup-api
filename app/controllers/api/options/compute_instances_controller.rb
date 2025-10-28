module Api
  module Options
    class ComputeInstancesController < ApplicationController
      before_action :set_token, :set_group
      def index
        @instances = fetch_instances_list

        render json: @instances, status: :ok
      end

      private

      def set_token = @token = request.authorization.split.last
      def set_group = @group = request.headers["x-auth-group"]

      def fetch_instances_list
        req = RestClient::Request.execute(
          method:     :get,
          url:        request_url,
          headers:    {
            Authorization: "Bearer #{@token}",
            "x-miq-group": @group
          },
          verify_ssl: Rails.env.production?
        )

        if req.code == 200
          return JSON.parse(req.body)["resources"].map do |instance|
            {
              name:        instance["name"],
              ovirt_ref:   instance["uid_ems"],
              compute_ref: instance["id"]
            }
          end
        end

        []
      rescue => error
        Rails.logger.info { "[WBA001] Error while getting instances: #{error}" }
        []
      end

      def request_url
        "#{ENV.fetch('COMPUTE_SERVER', 'web-service.cloud-compute.svc.cluster.local')}/api/vms?#{filters}"
      end

      def filters = "expand=resources&filter[]=archived=false&filter[]=orphaned=false&attributes=uid_ems,name"
    end
  end
end
