ActiveAdmin.register Customer do
  permit_params :full_name, :phone_number, :email_address, :notes, :profile_image, :remove_profile_image

  remove_filter :profile_image_attachment
  remove_filter :profile_image_blob

  filter :full_name, label: 'Name'
  filter :email_address, label: 'Email'
  filter :phone_number, label: 'Number'
  filter :created_at, label: 'Created At'

  index do
    selectable_column
    column "NAME", :full_name
    column "NUMBER", :phone_number
    column "EMAIL", :email_address
    column "IMAGE" do |customer|
      if customer.profile_image.attached?
        image_tag customer.profile_image, width: 50, height: 50
      else
        'No image'
      end
    end
    actions
  end

  form do |f|
    f.inputs 'Basic Info' do
      f.input :full_name, label: 'Name'
      f.input :phone_number, label: 'Number'
      f.input :email_address, label: 'Email'
      f.input :notes, label: 'Notes', input_html: { rows: 5 }

      if !f.object.new_record? && f.object.profile_image.attached?
        f.div class: 'input' do
          f.label 'Current Image', class: 'label'
          f.div class: 'controls' do
            image_tag f.object.profile_image, width: 150, height: 150
          end
        end
        f.input :remove_profile_image, as: :boolean, label: 'Remove current image'
      end

      f.input :profile_image, as: :file, label: 'Image'
    end
    f.actions
  end

  show do
    attributes_table do
      row "NAME" do |customer|
        customer.full_name
      end
      row "NUMBER" do |customer|
        customer.phone_number
      end
      row "EMAIL" do |customer|
        customer.email_address.presence || 'EMPTY'
      end
      row "NOTES" do |customer|
        customer.notes.presence || 'EMPTY'
      end
      row "IMAGE" do |customer|
        if customer.profile_image.attached?
          image_tag customer.profile_image, width: 200, height: 200
        else
          'No image uploaded'
        end
      end
    end
  end

  controller do
    def update
      if params[:customer][:remove_profile_image] == '1'
        resource.profile_image.purge
      end
      super
    end
  end
end