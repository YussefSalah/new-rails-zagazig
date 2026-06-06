class User < ApplicationRecord
  validates :name,         presence: true
  validates :dob,          presence: true
  validates :phone_number, presence: true
  validates :address,      presence: true
  validates :email, presence: true,
                    format: { with: /\A[\w+\-.]+@[a-z\d\-.]+\.[a-z]+\z/i,
                              message: "must be a valid email address" },
                    uniqueness: { case_sensitive: false }
end
