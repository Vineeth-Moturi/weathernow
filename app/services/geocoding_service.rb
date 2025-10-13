class GeocodingService

  # Service responsible for getting coordinate pair into geographic data 
  # such as zipcode, country code, etc, using the Geocoder gem

  def initialize
  end

  def search(search_args)
    return if search_args.nil?
    result = Geocoder.search(search_args).first
    {
      lat: result&.latitude,
      long: result&.longitude,
      zipcode: result.postal_code,
      address: result&.address,
      country_code: result&.country_code
    }
  end
end