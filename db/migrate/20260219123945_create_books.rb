class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :user_email
      t.string :status

      t.references :user, foreign_key: false

      # add_foreign_key :test_models, :reasons, column: :reason_code, primary_key: :code
      t.timestamps
    end

    add_foreign_key :books, :users, column: :user_email
  end
end
