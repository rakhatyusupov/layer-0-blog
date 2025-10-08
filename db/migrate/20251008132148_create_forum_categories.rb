class CreateForumCategories < ActiveRecord::Migration[8.0]
  def change
    create_table :forum_categories do |t|
      t.string :name
      t.string :slug
      t.text :description

      t.timestamps
    end
  end
end
