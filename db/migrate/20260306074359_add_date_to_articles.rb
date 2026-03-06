class AddDateToArticles < ActiveRecord::Migration[8.1]
  def change
    add_column :articles, :date, :string
  end
end
