# frozen_string_literal: true

require_relative 'node'

# A singly linked list. Each node points to the next one and the list keeps a
# reference to the first node.
class LinkedList
  def initialize
    @first = nil
  end

  def append(value)
    node = Node.new(value)
    if @first.nil?
      @first = node
    else
      last_node.next_node = node
    end
    self
  end

  def prepend(value)
    @first = Node.new(value, @first)
    self
  end

  def size
    each_node.count
  end

  def head
    @first&.value
  end

  def tail
    last_node&.value
  end

  def at(index)
    node_at(index)&.value
  end

  # Removes the first node and returns its value.
  def pop
    return nil if @first.nil?

    removed = @first
    @first = removed.next_node
    removed.value
  end

  def contains?(value)
    each_node.any? { |node| node.value == value }
  end

  def index(value)
    each_node.with_index { |node, position| return position if node.value == value }
    nil
  end

  def to_s
    return '' if @first.nil?

    "#{each_node.map { |node| "( #{node.value} )" }.join(' -> ')} -> nil"
  end

  def insert_at(index, *values)
    raise IndexError, "index #{index} is outside the list" if index.negative? || index > size

    values.reverse_each do |value|
      if index.zero?
        prepend(value)
      else
        previous = node_at(index - 1)
        previous.next_node = Node.new(value, previous.next_node)
      end
    end
    self
  end

  def remove_at(index)
    raise IndexError, "index #{index} is outside the list" if index.negative? || index >= size
    return pop if index.zero?

    previous = node_at(index - 1)
    removed = previous.next_node
    previous.next_node = removed.next_node
    removed.value
  end

  private

  def each_node
    return enum_for(:each_node) unless block_given?

    node = @first
    while node
      yield node
      node = node.next_node
    end
  end

  def last_node
    each_node.reduce(nil) { |_, node| node }
  end

  def node_at(index)
    return nil if index.negative?

    each_node.with_index { |node, position| return node if position == index }
    nil
  end
end
