# frozen_string_literal: true

class Users::SessionsController < Devise::SessionsController
    include RackSessionFix
    respond_to :json

    private
    def respond_with(resource, _opts = {})
    render json: {
      status: { code: 200, message: 'Logged in successfully.' },
      data: resource
    }, status: :ok
  end

  # IMPORTANT: must accept one argument
  def respond_to_on_destroy(_resource = nil)
    if current_user
      render json: {
        status: 200,
        message: "Logged out successfully"
      }, status: :ok
    else
      render json: {
        status: 401,
        message: "Couldn't find an active session."
      }, status: :unauthorized
    end
  end

  
end
