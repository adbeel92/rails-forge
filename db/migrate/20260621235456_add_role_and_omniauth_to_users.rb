class AddRoleAndOmniauthToUsers < ActiveRecord::Migration[8.0]
  def change
    add_column :users, :role, :string, null: false, default: "member"
    add_column :users, :provider, :string
    add_column :users, :uid, :string
    add_column :users, :deleted_at, :datetime
    add_index :users, :deleted_at
    add_index :users, [ :provider, :uid ]
  end
end
