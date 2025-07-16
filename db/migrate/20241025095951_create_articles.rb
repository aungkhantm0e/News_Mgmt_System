class CreateArticles < ActiveRecord::Migration[7.2]
  def change
    create_table :articles do |t|
      t.string :title
      t.integer :category_id
      t.string :source
      t.datetime :published_at
      t.text :content

      t.timestamps
    end
  end
end
