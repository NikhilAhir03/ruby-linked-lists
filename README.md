# Linked Lists

A singly linked list written from scratch in Ruby for the
[Linked Lists project](https://www.theodinproject.com/lessons/ruby-linked-lists) in The Odin
Project's Ruby course.

```ruby
list = LinkedList.new
list.append('dog').append('cat').prepend('fish')
puts list   # ( fish ) -> ( dog ) -> ( cat ) -> nil
```

## Methods

| Method | What it does |
| --- | --- |
| `append(value)` / `prepend(value)` | Adds a node to the end / start |
| `size` | Number of nodes |
| `head` / `tail` | First / last node |
| `at(index)` | Node at an index, or `nil` |
| `pop` | Removes and returns the last node |
| `contains?(value)` | Whether a value is in the list |
| `find(value)` | Index of a value, or `nil` |
| `to_s` | `( value ) -> ( value ) -> nil` |
| `insert_at(value, index)` | Extra credit: inserts a node at an index |
| `remove_at(index)` | Extra credit: removes the node at an index |

`insert_at` and `remove_at` raise `IndexError` for an index outside the list.

## Run it

```bash
ruby main.rb
bundle install
bundle exec rspec
bundle exec rubocop
```

RSpec and RuboCop also run on GitHub Actions after every push.
