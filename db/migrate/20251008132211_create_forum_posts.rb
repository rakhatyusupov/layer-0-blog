class CreateForumPosts < ActiveRecord::Migration[8.0]
  def change
    create_table :forum_posts do |t|
      t.references :topic, null: false, foreign_key: true
      t.references :author, null: false, foreign_key: true
      t.text :body

      t.timestamps
    end
  end
end
