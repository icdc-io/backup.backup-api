Sidekiq.transactional_push!

Sidekiq.configure_server do |config|
  config.redis = {
    url:      ENV.fetch("REDIS_URL", "redis://redis:6379/0"),
    password: ENV.fetch("REDIS_PASSWORD", nil)
  }

  config.capsule("schedule_backup_job") do |cap|
    cap.concurrency = 1
    cap.queues = %w[schedule_backup_job]
  end

  config.capsule("schedule_restore_job") do |cap|
    cap.queues = %w[schedule_restore_job]
  end
end

Sidekiq.configure_client do |config|
  config.redis = {
    url:      ENV.fetch("REDIS_URL", "redis://redis:6379/0"),
    password: ENV.fetch("REDIS_PASSWORD", nil)
  }
end

Sidekiq.default_job_options = {
  retry:     false,
  backtrace: true
}
