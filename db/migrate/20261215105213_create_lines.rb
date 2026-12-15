class CreateLines < ActiveRecord::Migration[8.1]
  def change
    create_table :lines do |t|
      t.decimal :price, precision: 8, scale: 2
      t.string :note
      t.references :dish, null: false, foreign_key: true
      t.references :restaurant, null: false, foreign_key: true

      t.timestamps
    end
  end
end
