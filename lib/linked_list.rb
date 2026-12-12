# frozen_string_literal: true

require_relative 'node'

# A singly linked list. Each node points to the next one and the list keeps a
# reference to the first node.
class LinkedList
  attr_reader :head

  def initialize
    @head = nil
  end

  def append(value)
    node = Node.new(value)
    if head.nil?
      @head = node
    else
      tail.next_node = node
    end
    self
  end

  def prepend(value)
    @head = Node.new(value, head)
    self
  end

  def size
    count = 0
    each_node { count += 1 }
    count
  end

  def tail
    node = head
    node = node.next_node while node&.next_node
    node
  end

  def at(index)
    return nil if index.negative?

    each_node.with_index { |node, position| return node if position == index }
    nil
  end

  def pop
    return nil if head.nil?
    return shift_head if head.next_node.nil?

    before_last = at(size - 2)
    last = before_last.next_node
    before_last.next_node = nil
    last
  end

  def contains?(value)
    !find(value).nil?
  end

  def find(value)
    each_node.with_index { |node, index| return index if node.value == value }
    nil
  end

  def insert_at(value, index)
    raise IndexError, "index #{index} is outside the list" if index.negative? || index > size
    return prepend(value) if index.zero?

    previous = at(index - 1)
    previous.next_node = Node.new(value, previous.next_node)
    self
  end

  def remove_at(index)
    raise IndexError, "index #{index} is outside the list" if index.negative? || index >= size
    return shift_head if index.zero?

    previous = at(index - 1)
    removed = previous.next_node
    previous.next_node = removed.next_node
    removed
  end

  def to_s
    parts = []
    each_node { |node| parts << "( #{node.value} )" }
    (parts + ['nil']).join(' -> ')
  end

  private

  def each_node
    return enum_for(:each_node) unless block_given?

    node = head
    while node
      yield node
      node = node.next_node
    end
  end

  def shift_head
    first = head
    @head = first.next_node
    first.next_node = nil
    first
  end
end
