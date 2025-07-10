class CreateParticipationSpaces < ActiveRecord::Migration[8.0]
  def change
    create_table :participation_spaces do |t|
      t.string :name
      t.integer :min_age
      t.integer :max_age
      t.references :organization, null: false, foreign_key: true

      t.timestamps
    end
  end
end
