class CreateWeatherviews < ActiveRecord::Migration[8.1]
  def change
    create_table :weatherviews do |t|
      t.timestamps
    end
  end
end
