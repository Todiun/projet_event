class CreateEvents < ActiveRecord::Migration[8.0]
  
  #events, validation happens in ../app/models/event.rb. the class has a title, start date, duration, description, price, location
  def change
    create_table :events do |t|
      t.string :title
      t.datetime :start_date
      t.integer :duration
      t.text :description
      t.integer :price
      t.string :location

      t.timestamps
    end
  end
end
