class ApplicationController < Minirails::Controller::Base
  before_action :authenticate
  before_action :set_locale
  after_action :track_request
  rescue_from ArgumentError, :with => :render_bad_request
  layout "application"

  def authenticate
    @current_user ||= session["user_id"]
  end

  def set_locale
    @locale = params[:locale] || "en"
  end

  def load_context
    @context = { :controller => controller_name, :action => action_name, :locale => @locale }
  end

  def track_request
    (@tracked ||= []) << "#{controller_name}##{action_name}"
  end

  def render_bad_request
    @status = 400
  end
end
