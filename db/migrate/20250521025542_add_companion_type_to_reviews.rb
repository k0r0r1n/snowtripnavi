class AddCompanionTypeToReviews < ActiveRecord::Migration[7.2]
  def change
    add_column :reviews, :companion_type, :string
  end
end
