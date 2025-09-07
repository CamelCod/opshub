class CreateServiceItems < ActiveRecord::Migration[7.2]
  def change
    create_table :service_items do |t|
      t.string :kind, null: false
      t.string :name, null: false
      t.integer :base_price_cents, default: 0
      t.jsonb :metadata, default: {}
      t.references :account, null: false, foreign_key: true

      t.timestamps
    end
  end
end