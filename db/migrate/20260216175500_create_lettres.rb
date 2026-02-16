class CreateLettres < ActiveRecord::Migration[7.1]
  def change
    create_table :lettres do |t|
      t.string :content

      t.timestamps
    end
  end
end
