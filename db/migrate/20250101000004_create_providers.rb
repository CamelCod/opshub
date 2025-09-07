class CreateProviders < ActiveRecord::Migration[7.2]
  def change
    create_table :providers do |t|
      t.string :provider_type, null: false
      t.jsonb :credentials, default: {}
      t.references :account, null: false, foreign_key: true

      t.timestamps
    end
  end
end