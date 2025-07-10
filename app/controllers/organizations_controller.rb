class OrganizationsController < ApplicationController
  before_action :set_organization, only: [:show, :analytics]
  before_action :authorize_organization, only: [:show, :analytics]
  before_action :require_adult, only: [:new, :create]

  def index
    @organizations = policy_scope(Organization)
  end

  def explore
    @organizations = Organization.all
  end

  def show
    @member_count = @organization.memberships.count
    @recent_members = @organization.memberships.order(created_at: :desc).limit(5).includes(:user)
  end

  def analytics
    @member_count = @organization.memberships.count
    @participation_spaces_count = @organization.participation_spaces.count
    @recent_activities = Activity.joins(:participation_space)
      .where(participation_spaces: { organization_id: @organization.id })
      .order(created_at: :desc)
      .limit(10)
    unless current_user.admin_of?(@organization)
      flash[:alert] = 'Only admins can view analytics.'
      redirect_to @organization
    end
  end

  def new
    @organization = Organization.new
    authorize @organization
  end

  def create
    @organization = Organization.new(organization_params)
    @organization.creator = current_user
    authorize @organization

    if @organization.save
      admin_role = Role.find_by(name: "Admin") # ✔️ use DB roles
      @organization.memberships.create!(user: current_user, role: admin_role, status: :approved)
      redirect_to @organization, notice: 'Organization created successfully.'
    else
      render :new
    end
  end

  private

  def set_organization
    @organization = Organization.find(params[:id])
  end

  def authorize_organization
    authorize @organization
  end

  def require_adult
    if current_user.age.nil? || current_user.age < 18
      flash[:alert] = 'You must be 18 or older to create an organization.'
      redirect_to organizations_path
    end
  end

  def organization_params
    params.require(:organization).permit(:name)
  end
end
