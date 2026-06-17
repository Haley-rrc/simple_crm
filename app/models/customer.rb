class Customer < ApplicationRecord
  has_one_attached :profile_image

  attr_accessor :remove_profile_image

  validates :full_name, presence: true, length: { maximum: 100 }
  validates :email_address, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_blank: true
  validates :phone_number, length: { minimum: 7, maximum: 15 }, allow_blank: true

  def self.ransackable_attributes(auth_object = nil)
    ["full_name", "phone_number", "email_address", "notes", "created_at", "updated_at", "id"]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end