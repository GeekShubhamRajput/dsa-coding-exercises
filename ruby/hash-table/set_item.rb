## HT: Set
# Implement the set_item method for the HashTable class that inserts a key-value pair
# into the hash table.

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

  def set_item(key, value)
    index = hash(key)
    
    data_map[index] = [] if data_map[index].nil?
    data_map[index].append([key, value])
  end
end

my_hash_table = HashTable.new

my_hash_table.set_item('bolts', 1400)
my_hash_table.set_item('washers', 50)
my_hash_table.set_item('lumber', 70)

my_hash_table.print_table
"""
  EXPECTED OUTPUT:
  ----------------
  0 :  None
  1 :  None
  2 :  None
  3 :  None
  4 :  [['bolts', 1400], ['washers', 50]]
  5 :  None
  6 :  [['lumber', 70]]
"""
