class UserSerializer < ActiveModel::Serializer
  attributes :id, :email, :name, :phone_number, :role, :created_at
end
