class User < ApplicationRecord
  # Include default devise modules. Others available are:
  #  :validatable, :lockable and :omniauthable

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable,
         :confirmable, :timeoutable, :trackable

  validates :full_name, :email, :password, :password_confirmation, presence: true
  validates :password, confirmation: { message: "Não está igual" }

  after_create_commit  -> { broadcast_prepend_to "users" }
  after_update_commit  -> { broadcast_replace_to "users" }
  after_destroy_commit -> { broadcast_remove_to "users" }

  def name_and_mail
    "#{self.full_name} <#{self.email}>"
  end
end
