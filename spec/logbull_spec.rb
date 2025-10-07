# frozen_string_literal: true

RSpec.describe LogBull do
  it "has a version number" do
    expect(LogBull::VERSION).not_to be nil
  end

  describe LogBull::Config do
    it "can be initialized with required parameters" do
      config = LogBull::Config.new(
        project_id: "12345678-1234-1234-1234-123456789012",
        host: "http://localhost:4005"
      )
      
      expect(config.project_id).to eq("12345678-1234-1234-1234-123456789012")
      expect(config.host).to eq("http://localhost:4005")
      expect(config.log_level).to eq(:info)
    end
  end

  describe LogBull::Logger do
    let(:config) do
      LogBull::Config.new(
        project_id: "12345678-1234-1234-1234-123456789012",
        host: "http://localhost:4005"
      )
    end

    it "can be initialized with a config" do
      logger = LogBull::Logger.new(config)
      expect(logger).to be_a(LogBull::Logger)
    end

    it "has logging methods" do
      logger = LogBull::Logger.new(config)
      expect(logger).to respond_to(:debug)
      expect(logger).to respond_to(:info)
      expect(logger).to respond_to(:warning)
      expect(logger).to respond_to(:error)
      expect(logger).to respond_to(:critical)
      expect(logger).to respond_to(:shutdown)
    end
  end
end
