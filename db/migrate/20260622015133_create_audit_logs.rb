class CreateAuditLogs < ActiveRecord::Migration[8.0]
  def change
    create_table :audit_logs, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.string :action, null: false
      t.references :auditable, polymorphic: true, null: false, type: :uuid
      t.jsonb :metadata, null: false, default: {}

      t.timestamps
    end
  end
end
