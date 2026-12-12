# frozen_string_literal: true

require_relative 'lib/linked_list'

list = LinkedList.new

list.append('dog')
list.append('cat')
list.append('parrot')
list.append('hamster')
list.append('snake')
list.append('turtle')

puts list
puts "size: #{list.size}, head: #{list.head}, tail: #{list.tail}"
puts "index of parrot: #{list.index('parrot')}, contains fish? #{list.contains?('fish')}"
list.insert_at(2, 'fish', 'frog')
puts list
puts "popped #{list.pop}, removed #{list.remove_at(1)}"
puts list
