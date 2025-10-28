class CreateStorages < ActiveRecord::Migration[8.0]
  def change
    create_table :storages do |t|
      t.string :name
      t.string :description
      t.string :storage_type
      t.string :local_path
      t.string :s3_endpoint
      t.string :s3_bucket
      t.string :s3_access_key
      t.string :s3_secret_key
      t.string :s3_region
      t.references :namespace, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
