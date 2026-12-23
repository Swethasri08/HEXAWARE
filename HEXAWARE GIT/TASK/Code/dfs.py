graph={
    "Python Basics":["Advance Python"], #Python basics connection to Advance python
    "Advance Python":["Machine Learning"],
    "SQL Basics":["Data Analytics"],
    "Machine Learning":[],
    "Data Analytics":[]
}

def dfs(graph,node,visited=None):
    if visited is None:
        visited=set()

    if node in visited:
        return

    visited.add(node)
    print(node)

    for neighbor in graph.get(node,[]):
        dfs(graph,neighbor,visited)


dfs(graph,"Python Basics")