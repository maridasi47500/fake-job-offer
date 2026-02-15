class CreateJobhasskills < ActiveRecord::Migration[7.1]
  def change
    create_table :jobhasskills do |t|
      t.integer :job_id
      t.integer :skill_id
      t.integer :jobofferpart_id

      t.timestamps
    end
  end
end
