class CreateActivities < ActiveRecord::Migration[8.0]
  def change
    create_table :activities do |t|
      t.string :name
      t.text :description
      t.integer :day
      t.references :program, null: false, foreign_key: true

      t.timestamps
    end
  end
end
