# frozen_string_literal: true

require_relative '../lib/linked_list'

RSpec.describe LinkedList do
  subject(:list) { described_class.new }

  def fill(*values)
    values.each { |value| list.append(value) }
  end

  it 'starts empty' do
    expect(list.size).to eq(0)
    expect(list.head).to be_nil
    expect(list.tail).to be_nil
    expect(list.to_s).to eq('nil')
  end

  describe '#append and #prepend' do
    it 'add to the end and the start' do
      fill('b', 'c')
      list.prepend('a')
      expect(list.to_s).to eq('( a ) -> ( b ) -> ( c ) -> nil')
      expect(list.head.value).to eq('a')
      expect(list.tail.value).to eq('c')
      expect(list.size).to eq(3)
    end
  end

  describe '#at' do
    it 'returns the node at an index, or nil past the end' do
      fill('a', 'b', 'c')
      expect(list.at(1).value).to eq('b')
      expect(list.at(5)).to be_nil
      expect(list.at(-1)).to be_nil
    end
  end

  describe '#pop' do
    it 'removes and returns the last node' do
      fill('a', 'b')
      expect(list.pop.value).to eq('b')
      expect(list.to_s).to eq('( a ) -> nil')
      expect(list.pop.value).to eq('a')
      expect(list.pop).to be_nil
    end
  end

  describe '#contains? and #find' do
    it 'search by value' do
      fill('dog', 'cat')
      expect(list.contains?('cat')).to be true
      expect(list.contains?('fish')).to be false
      expect(list.find('cat')).to eq(1)
      expect(list.find('fish')).to be_nil
    end
  end

  describe '#insert_at and #remove_at' do
    before { fill('a', 'c') }

    it 'insert in the middle, at the start and at the end' do
      list.insert_at('b', 1)
      list.insert_at('start', 0)
      list.insert_at('end', 4)
      expect(list.to_s).to eq('( start ) -> ( a ) -> ( b ) -> ( c ) -> ( end ) -> nil')
    end

    it 'remove from the middle and the start' do
      list.append('d')
      expect(list.remove_at(1).value).to eq('c')
      expect(list.remove_at(0).value).to eq('a')
      expect(list.to_s).to eq('( d ) -> nil')
    end

    it 'raise IndexError outside the list' do
      expect { list.insert_at('x', 5) }.to raise_error(IndexError)
      expect { list.remove_at(2) }.to raise_error(IndexError)
    end
  end
end
