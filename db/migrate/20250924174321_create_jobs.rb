class CreateJobs < ActiveRecord::Migration[8.0]
  def change
    create_table :jobs do |t|
      t.string :name
      t.string :phase
      t.string :status
      t.string :type
      t.string :action
      t.integer :instance_id
      t.string :instance_type
      t.references :user, null: false, foreign_key: true
      t.references :namespace, null: false, foreign_key: true
      t.references :storage, null: false, foreign_key: true
      t.references :provider, null: false, foreign_key: true
      t.references :schedule, foreign_key: true

      t.timestamps
    end
  end
end
