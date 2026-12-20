## Graph: Remove Vertex

# Write remove_vertex(vertex).
# Remove vertex and every edge connected to it, and return True. 
# If it isn't in the graph, change nothing and return False.

class Graph:
  def __init__(self):
    self.adj_list = {}

  def remove_vertex(self, vertex):
    if vertex in self.adj_list.keys():
      for other_vertex in self.adj_list[vertex]:
        self.adj_list[other_vertex].remove(vertex)
      del self.adj_list[vertex]
      return True
    return False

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
      except ValueError:
        pass
      return True
    return False

my_graph = Graph()
my_graph.add_vertex('A')
my_graph.add_vertex('B')
my_graph.add_vertex('C')
my_graph.add_vertex('D')

my_graph.add_edge('A','B')
my_graph.add_edge('A','C')
my_graph.add_edge('A','D')
my_graph.add_edge('B','D')
my_graph.add_edge('C','D')

print('Graph before remove_vertex():')
my_graph.print_graph()

print(my_graph.remove_vertex('D'))

print('Graph after remove_vertex():')
my_graph.print_graph()

print(my_graph.remove_vertex('Z'))
"""
  EXPECTED OUTPUT:
  ----------------
  Graph before remove_vertex():
  A : ['B', 'C', 'D']
  B : ['A', 'D']
  C : ['A', 'D']
  D : ['A', 'B', 'C']
  True
  Graph after remove_vertex():
  A : ['B', 'C']
  B : ['A']
  C : ['A']
  False
"""
