module Api
  module V1
    class SchedulesController < ApplicationController
      before_action :set_schedule, only: %i[show update destroy]
      def index
        @schedules = Schedule.rbac_filtered

        render json: @schedules, status: :ok
      rescue => error; render_error_unhandled(code: "EBA006", error:)
      end

      def show
        render json: @schedule, status: :ok
      rescue => error; render_error_unhandled(code: "EBA018", error:)
      end

      # rubocop:disable Metrics/AbcSize
      def create
        @schedule = Schedule.create(schedule_params.merge(namespace_id:, user_id:))

        if @schedule.errors.full_messages.any?
          return render_error(message: "Invalid attributes", status: 422,
                              code: "EBA007", errors: @schedule.errors.full_messages)
        end

        schedule_id = @schedule.id
        @job = Job::Template.create_with_instance(job_params.merge(namespace_id:, user_id:, schedule_id:))

        if @job.errors.full_messages.any?
          return render_error(message: "Invalid attributes", status: 422,
                              code: "EBA008", errors: @job.errors.full_messages)
        end

        @schedule.update(template_job: @job)
        render json: @schedule.as_json(include: :template_job), status: :created
      end

      def update
        render json: { message: "method has not implemented yet" }, status: :method_not_allowed
      end

      def destroy
        @schedule.destroy!
        render nothing: true, status: :no_content
      rescue => error; render_error_unhandled(code: "EBA019", error:)
      end

      # rubocop:enable Metrics/AbcSize

      private

      def schedule_params
        params.expect(schedule: %i[name description run_at repeat])
      end

      def job_params
        params.expect(job: [ :provider_id, :storage_id, :action, instance: %i[name ovirt_ref compute_ref] ])
      end

      def set_schedule
        @schedule = Schedule.rbac_filtered.find(params[:id])
      rescue ActiveRecord::RecordNotFound
        render_error(message: "Schedule not found", status: 404, code: "EBA016")
      rescue => error; render_error_unhandled(code: "EBA017", error:)
      end
    end
  end
end
