class ProfilesController < ApplicationController
  before_action :authenticate_user!

 def show
    @user = current_user
  end


  def edit
  end

  def update
  if current_user.update(profile_params)
    Rails.logger.debug "avatar filename: #{current_user.avatar.blob.filename}"
    redirect_to profile_path, notice: "保存しました"
  else
    render :edit
  end
end

  private

  def profile_params
    params.require(:user).permit(:name, :introduction, :avatar)
  end
end
