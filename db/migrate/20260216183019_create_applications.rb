class CreateApplications < ActiveRecord::Migration[7.1]
  def change
    create_table :applications do |t|
      t.integer :joboffer_id
      t.string :content

      t.timestamps
    end
  end
end
