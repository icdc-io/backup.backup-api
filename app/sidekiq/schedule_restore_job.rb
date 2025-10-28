class ScheduleRestoreJob
  include Sidekiq::Job

  sidekiq_options(
    queue: "schedule_restore_job"
  )

  def perform(args = {})
    raise ArgumentError, "No schedule_id passed" unless args[:schedule_id]
  end
end
