# Linked Lists

A singly linked list written from scratch in Ruby for the
[Linked Lists project](https://www.theodinproject.com/lessons/ruby-linked-lists) in The Odin
Project's Ruby course.

```ruby
list = LinkedList.new
list.append('dog').append('cat').prepend('fish')
puts list                  # ( fish ) -> ( dog ) -> ( cat ) -> nil
list.insert_at(1, 10, 11)  # ( fish ) -> ( 10 ) -> ( 11 ) -> ( dog ) -> ( cat ) -> nil
```

## Methods

| Method | What it does |
| --- | --- |
| `append(value)` / `prepend(value)` | Adds a node to the end / start |
| `size` | Number of nodes |
| `head` / `tail` | Value of the first / last node, or `nil` if the list is empty |
| `at(index)` | Value of the node at an index, or `nil` |
| `pop` | Removes the head node and returns its value |
| `contains?(value)` | Whether a value is in the list |
| `index(value)` | Index of the first node with that value, or `nil` |
| `to_s` | `( value ) -> ( value ) -> nil`, or an empty string for an empty list |
| `insert_at(index, *values)` | Extra credit: inserts new nodes with the values at an index |
| `remove_at(index)` | Extra credit: removes the node at an index and returns its value |

`insert_at` and `remove_at` raise `IndexError` for an index out of bounds.

## Run it

```bash
ruby main.rb
bundle install
bundle exec rspec
bundle exec rubocop
```

RSpec and RuboCop also run on GitHub Actions after every push.
