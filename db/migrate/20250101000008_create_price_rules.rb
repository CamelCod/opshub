class CreatePriceRules < ActiveRecord::Migration[7.2]
  def change
    create_table :price_rules do |t|
      t.references :service_item, null: false, foreign_key: true
      t.jsonb :conditions, default: {}
      t.string :formula
      t.string :currency, default: 'USD'

      t.timestamps
    end
  end
end