class OrganizationPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      user.organizations
    end
  end

  def index?
    user.present?
  end

  def explore?
    user.present?
  end

  def show?
    user.member_of?(record) || user.admin_of?(record)
  end

  def create?
    user.present? && user.age.to_i >= 18
  end

  def new?
    create?
  end

  def update?
    user.admin_of?(record)
  end

  def destroy?
    user.admin_of?(record)
  end

  def manage?
    user.admin_of?(record)
  end

  def analytics?
    user.admin_of?(record)
  end
end
