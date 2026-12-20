## Graph: Remove Edge

# Write remove_edge(v1, v2).
# Remove the edge between v1 and v2, and return True. Both vertices stay in the graph. 
# If either vertex isn't in the graph, change nothing and return False.

class Graph
  attr_accessor :adj_list

  def initialize
    @adj_list = {}
  end

  def add_vertex(vertex)
    unless adj_list.keys.include?(vertex)
      adj_list[vertex] = []
    end
  end

  def print_graph
    adj_list.each do |key, val|
      puts("#{key} : #{val}")
    end
  end

  def add_edge(v1, v2)
    if adj_list.keys.include?(v1) && adj_list.keys.include?(v2)
      adj_list[v1].append(v2) 
      adj_list[v2].append(v1)
    end
  end

  def remove_edge(v1, v2)
    if adj_list.include?(v1) && adj_list.include?(v2)
      adj_list[v1].delete(v2)
      adj_list[v2].delete(v1)
      return true
    end
    false
  end
end
    
my_graph = Graph.new
my_graph.add_vertex('A')
my_graph.add_vertex('B')
my_graph.add_vertex('C')

my_graph.add_edge('A','B')
my_graph.add_edge('B','C')
my_graph.add_edge('C','A')

puts('Graph before remove_edge:')
my_graph.print_graph

my_graph.remove_edge('A','C')

puts 'Graph after remove_edge():'
my_graph.print_graph()

my_graph.remove_edge('A','Z')
"""
  EXPECTED OUTPUT:
  ----------------
  Graph before remove_edge():
  A : ['B', 'C']
  B : ['A', 'C']
  C : ['B', 'A']
  True
  Graph after remove_edge():
  A : ['B']
  B : ['A', 'C']
  C : ['B']
  False
"""
