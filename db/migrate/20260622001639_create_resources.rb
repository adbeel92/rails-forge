class CreateResources < ActiveRecord::Migration[8.0]
  def change
    create_table :resources, id: :uuid do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.string :kind, null: false
      t.text :summary
      t.string :repo_url
      t.string :docs_url
      t.string :status, null: false, default: "pending_review"
      t.jsonb :rails_compatibility, null: false, default: []
      t.references :category, null: false, foreign_key: true, type: :uuid
      t.datetime :deleted_at

      t.timestamps
    end
    add_index :resources, :deleted_at
    add_index :resources, :kind
    add_index :resources, :status
    add_index :resources, :slug, unique: true, where: "deleted_at IS NULL"
  end
end
