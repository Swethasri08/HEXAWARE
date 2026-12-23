from collections import deque

graph={
    "Python Basics":["Advance Python"], #Python basics connection to Advance python
    "Advance Python":["Machine Learning"],
    "SQL Basics":["Data Analytics"],
    "Machine Learning":[],
    "Data Analytics":[]
}

def bfs(graph,start):
    visited={start}
    queue=deque([start])
    while queue:
        node = queue.popleft()
        print(node)

        for neighbour in graph.get(node,[]):
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append(neighbour)

bfs(graph,"SQL Basics")