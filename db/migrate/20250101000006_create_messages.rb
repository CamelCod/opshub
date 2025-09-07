class CreateMessages < ActiveRecord::Migration[7.2]
  def change
    create_table :messages do |t|
      t.references :conversation, null: false, foreign_key: true
      t.string :direction, null: false # 'in' or 'out'
      t.string :channel_message_id
      t.text :body
      t.jsonb :metadata, default: {}
      t.boolean :ai_flag, default: false

      t.timestamps
    end
  end
end