class CreateResourceSearchIndices < ActiveRecord::Migration[8.0]
  def up
    execute <<~SQL
      CREATE MATERIALIZED VIEW resource_search_indices AS
      SELECT
        resources.id AS resource_id,
        to_tsvector(
          'english',
          coalesce(resources.name, '') || ' ' ||
          coalesce(resources.summary, '') || ' ' ||
          coalesce(string_agg(DISTINCT tags.name, ' '), '')
        ) AS document,
        count(DISTINCT votes.id) AS votes_count,
        resources.created_at AS recency
      FROM resources
      LEFT JOIN resource_tags ON resource_tags.resource_id = resources.id
      LEFT JOIN tags ON tags.id = resource_tags.tag_id AND tags.deleted_at IS NULL
      LEFT JOIN votes ON votes.votable_id = resources.id
        AND votes.votable_type = 'Resource'
        AND votes.deleted_at IS NULL
      WHERE resources.deleted_at IS NULL
      GROUP BY resources.id;

      CREATE UNIQUE INDEX index_resource_search_indices_on_resource_id ON resource_search_indices (resource_id);
      CREATE INDEX index_resource_search_indices_on_document ON resource_search_indices USING gin (document);
    SQL
  end

  def down
    execute "DROP MATERIALIZED VIEW IF EXISTS resource_search_indices;"
  end
end
