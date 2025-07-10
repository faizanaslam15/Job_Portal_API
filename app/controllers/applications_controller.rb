class ApplicationsController < ApplicationController
  def create
    app = Application.new(application_params)
    app.user_id = @current_user.id
    if app.save
      render json: app, status: :created
    else
      render json: { errors: app.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private
  def application_params
    params.permit(:job_id, :cover_letter)
  end
end
