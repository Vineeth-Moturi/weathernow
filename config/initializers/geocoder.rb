Geocoder.configure(
  # timeout: 5,
  # lookup: :nominatim, # default: :nominatim uses OpenStreetMap (no key required but rate-limited)
  # api_key: ENV['GEOCODER_API_KEY'], # if using Google, etc.
  always_raise: :all,
  units: :km
)
