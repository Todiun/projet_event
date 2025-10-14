class CreateUsers < ActiveRecord::Migration[8.0]
  # user with first_name, last_name, email+password, description
  def change
    create_table :users do |t|
      t.string :first_name
      t.string :last_name
      t.string :email,              null: false, default: "noemail"
      t.string :encrypted_password, null: false, default: "nopass"
      t.text :description
      t.timestamps
    end
  end
end
