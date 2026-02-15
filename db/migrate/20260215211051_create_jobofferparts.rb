class CreateJobofferparts < ActiveRecord::Migration[7.1]
  def change
    create_table :jobofferparts do |t|
      t.string :name

      t.timestamps
    end
  end
end
