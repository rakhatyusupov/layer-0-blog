class CreateContentItems < ActiveRecord::Migration[8.0]
  def change
    create_table :content_items do |t|
      t.string :type
      t.references :section, null: false, foreign_key: true
      t.references :author, null: false, foreign_key: true
      t.string :title
      t.string :slug
      t.text :summary
      t.json :body_json
      t.string :status
      t.datetime :published_at

      t.timestamps
    end
  end
end
