class AdminSessionsController < ApplicationController
  def new
  end

  def create
    if params[:username] == "admin" && params[:password] == "password"
      session[:admin] = true
      redirect_to admin_path
    else
      flash.now[:alert] = "Invalid credentials"
      render :new
    end
  end

  def destroy
    session[:admin] = nil
    redirect_to admin_login_path
  end
end
