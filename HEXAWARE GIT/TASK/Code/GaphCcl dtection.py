from collections import deque

# 1. Course prerequisite graph
graph = {
    "Python Basics": ["Advanced Python", "SQL Basics"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}

# 2. BFS
def bfs(graph, start):
    visited = set()
    queue = deque([start])

    while queue:
        node = queue.popleft()

        if node not in visited:
            print(node)
            visited.add(node)
            queue.extend(graph[node])

# 3. DFS
def dfs(graph, node, visited):
    if node not in visited:
        print(node)
        visited.add(node)

        for neighbour in graph[node]:
            dfs(graph, neighbour, visited)

# 4. Cycle detection
def has_cycle(graph):
    visited = set()
    path = set()

    def check(node):
        if node in path:
            return True

        if node in visited:
            return False

        visited.add(node)
        path.add(node)

        for neighbour in graph[node]:
            if check(neighbour):
                return True

        path.remove(node)
        return False

    for node in graph:
        if check(node):
            return True

    return False

# Function calls
print("BFS Traversal:")
bfs(graph, "Python Basics")

print("DFS Traversal:")
dfs(graph, "Python Basics", set())

print("Cycle exists:", has_cycle(graph))