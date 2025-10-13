# WeatherNow


## Features
- Search by address (using **LocationIQ autocomplete**)
- Fetch current weather and 3-day forecast from **WeatherAPI**
- Caches forecasts for 30 minutes by ZIP code
- Displays indicator when result is pulled from cache


## Setup

### 1️⃣ Clone and install
```bash
    git clone https://github.com/Vineeth-Moturi/weathernow.git
    cd weathernow
    bundle install
```


Tech - Used
Ruby 3.x / Rails 7.x
- Importmap
- Geocoder gem (for geocoding)
- WeatherAPI (for forecast data)
- RSpec + WebMock (for testing)


## File Structure
```
app/
  services/
    geocoding_service.rb
    weather_service.rb
    weather_adapters/weather_api.rb
  controllers/
    forecast_controller.rb
  views/forecast/
    index.html.haml
spec/
  services/
  controllers/
```


Application Basic Preview:
  - ![Image](app/assets/images/001.png)
  - ![Image](app/assets/images/002.png)
