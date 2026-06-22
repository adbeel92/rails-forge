class CreateComparisonCriteria < ActiveRecord::Migration[8.0]
  def change
    create_table :comparison_criteria, id: :uuid do |t|
      t.references :comparison, null: false, foreign_key: true, type: :uuid
      t.string :name, null: false
      t.integer :position, null: false, default: 0

      t.timestamps
    end
  end
end
