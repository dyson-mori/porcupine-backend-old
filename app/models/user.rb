class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_secure_password

  validates :email, presence: true, uniqueness: true

  def as_json(options = {})
    super({ except: [:password_digest] }.merge(options))
  end
end
