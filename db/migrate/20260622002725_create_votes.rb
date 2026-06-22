class CreateVotes < ActiveRecord::Migration[8.0]
  def change
    create_table :votes, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.references :votable, polymorphic: true, null: false, type: :uuid
      t.datetime :deleted_at

      t.timestamps
    end
    add_index :votes, :deleted_at
    add_index :votes, [ :user_id, :votable_type, :votable_id ],
              unique: true, where: "deleted_at IS NULL", name: "index_votes_on_user_and_votable_unique"
  end
end
