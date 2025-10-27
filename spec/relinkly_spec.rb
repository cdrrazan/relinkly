require "spec_helper"

describe Relinkly do
  describe "VERSION" do
    it "has a version number" do
      expect(Relinkly::VERSION).not_to be_nil
      expect(Relinkly::VERSION).to be_a(String)
    end
  end

  describe '#configure' do
    before do
      Relinkly.configure do |config|
        config.api_key = '123456789'
      end
    end

    after do
      Relinkly.configuration.api_key = nil
    end

    it 'has a configurable api key' do
      expect(Relinkly.api_key).to eq '123456789'
    end
  end
end
