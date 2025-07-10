class MembershipsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_organization
  before_action :set_membership, only: [:approve, :reject, :update_role]

  def create
    membership = @organization.memberships.new(user: current_user, role: Role.find_by(name: "Member"), status: :pending)
    authorize membership
    if membership.save
      redirect_to explore_organizations_path, notice: "Join request sent."
    else
      redirect_to @organization, alert: membership.errors.full_messages.to_sentence
    end
  end

  def approve
    authorize @membership, :approve?
    @membership.update!(status: :approved)
    redirect_to @organization, notice: "User approved."
  end

  def reject
    authorize @membership, :reject?
    @membership.update!(status: :rejected)
    redirect_to @organization, notice: "User rejected."
  end

  def update_role
    authorize @membership, :update?
    new_role = Role.find(params[:role_id])
    @membership.update!(role: new_role)
    redirect_to organization_path(@organization), notice: "Role updated."
  end

  private

  def set_organization
    @organization = Organization.find(params[:organization_id])
  end

  def set_membership
    @membership = @organization.memberships.find(params[:id])
  end
end
