# frozen_string_literal: true

require_relative '../lib/linked_list'

RSpec.describe LinkedList do
  subject(:list) { described_class.new }

  def fill(*values)
    values.each { |value| list.append(value) }
  end

  describe 'an empty list' do
    it 'has no nodes' do
      expect(list.size).to eq(0)
      expect(list.head).to be_nil
      expect(list.tail).to be_nil
      expect(list.pop).to be_nil
      expect(list.to_s).to eq('')
    end
  end

  describe '#append and #prepend' do
    it 'add to the end and the start' do
      fill('b', 'c')
      list.prepend('a')
      expect(list.to_s).to eq('( a ) -> ( b ) -> ( c ) -> nil')
      expect(list.head).to eq('a')
      expect(list.tail).to eq('c')
      expect(list.size).to eq(3)
    end
  end

  describe '#at' do
    it 'returns the value at an index, or nil when there is no node there' do
      fill('a', 'b', 'c')
      expect(list.at(1)).to eq('b')
      expect(list.at(5)).to be_nil
      expect(list.at(-1)).to be_nil
    end
  end

  describe '#pop' do
    it 'removes the head node and returns its value' do
      fill('a', 'b')
      expect(list.pop).to eq('a')
      expect(list.to_s).to eq('( b ) -> nil')
      expect(list.pop).to eq('b')
      expect(list.pop).to be_nil
    end
  end

  describe '#contains? and #index' do
    it 'search by value and return the first match' do
      fill('dog', 'cat', 'cat')
      expect(list.contains?('cat')).to be true
      expect(list.contains?('fish')).to be false
      expect(list.index('cat')).to eq(1)
      expect(list.index('fish')).to be_nil
    end
  end

  describe '#insert_at' do
    before { fill(1, 2, 3) }

    it 'inserts several values at an index' do
      list.insert_at(1, 10, 11)
      expect(list.to_s).to eq('( 1 ) -> ( 10 ) -> ( 11 ) -> ( 2 ) -> ( 3 ) -> nil')
    end

    it 'inserts at the start and the end' do
      list.insert_at(0, 0)
      list.insert_at(4, 4)
      expect(list.to_s).to eq('( 0 ) -> ( 1 ) -> ( 2 ) -> ( 3 ) -> ( 4 ) -> nil')
    end

    it 'raises IndexError out of bounds' do
      expect { list.insert_at(4, 'x') }.to raise_error(IndexError)
      expect { list.insert_at(-1, 'x') }.to raise_error(IndexError)
    end
  end

  describe '#remove_at' do
    before { fill(1, 2, 3) }

    it 'removes nodes from the middle, the end and the start' do
      expect(list.remove_at(1)).to eq(2)
      expect(list.remove_at(1)).to eq(3)
      expect(list.remove_at(0)).to eq(1)
      expect(list.to_s).to eq('')
    end

    it 'raises IndexError out of bounds' do
      expect { list.remove_at(3) }.to raise_error(IndexError)
      expect { list.remove_at(-1) }.to raise_error(IndexError)
    end
  end
end
