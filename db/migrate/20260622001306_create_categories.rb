class CreateCategories < ActiveRecord::Migration[8.0]
  def change
    create_table :categories, id: :uuid do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.uuid :parent_id
      t.datetime :deleted_at

      t.timestamps
    end

    add_index :categories, :parent_id
    add_index :categories, :deleted_at
    add_index :categories, :slug, unique: true, where: "deleted_at IS NULL"
    add_foreign_key :categories, :categories, column: :parent_id
  end
end
