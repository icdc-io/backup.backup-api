class CreateQuotas < ActiveRecord::Migration[8.0]
  def change
    create_table :quotas do |t|
      t.references :namespace, null: true, foreign_key: true
      t.string :kind
      t.string :metric
      t.float :value

      t.timestamps
    end
  end
end
