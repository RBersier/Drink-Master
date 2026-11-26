class CreateReviews < ActiveRecord::Migration[8.1]
  def change
    create_table :reviews do |t|
      t.string :comment
      t.integer :rating
      t.references :author, null: false, foreign_key: { to_table: :users }
      t.references :drink, null: false, foreign_key: true

      t.timestamps
    end
  end
end
