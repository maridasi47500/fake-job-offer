class CreateJobofferhasskills < ActiveRecord::Migration[7.1]
  def change
    create_table :jobofferhasskills do |t|
      t.integer :joboffer_id
      t.integer :skill_id
      t.integer :jobskill_id

      t.timestamps
    end
  end
end
