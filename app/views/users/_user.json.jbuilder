json.extract! user, :id, :full_name, :email, :name_and_mail, :created_at, :updated_at
json.url user_url(user, format: :json)
