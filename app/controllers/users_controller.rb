class UsersController < ApplicationController
  def create
    user = Users::CreateService.call(
      params: user_params
    )

    render json: user, status: :created
  end

  private

  def user_params
    params.require(:user).permit(
      :name,
      :email
    )
  end
end
