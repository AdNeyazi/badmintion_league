class AddPlayedAtToMatches < ActiveRecord::Migration[8.1]
  def change
    add_column :matches, :played_at, :datetime
    reversible do |dir|
      dir.up do
        execute <<-SQL.squish
          UPDATE matches SET played_at = NOW() WHERE played_at IS NULL
        SQL
      end
    end
    change_column_null :matches, :played_at, false
    change_column_default :matches, :played_at, from: nil, to: -> { "CURRENT_TIMESTAMP" }
  end
end
