
# This controller handles the weather forecast and handles
#  - Renders the search form
#  - Geocodes address input
#  - Fetches and caches forecast data
#  - Displays forecast in the view




class ForecastController < ApplicationController

  before_action :initialize_api_keys, only: [ "index" ]
  before_action :fetch_cached_forecast, only: [ "index" ]

  def index
  end

  def create
    lat = params[:latitude]
    long = params[:longitude]
    zipcode = params[:zipcode]
    full_address = params[:address]
    if !zipcode.present?
      geo = GeocodingService.new
      if lat.present? && long.present?
        result = geo.search([lat, long])
      elsif full_address.present?
        result = geo.search(full_address)
      end
      if result.present?
        zipcode = result[:zipcode]
        formated_addr = result[:address]
        country_code = result[:country_code]
      end
    end

    if zipcode.present?
      cache_key = "forecast:#{zipcode}"
      cached = Rails.cache.read(cache_key)
      if cached
        @forecast = cached
        @from_cache = true
      else
        begin
          @forecast = WeatherService.new.fetch(lat: lat, long: long)
          if @forecast
            Rails.cache.write(cache_key, @forecast, expires_in: 30.minutes)
          end
        rescue => e
        end
        @from_cache = false
      end
    end
    redirect_to forecast_index_path(zipcode: zipcode, country: country_code, cached: @from_cache)
  end


  def show
  end

  def initialize_api_keys
    @locationiq_api_key = Rails.application.credentials.dig(:access_keys, :locationq, :api_key)
  end

  # Loads cached forecast from Redis/memory cache if available.
  # Need to add zipcode validator
  def fetch_cached_forecast
    zipcode = params[:zipcode]
    if zipcode.present?
      cache_key = "forecast:#{zipcode}"
      @forecast = Rails.cache.read(cache_key)
      @from_cache = true if @forecast.present?
    end
  end

end
