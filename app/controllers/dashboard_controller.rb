class DashboardController < ApplicationController

  before_action :initialize_api_keys, only: [ "index" ]

  def index
  end

  def create
  end

  def show
  end

  def initialize_api_keys
    @locationiq_api_key = Rails.application.credentials.dig(:api_keys, :locationq)
  end

end
