BULKY_VOLUME_THRESHOLD = 1_000_000
BULKY_DIMENSION_THRESHOLD = 150
HEAVY_THRESHOLD = 20
SPECIAL_CATEGORIES = ["bulky", "heavy"].freeze

def sort(width, height, length, mass)
  raise StandardError, 'Width must be a non-negative Integer' unless width.is_a?(Integer) && !width.negative?
  raise StandardError, 'Height must be a non-negative Integer' unless height.is_a?(Integer) && !height.negative?
  raise StandardError, 'Length must be a non-negative Integer' unless length.is_a?(Integer) && !length.negative?
  raise StandardError, 'Mass must be a non-negative Integer' unless mass.is_a?(Integer) && !mass.negative?

  volume = (width * height * length)
  bulky_by_dimensions = [width, height, length].any? { |e| e >= BULKY_DIMENSION_THRESHOLD }
  bulky_by_volume = volume >= BULKY_VOLUME_THRESHOLD
  heavy_by_mass = mass >= HEAVY_THRESHOLD

  categories = []

  categories << 'bulky' if bulky_by_volume || bulky_by_dimensions
  categories << 'heavy' if heavy_by_mass

  if categories.empty?
    'standard'
  # I don't love the use of `#one?` here. It could be easy to miss "why" you need to check
  # that only one item is present (i.e. this is checking if either is present, not both)
  elsif SPECIAL_CATEGORIES.any? { |sc| categories.include?(sc) } && categories.one?
    'special'
  elsif SPECIAL_CATEGORIES.all? { |sc| categories.include?(sc) }
    'rejected'
  end
end
