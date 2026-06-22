class CreateCollections < ActiveRecord::Migration[8.0]
  def change
    create_table :collections, id: :uuid do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :description
      t.datetime :deleted_at

      t.timestamps
    end
    add_index :collections, :deleted_at
    add_index :collections, :slug, unique: true, where: "deleted_at IS NULL"
  end
end
