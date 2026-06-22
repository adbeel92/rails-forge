class User < ApplicationRecord
  acts_as_paranoid

  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable and :trackable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :omniauthable,
         omniauth_providers: [ :google_oauth2, :github ]

  enum :role, { guest: "guest", member: "member", admin: "admin" }, default: "member"

  normalizes :email, with: ->(email) { email.strip.downcase }
end
