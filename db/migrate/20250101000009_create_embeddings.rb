class CreateEmbeddings < ActiveRecord::Migration[7.2]
  def change
    create_table :embeddings do |t|
      t.string :document_type, null: false
      t.bigint :document_id, null: false
      t.text :content
      t.vector :embedding, limit: 1536
      t.references :account, null: false, foreign_key: true

      t.timestamps
    end

    add_index :embeddings, [:document_type, :document_id]
  end
end