
# This service used for fetching weather data from different adapters.
# Currently supporting weatherapi, need to integrate open_meteo, etc

class WeatherService

  ADAPTERS = {
    weatherapi: WeatherAdapters::WeatherApi
  }.with_indifferent_access

  
  # Here api_name can be passed to choose adapters, default is weatherapi
  def fetch(lat:, long:, api_name: :weatherapi)
    if api_name.present? && ADAPTERS.include?(api_name)
      response = ADAPTERS[api_name.to_sym].new.fetch_weather(lat, long)
    end
  end
end
