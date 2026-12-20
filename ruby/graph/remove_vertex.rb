## Graph: Remove Vertex

# Write remove_vertex(vertex).
# Remove vertex and every edge connected to it, and return True. 
# If it isn't in the graph, change nothing and return False.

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

  def remove_vertex(vertex)
    adj_list.each do |key, value|
      if value.include?(vertex)
        adj_list[key].delete(vertex) 
      end
    end
    adj_list.delete(vertex)
  end
end
    
my_graph = Graph.new
my_graph.add_vertex('A')
my_graph.add_vertex('B')
my_graph.add_vertex('C')
my_graph.add_vertex('D')

my_graph.add_edge('A','B')
my_graph.add_edge('A','C')
my_graph.add_edge('A','D')
my_graph.add_edge('B','D')
my_graph.add_edge('C','D')

puts('Graph before remove_vertex():')
my_graph.print_graph

my_graph.remove_vertex('D')

puts('Graph after remove_vertex():')
my_graph.print_graph

my_graph.remove_vertex('Z')
"""
  EXPECTED OUTPUT:
  ----------------
  Graph before remove_vertex():
  A : ['B', 'C', 'D']
  B : ['A', 'D']
  C : ['A', 'D']
  D : ['A', 'B', 'C']
  Graph after remove_vertex():
  A : ['B', 'C']
  B : ['A']
  C : ['A']
"""
