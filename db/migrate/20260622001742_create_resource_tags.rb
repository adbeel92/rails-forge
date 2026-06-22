class CreateResourceTags < ActiveRecord::Migration[8.0]
  def change
    create_table :resource_tags, id: :uuid do |t|
      t.references :resource, null: false, foreign_key: true, type: :uuid
      t.references :tag, null: false, foreign_key: true, type: :uuid

      t.timestamps
    end

    add_index :resource_tags, [ :resource_id, :tag_id ], unique: true
  end
end
