## Graph: Add Edge

# Write add_edge(v1, v2).
# Connect v1 and v2, and return True. If either vertex isn't in the graph, 
# change nothing and return False.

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
end

my_graph = Graph.new
my_graph.add_vertex('A')
my_graph.add_vertex('B')
my_graph.add_vertex('C')
my_graph.add_edge('A', 'B')
my_graph.add_edge('A', 'C')
my_graph.add_edge('A', 'Z')
my_graph.print_graph
"""
  EXPECTED OUTPUT:
  ----------------
  A : ['B', 'C']
  B : ['A']
  C : ['A']
"""
