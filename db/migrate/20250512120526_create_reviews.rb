class CreateReviews < ActiveRecord::Migration[7.2]
  def change
    create_table :reviews do |t|
      t.string :resort_name
      t.string :visit_date
      t.string :experience_level
      t.string :with_who
      t.text :good_points
      t.text :warnings
      t.integer :rating
      t.text :comment

      t.timestamps
    end
  end
end
