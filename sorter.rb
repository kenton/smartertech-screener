BULKY_VOLUME_THRESHOLD = 1_000_000
BULKY_DIMENTION_THRESHOLD = 150
HEAVY_THRESHOLD = 20
SPECIAL_CATEGORIES = ["bulky", "heavy"].freeze


def sort(width, height, length, mass)
  volume = (width * height * length)
  bulky_by_dimensions = [width, height, length].any? { |e| e >= BULKY_DIMENTION_THRESHOLD }
  bulky_by_volume = volume >= BULKY_VOLUME_THRESHOLD
  heavy_by_mass = mass >= HEAVY_THRESHOLD

  categories = []

  if bulky_by_volume
    categories << "bulky"
  end

  if bulky_by_dimensions
    categories << "bulky"
  end

  if heavy_by_mass
    categories << "heavy"
  end


  if categories.empty?
    "standard"
  elsif SPECIAL_CATEGORIES.any? { |val| categories.include?(val) } && categories.one?
    "special"
  elsif SPECIAL_CATEGORIES.all? { |val| categories.include?(val) }
    "rejected"
  end
end
