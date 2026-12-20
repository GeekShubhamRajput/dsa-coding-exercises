## Graph: Add Edge

# Write add_edge(v1, v2).
# Connect v1 and v2, and return True. If either vertex isn't in the graph,
# change nothing and return False.

class Graph:
  def __init__(self):
    self.adj_list = {}

  def add_edge(self, v1, v2):      
    if v1 in self.adj_list.keys() and v2 in self.adj_list.keys():
      self.adj_list[v1].append(v2)
      self.adj_list[v2].append(v1)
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

my_graph = Graph()
my_graph.add_vertex('A')
my_graph.add_vertex('B')
my_graph.add_vertex('C')
print(my_graph.add_edge('A', 'B'))
print(my_graph.add_edge('A', 'C'))
print(my_graph.add_edge('A', 'Z'))
my_graph.print_graph()
"""
  EXPECTED OUTPUT:
  ----------------
  True
  True
  False
  A : ['B', 'C']
  B : ['A']
  C : ['A']
"""
