class Embedding < ApplicationRecord
  belongs_to :account
  
  validates :document_type, presence: true
  validates :document_id, presence: true
  validates :content, presence: true
  
  scope :for_document, ->(type, id) { where(document_type: type, document_id: id) }
  
  def self.similarity_search(query_vector, limit: 10)
    # Use pgvector's cosine distance for semantic search
    select("*, embedding <=> '#{query_vector}' AS distance")
      .order('distance')
      .limit(limit)
  end
end