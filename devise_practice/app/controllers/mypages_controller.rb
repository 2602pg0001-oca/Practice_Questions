class MypagesController < ApplicationController
  before_action :check_user

  def show
  end

  private

  def check_user
    redirect_to root_path unless user_signed_in?
  end
end