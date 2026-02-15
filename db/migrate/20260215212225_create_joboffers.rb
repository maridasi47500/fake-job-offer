class CreateJoboffers < ActiveRecord::Migration[7.1]
  def change
    create_table :joboffers do |t|
      t.string :title
      t.string :description
      t.string :lat
      t.string :lon
      t.string :datefin
      t.integer :job_id
      t.boolean :fakeoffer

      t.timestamps
    end
  end
end
