class ActivityPolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    record.participation_space.allowed_for?(user)
  end

  def create?
    user.admin_of?(record.participation_space.organization)
  end

  def new?
    create?
  end

  def update?
    user.admin_of?(record.participation_space.organization)
  end

  def edit?
    update?
  end

  def destroy?
    update?
  end

  class Scope < Scope
    def resolve
      scope.joins(:participation_space => :organization).merge(user.organizations)
    end
  end
end
