class CreateConversations < ActiveRecord::Migration[7.2]
  def change
    create_table :conversations do |t|
      t.string :contact_name
      t.string :channel, null: false
      t.string :status, default: 'open'
      t.references :account, null: false, foreign_key: true

      t.timestamps
    end
  end
end