class CreateForumTopics < ActiveRecord::Migration[8.0]
  def change
    create_table :forum_topics do |t|
      t.references :category, null: false, foreign_key: true
      t.references :author, null: false, foreign_key: true
      t.string :title
      t.string :slug

      t.timestamps
    end
  end
end
