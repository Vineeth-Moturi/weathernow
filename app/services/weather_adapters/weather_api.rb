require 'net/http'
require 'json'

module WeatherAdapters
  class WeatherApi
    def initialize
      @base_uri = Rails.application.credentials.dig(:access_keys, :weatherapi, :base_uri)
    end

    def fetch_weather(lat, long)
      api_key = Rails.application.credentials.dig(:access_keys, :weatherapi, :api_key)
      return if api_key.nil? || @base_uri.nil?
      
      url = URI(@base_uri + "/forecast.json?key=#{api_key}&q=#{lat},#{long}&days=3")
      res = Net::HTTP.get_response(url)
      JSON.parse(res&.body)
    end
  end
end