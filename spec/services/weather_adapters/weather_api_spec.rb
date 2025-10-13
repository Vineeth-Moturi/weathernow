require 'rails_helper'

RSpec.describe WeatherAdapters::WeatherApi, type: :service do

  let(:lat) { 12.9716 }
  let(:long) { 77.5946 }
  let(:api_key) { "testkey" }
  let(:base_uri) { "https://api.weatherapi.com/v1" }

  before do
    allow(Rails.application.credentials).to receive(:dig).with(:access_keys, :weatherapi, :base_uri).and_return(base_uri)
    allow(Rails.application.credentials).to receive(:dig).with(:access_keys, :weatherapi, :api_key).and_return(api_key)
  end

  it "returns parsed JSON when API responds successfully" do
    fake_response = { "location" => { "name" => "Bangalore" }, "current" => { "temp_c" => 27 } }.to_json

    stub_request(:get, "#{base_uri}/forecast.json?key=#{api_key}&q=#{lat},#{long}&days=3").to_return(status: 200, body: fake_response)

    result = described_class.new.fetch_weather(lat, long)
    expect(result["location"]["name"]).to eq("Bangalore")
    expect(result["current"]["temp_c"]).to eq(27)
  end

  it "returns nil if API key is missing" do
    allow(Rails.application.credentials).to receive(:dig)
      .with(:access_keys, :weatherapi, :api_key).and_return(nil)

    result = described_class.new.fetch_weather(lat, long)
    expect(result).to be_nil
  end
end