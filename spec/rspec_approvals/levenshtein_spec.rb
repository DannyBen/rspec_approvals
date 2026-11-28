require 'spec_helper'

describe Levenshtein do
  describe '::distance' do
    it 'returns zero for identical strings' do
      expect(described_class.distance('same', 'same')).to eq 0
    end

    it 'returns zero for two empty strings' do
      expect(described_class.distance('', '')).to eq 0
    end

    it 'counts insertions from an empty string' do
      expect(described_class.distance('', 'abc')).to eq 3
    end

    it 'counts deletions to an empty string' do
      expect(described_class.distance('abc', '')).to eq 3
    end

    it 'counts the fewest edits for strings of different lengths' do
      expect(described_class.distance('kitten', 'sitting')).to eq 3
    end

    it 'gives the same distance with the inputs reversed' do
      expect(described_class.distance('sitting', 'kitten')).to eq 3
    end

    it 'counts a multibyte character substitution as one edit' do
      expect(described_class.distance('café', 'cafe')).to eq 1
    end
  end
end
