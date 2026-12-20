## Graph: Add Vertex

# Write add_vertex(vertex).
# Add vertex to the graph with no edges yet, and return True. 
# If it's already in the graph, change nothing and return False.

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
end

my_graph = Graph.new
my_graph.add_vertex('A')
my_graph.add_vertex('B')
my_graph.add_vertex('A')
my_graph.print_graph
"""
  EXPECTED OUTPUT:
  ----------------
  A : []
  B : []
"""
