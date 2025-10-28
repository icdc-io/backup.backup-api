class CreateSchedules < ActiveRecord::Migration[8.0]
  def change
    create_table :schedules do |t|
      t.string :name
      t.string :description
      t.timestamp :run_at
      t.integer :repeat
      t.boolean :enabled, default: true, null: false

      t.timestamps

      t.references :namespace, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
    end
  end
end
