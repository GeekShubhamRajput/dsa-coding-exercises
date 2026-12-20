## Graph: Remove Edge

# Write remove_edge(v1, v2).
# Remove the edge between v1 and v2, and return True. Both vertices stay in the graph. 
# If either vertex isn't in the graph, change nothing and return False.

class Graph:
  def __init__(self):
    self.adj_list = {}

  def print_graph(self):
    v_list = []
    for vertex in self.adj_list:
      v_list.append(vertex)
    v_list.sort()
    for v in v_list:
      print(v, ':', self.adj_list[v])

  def add_vertex(self, vertex):
    if vertex not in self.adj_list:
      self.adj_list[vertex] = []
      return True
    return False

  def add_edge(self, v1, v2):
    if v1 in self.adj_list and v2 in self.adj_list:
      self.adj_list[v1].append(v2)
      self.adj_list[v2].append(v1)
      return True
    return False

  def remove_edge(self, v1, v2):
    if v1 in self.adj_list and v2 in self.adj_list:
      try:
        self.adj_list[v1].remove(v2)
        self.adj_list[v2].remove(v1)
      except (KeyError, ValueError):
        pass
      return True
    return False
    
my_graph = Graph()
my_graph.add_vertex('A')
my_graph.add_vertex('B')
my_graph.add_vertex('C')

my_graph.add_edge('A','B')
my_graph.add_edge('B','C')
my_graph.add_edge('C','A')

print('Graph before remove_edge():')
my_graph.print_graph()

print(my_graph.remove_edge('A','C'))

print('Graph after remove_edge():')
my_graph.print_graph()

print(my_graph.remove_edge('A','Z'))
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
