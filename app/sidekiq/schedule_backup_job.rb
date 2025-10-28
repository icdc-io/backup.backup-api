class ScheduleBackupJob
  include Sidekiq::Job

  sidekiq_options queue: "schedule_backup_job"

  def perform(args = {})
    raise ArgumentError, "No schedule_id passed" unless args["schedule_id"]

    schedule = Schedule.find(args["schedule_id"])
    job = schedule.queue_job
    message_payload = job.message_payload
    queue_name = ENV.fetch("AMQP_PROVIDER_QUEUE", "provider")
    queue = BUNNY_CHANNEL.queue(queue_name, durable: true)
    queue.publish(message_payload)
  end
end
