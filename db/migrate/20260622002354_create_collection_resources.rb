class CreateCollectionResources < ActiveRecord::Migration[8.0]
  def change
    create_table :collection_resources, id: :uuid do |t|
      t.references :collection, null: false, foreign_key: true, type: :uuid
      t.references :resource, null: false, foreign_key: true, type: :uuid
      t.integer :position, null: false, default: 0

      t.timestamps
    end

    add_index :collection_resources, [ :collection_id, :resource_id ], unique: true
  end
end
