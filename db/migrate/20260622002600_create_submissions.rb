class CreateSubmissions < ActiveRecord::Migration[8.0]
  def change
    create_table :submissions, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.references :category, null: false, foreign_key: true, type: :uuid
      t.references :reviewer, null: true, foreign_key: { to_table: :users }, type: :uuid
      t.string :name, null: false
      t.string :slug, null: false
      t.string :kind, null: false
      t.text :summary
      t.string :repo_url
      t.string :docs_url
      t.jsonb :rails_compatibility, null: false, default: []
      t.text :review_notes
      t.string :state, null: false, default: "pending"

      t.timestamps
    end

    add_index :submissions, :state
  end
end
