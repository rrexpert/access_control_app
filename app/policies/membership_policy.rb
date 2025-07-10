class MembershipPolicy < ApplicationPolicy
  def create?
    user.present? && !user.member_of?(record.organization)
  end

  def approve?
    user.admin_of?(record.organization)
  end

  def reject?
    user.admin_of?(record.organization)
  end

  def update?
    user.admin_of?(record.organization)
  end
end
