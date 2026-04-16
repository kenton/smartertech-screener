require "spec_helper"

RSpec.describe "sort" do
  subject { sort(1,1,1,1)  }

  it "returns a string" do
    expect(subject).to be_a(String)
  end

  it "returns 'standard' if package is not bulky or heavy" do
    expect(subject).to eq("standard")
  end

  it "returns 'special' if volume is over threshold" do
    bulky_package = sort(100,100,100, 1)
    expect(bulky_package).to eq("special")
  end

  it "returns 'special' if any dimension is greater than threshold" do
    bulky_package = sort(50,50,150, 1)
    expect(bulky_package).to eq("special")
  end

  it "returns 'special' if mass is greater than threshold" do
    heavy_package = sort(10,10,10, 20)
    expect(heavy_package).to eq("special")
  end

  it "returns 'rejected' if package is heavy and bulky" do
    bulky_and_heavy_package = sort(100,100,100, 20)
    expect(bulky_and_heavy_package).to eq("rejected")
  end

  describe "validations" do
    it "validates all values are integers" do
      expect { sort(1,1,1,1) }.not_to raise_error
    end

    it "raises exception if width is not an integer" do
      expect { sort('a',1,1,1) }.to raise_error(StandardError)
    end

    it "raises exception if height is not an integer" do
      expect { sort(1,'a',1,1) }.to raise_error(StandardError)
    end

    it "raises exception if length is not an integer" do
      expect { sort(1,1,'a',1) }.to raise_error(StandardError)
    end

    it "raises exception if mass is not an integer" do
      expect { sort(1,1,1,'a') }.to raise_error(StandardError)
    end

    it "raises exception if width is negative" do
      expect { sort(-1,1,1,1) }.to raise_error(StandardError)
    end

    it "raises exception if height is negative" do
      expect { sort(1,-1,1,1) }.to raise_error(StandardError)
    end

    it "raises exception if length is negative" do
      expect { sort(1,1,-1,1) }.to raise_error(StandardError)
    end

    it "raises exception if mass is negative" do
      expect { sort(1,1,1,-1) }.to raise_error(StandardError)
    end
  end

  describe "edge cases" do
    it "returns 'standard' if package dimensions and weight are all zeros" do
      zero_package = sort(0,0,0,0)
      expect(zero_package).to eq("standard")
    end
  end
end
