class CreateFavorites < ActiveRecord::Migration[8.1]
  def change
    create_join_table :drinks, :users
  end
end
