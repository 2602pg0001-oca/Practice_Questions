class MypagesController < ApplicationController
  before_action :check_login

  def show
  end

  def edit
  end

  def update
    if current_user.update(user_params)
      redirect_to my_page_path, notice: "プロフィールを更新しました。"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def check_login
    redirect_to root_path unless user_signed_in?
  end

  def user_params
    params.require(:user).permit(:name, :content)
  end
end