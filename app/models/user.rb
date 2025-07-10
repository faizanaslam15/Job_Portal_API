class User < ApplicationRecord
  has_secure_password
  has_many :jobs
  has_many :applications
  validates :email, presence: true, uniqueness: { case_sensitive: false }
end
