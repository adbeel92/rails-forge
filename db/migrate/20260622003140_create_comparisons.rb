class CreateComparisons < ActiveRecord::Migration[8.0]
  def change
    create_table :comparisons, id: :uuid do |t|
      t.string :title, null: false
      t.string :slug, null: false

      t.timestamps
    end

    add_index :comparisons, :slug, unique: true
  end
end
