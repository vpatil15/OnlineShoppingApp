class AdminController < ApplicationController
  before_action :authenticate

  def index
    @books = Book.all
  end

  private
  def authenticate
    unless session[:admin]
      redirect_to admin_login_path
    end
  end
end
