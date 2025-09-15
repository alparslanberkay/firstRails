class CreateSanctions < ActiveRecord::Migration[8.0]
  def change
    create_table :sanctions do |t|
      t.string :name
      t.string :entity_type
      t.string :country
      t.date :birthdate
      t.string :registration_number
      t.date :incorporation_date

      t.timestamps
    end
  end
end
