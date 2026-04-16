# Package Sorter

A simple package sorting function for a coding exercise that dispatches packages to the correct stack based on volume, dimensions, and mass.

## Design Approach

1. **Constants for maintainability** - Special threshold values are defined as constants to avoid magic numbers scattered through the code.

2. **Input validation** - The function validates that inputs are integers and fails fast with clear error messages if not.

3. **Readable intermediate variables** - Volume calculations and boolean checks are extracted into named variables for clarity.

4. **Categorization array** - A `categories` array stores one or more categories (bulky, heavy, or both) rather than complex nested conditionals.

5. **Dispatch logic** - Uses Ruby's `any?`/`all?` predicate methods to determine the correct stack based on categories present.

## Key Insight

The main challenge was handling packages that are **both** heavy and bulky. My initial implementation used simple if/else conditions, but I quickly realized packages could have multiple categories simultaneously. The array-based categorization approach makes this logic much cleaner and more extensible (e.g., if we add 'fragile', 'hazardous', 'medical', etc. down the road).

## Usage

```ruby
sort(width, height, length, mass)  # => "standard", "special", or "rejected"
```
