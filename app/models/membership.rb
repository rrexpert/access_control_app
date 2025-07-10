class Membership < ApplicationRecord
  belongs_to :user
  belongs_to :organization
  belongs_to :role

  enum :status, { pending: "pending", approved: "approved", rejected: "rejected" }

  validates :user_id, uniqueness: { scope: :organization_id, message: "already has a membership request or is a member" }

  def admin?
    role.name == "Admin"
  end

  def can?(action)
    role.permissions.exists?(action: action)
  end
end
