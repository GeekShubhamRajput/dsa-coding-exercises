## HT: Keys

# Implement the keys method for the HashTable class that returns 
# a list of all the keys present in the hash table.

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

  def get_item(key)
    index = hash(key)
    unless data_map[index].nil?
      data_map[index].each do |item|
        return item[1] if item[0] == key
      end
    end
  end

  def keys
    data_map.compact.flatten(1).map(&:first)
  end
end

my_hash_table = HashTable.new

my_hash_table.set_item('bolts', 1400)
my_hash_table.set_item('washers', 50)
my_hash_table.set_item('lumber', 70)

p(my_hash_table.keys)
"""
  EXPECTED OUTPUT:
  ----------------
  ['bolts', 'washers', 'lumber']
"""
