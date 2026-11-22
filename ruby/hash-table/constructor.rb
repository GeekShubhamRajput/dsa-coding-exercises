## HT: Constructor

# Create a HashTable class that represents a hash table data structure with 
# a fixed-size array implementation.

class HashTable
  attr_accessor :data_map

  def initialize(size=7)
    @data_map = Array.new(size)
  end

  def hash(key)
    my_hash = 0
    key.each_char do |letter|
      my_hash = (my_hash + letter.ord * 23) % data_map.length
    end
    my_hash
  end

  def print_table
    data_map.each_with_index do |val, index|
      puts "#{index} : #{val.inspect}"
    end
  end
end

my_hash_table = HashTable.new

my_hash_table.print_table

"""
  EXPECTED OUTPUT:
  ----------------
  0 :  None
  1 :  None
  2 :  None
  3 :  None
  4 :  None
  5 :  None
  6 :  None
"""
