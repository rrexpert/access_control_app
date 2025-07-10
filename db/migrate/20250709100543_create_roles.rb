class CreateRoles < ActiveRecord::Migration[8.0]
  def change
    create_table :roles do |t|
      t.string :name, null: false
      t.boolean :default, default: false

      t.timestamps
    end
  end
end
