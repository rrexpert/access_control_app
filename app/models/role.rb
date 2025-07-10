class Role < ApplicationRecord
  has_many :memberships
  has_many :role_permissions
  has_many :permissions, through: :role_permissions

  validates :name, presence: true, uniqueness: true

  def allows?(action)
    permissions.exists?(action: action)
  end
end
