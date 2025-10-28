class Schedule < ApplicationRecord
  include QuotaMixin

  belongs_to :namespace
  belongs_to :user
  belongs_to :template_job, class_name: "Job::Template", optional: true
  has_many :jobs, dependent: :destroy

  validates :name, presence: true
  validates :run_at, presence: true
  validates :repeat, numericality: { only_integer: true }

  before_destroy :remove_background_job
  after_save :set_background_job, if: :saved_change_to_template_job_id?

  def set_background_job
    return unless saved_change_to_template_job_id?

    Sidekiq::Cron::Job.find("schedule-#{id}")&.destroy
    Sidekiq::Cron::Job.load_from_hash job_config
  end

  def remove_background_job
    Sidekiq::Cron::Job.find("schedule-#{id}")&.destroy
  end

  def queue_job
    jobs.create(
      type:         "Job::Schedule",
      phase:        "initializing",
      status:       "queued",
      action:       template_job.action,
      instance:     template_job.instance,
      storage:      template_job.storage,
      provider:     template_job.provider,
      user_id:      template_job.user_id,
      namespace_id: template_job.namespace_id
    )
  end

  private

  def job_config
    {
      "schedule-#{id}": {
        cron:       "Every #{repeat} minutes",
        klass:      "Schedule#{template_job.action.capitalize}Job",
        start_time: run_at,
        args:       {
          schedule_id: id
        }
      }
    }
  end
end
