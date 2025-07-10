class AuthController < ApplicationController
  def login
    user = User.find_by(email: params[:email])
    if user&.authenticate(params[:password])
      token = JwtService.encode(user_id: user.id)
      #render json: { token: token, user: user }, status: :ok
       render json: {
        token: token,
        message: "Login successful.",
        user_id: user.id
      }, status: :ok
    else
      render json: { error: 'Invalid credentials' }, status: :unauthorized
    end
  end
  def signup
    user = User.new(user_params)
    if user.save
      render json: { message: 'User created' }, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private
  def user_params
    params.permit(:name, :email, :password, :role)
  end
end
