module RSpecApprovals
  module Levenshtein
    def self.distance(a, b)
      return 0 if a == b

      # Use the shorter string for the columns of the two working rows.
      a, b = b, a if a.length < b.length
      return a.length if b.empty?

      previous = (0..b.length).to_a
      chars = b.chars

      a.each_char.with_index(1) do |char, i|
        current = [i]

        chars.each_with_index do |other, j|
          cost = char == other ? 0 : 1

          current << [
            previous[j + 1] + 1,
            current[j] + 1,
            previous[j] + cost,
          ].min
        end

        previous = current
      end

      previous.last
    end
  end
end
