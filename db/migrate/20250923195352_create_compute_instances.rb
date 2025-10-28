class CreateComputeInstances < ActiveRecord::Migration[8.0]
  def change
    create_table :compute_instances do |t|
      t.string :name
      t.string :compute_ref
      t.string :ovirt_ref

      t.timestamps
    end
  end
end
