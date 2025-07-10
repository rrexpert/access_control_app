class ActivitiesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_organization
  before_action :set_space
  before_action :set_activity, only: [:show, :edit, :update, :destroy]
  before_action :authorize_access, only: [:show, :edit, :update, :destroy]

  def index
    @activities = policy_scope(@space.activities).select { |activity| activity.age_appropriate_for?(current_user) }
  end

  def new
    @activity = @space.activities.new
    authorize @activity
  end

  def create
    @activity = @space.activities.new(activity_params)
    authorize @activity
    if @activity.save
      redirect_to [@organization, @space, @activity], notice: "Activity created."
    else
      render :new
    end
  end

  def show
    authorize @activity
    unless @activity.age_appropriate_for?(current_user)
      redirect_to organization_participation_space_activities_path(@organization, @space), alert: "This content is not appropriate for your age group."
    end
  end

  def edit
    authorize @activity
  end

  def update
    authorize @activity
    if @activity.update(activity_params)
      redirect_to [@organization, @space, @activity], notice: "Activity updated."
    else
      render :edit
    end
  end

  def destroy
    authorize @activity
    @activity.destroy
    redirect_to organization_participation_space_activities_path(@organization, @space), notice: "Activity deleted."
  end

  private

  def set_organization
    @organization = Organization.find(params[:organization_id])
  end

  def set_space
    @space = @organization.participation_spaces.find(params[:participation_space_id])
  end

  def set_activity
    @activity = @space.activities.find(params[:id])
  end

  def authorize_access
    authorize @activity if @activity
  end

  def activity_params
    params.require(:activity).permit(:title, :content)
  end
end
