class Organization < ApplicationRecord
  belongs_to :creator, class_name: 'User'

  has_many :memberships
  has_many :users, through: :memberships
  has_many :participation_spaces, dependent: :destroy

  validates :name, presence: true, uniqueness: true

  def admins
    users.joins(:memberships).where(memberships: { organization_id: id }, roles: { name: 'Admin' })
  end

  def pending_memberships
    memberships.pending
  end
end
