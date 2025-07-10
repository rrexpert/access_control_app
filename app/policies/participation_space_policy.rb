class ParticipationSpacePolicy < ApplicationPolicy
  def index?
    user.present?
  end

  def show?
    record.allowed_for?(user)
  end

  def create?
    user.admin_of?(record.organization)
  end

  def new?
    create?
  end

  def update?
    user.admin_of?(record.organization)
  end

  def edit?
    update?
  end

  def destroy?
    update?
  end

  class Scope < Scope
    def resolve
      scope.joins(:organization).merge(user.organizations)
    end
  end
end
