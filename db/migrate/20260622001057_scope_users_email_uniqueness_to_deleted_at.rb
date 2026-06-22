class ScopeUsersEmailUniquenessToDeletedAt < ActiveRecord::Migration[8.0]
  def change
    remove_index :users, :email, unique: true
    add_index :users, :email, unique: true, where: "deleted_at IS NULL"
  end
end
