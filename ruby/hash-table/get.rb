## HT: Get

# Implement the get_item method for the HashTable class that 
# retrieves the value associated with a given key from the hash table.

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
end

my_hash_table = HashTable.new

my_hash_table.set_item('bolts', 1400)
my_hash_table.set_item('washers', 50)

puts("Bolts: #{my_hash_table.get_item('bolts').inspect}")
puts("Washers: #{my_hash_table.get_item('washers').inspect}")
puts("Lumber: #{my_hash_table.get_item('lumber').inspect}")
"""
  EXPECTED OUTPUT:
  ----------------
  Bolts: 1400
  Washers: 50
  Lumber: None
"""
