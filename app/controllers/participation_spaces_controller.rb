class ParticipationSpacesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_organization
  before_action :set_space, only: [:show, :edit, :update, :destroy]
  before_action :authorize_space, only: [:show, :edit, :update, :destroy]

  def index
    @spaces = policy_scope(@organization.participation_spaces)
  end

  def new
    @space = @organization.participation_spaces.new
    authorize @space
  end

  def create
    @space = @organization.participation_spaces.new(space_params)
    authorize @space
    if @space.save
      redirect_to organization_participation_space_path(@organization, @space), notice: "Space created successfully."
    else
      render :new
    end
  end

  def show
    authorize @space
    unless @space.allowed_for?(current_user)
      redirect_to organization_path(@organization), alert: "You are not allowed to access this space."
    end
    @activities = @space.activities.visible_to(current_user)
  end

  def edit
    authorize @space
  end

  def update
    authorize @space
    if @space.update(space_params)
      redirect_to organization_participation_space_path(@organization, @space), notice: "Space updated."
    else
      render :edit
    end
  end

  def destroy
    authorize @space
    @space.destroy
    redirect_to organization_participation_spaces_path(@organization), notice: "Space deleted."
  end

  private

  def set_organization
    @organization = Organization.find(params[:organization_id])
  end

  def set_space
    @space = @organization.participation_spaces.find(params[:id])
  end

  def authorize_space
    authorize @space
  end

  def space_params
    params.require(:participation_space).permit(:name, :min_age, :max_age)
  end
end
