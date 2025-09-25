class WelcomeController < ApplicationController
  def index
    @message = "Welcome to our Rails application!"
    @current_time = Time.now
  end

  def show
    @greeting = greeting_for_time
    @user_id = params[:id]
    
    if @user_id.present?
      @personalized_message = "Hello, User #{@user_id}!"
    else
      @personalized_message = "Hello, Guest!"
    end
  end

  private

  def greeting_for_time
    hour = Time.now.hour
    
    case hour
    when 0..11
      "Good morning!"
    when 12..17
      "Good afternoon!"
    else
      "Good evening!"
    end
  end
end
