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
puts "size: #{list.size}, head: #{list.head.value}, tail: #{list.tail.value}"
puts "index of parrot: #{list.find('parrot')}, contains fish? #{list.contains?('fish')}"
list.insert_at('fish', 2)
list.remove_at(0)
puts list
