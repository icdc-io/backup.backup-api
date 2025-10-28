class AddTemplateJobIdToSchedules < ActiveRecord::Migration[8.0]
  def change
    add_column :schedules, :template_job_id, :bigint
  end
end
