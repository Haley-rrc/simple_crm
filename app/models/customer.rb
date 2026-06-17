class Customer < ApplicationRecord
  has_one_attached :profile_image
  attr_accessor :remove_profile_image

  validates :full_name,
            presence: { message: "Full name is required" },
            length: {
              maximum: 100,
              message: "Full name cannot exceed 100 characters"
            }

  validates :phone_number,
            length: {
              in: 7..15,
              message: "Phone number must be between 7 and 15 characters"
            },
            format: {
              with: /\A[+\d\-\s]+\z/,
              message: "Phone number can only contain digits, +, -, and spaces"
            },
            allow_blank: true

  validates :email_address,
            format: {
              with: URI::MailTo::EMAIL_REGEXP,
              message: "Please enter a valid email address"
            },
            length: {
              maximum: 255,
              message: "Email address cannot exceed 255 characters"
            },
            allow_blank: true

  validates :notes,
            length: {
              maximum: 1000,
              message: "Notes cannot exceed 1000 characters"
            },
            allow_blank: true

  def self.ransackable_attributes(auth_object = nil)
    ["full_name", "phone_number", "email_address", "notes", "created_at", "updated_at", "id"]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end