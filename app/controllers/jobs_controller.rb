class JobsController < ApplicationController
  before_action :authorize_request
  def index
    jobs = Job.all
    jobs = jobs.where(category: params[:category]) if params[:category]
    jobs = jobs.where(location: params[:location]) if params[:location]
    render json: jobs
  end

  def create
    job = @current_user.jobs.build(job_params)
    if job.save
      render json: job, status: :created
    else
      render json: { errors: job.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private
  def job_params
    params.permit(:title, :description, :location, :category)
  end
end
