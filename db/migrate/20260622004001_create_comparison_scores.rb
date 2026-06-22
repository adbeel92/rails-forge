class CreateComparisonScores < ActiveRecord::Migration[8.0]
  def change
    create_table :comparison_scores, id: :uuid do |t|
      t.references :comparison_criterion, null: false, foreign_key: true, type: :uuid
      t.references :resource, null: false, foreign_key: true, type: :uuid
      t.string :value, null: false
      t.text :notes

      t.timestamps
    end

    add_index :comparison_scores, [ :comparison_criterion_id, :resource_id ], unique: true, name: "index_comparison_scores_on_criterion_and_resource"
  end
end
