class AddNomeAndPasswordDigestToUsers < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :nome, :string
    add_column :users, :password_digest, :string
  end
end
