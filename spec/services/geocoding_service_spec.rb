require 'rails_helper'

RSpec.describe GeocodingService, type: :service do
  describe "#search" do
    it "return nil when search args is nil" do
      result = described_class.new.search(nil)
      expect(result).to be_nil
    end

    it "return a formatted hash for a valid address" do
      #Mock Geocoder response
      mock_result = double(
        "Geocoder::Result",
        latitude: 12.9716,
        longitude: 77.5946,
        postal_code: "560001",
        address: "Bangalore, India",
        country_code: "IN"
      )

      allow(Geocoder).to receive(:search).with("Banglore").and_return([mock_result])

      result = described_class.new.search("Banglore")
      expect(result[:lat]).to eq(12.9716)
      expect(result[:long]).to eq(77.5946)
      expect(result[:zipcode]).to eq("560001")
      expect(result[:address]).to eq("Bangalore, India")
      expect(result[:country_code]).to eq("IN")
    end
  end
end