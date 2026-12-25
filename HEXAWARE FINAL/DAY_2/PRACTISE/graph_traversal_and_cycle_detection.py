from collections import deque

# 1. Create Course Prerequisite Graph

graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Data Structures"],
    "Data Structures": ["Machine Learning", "Data Analytics"],
    "Machine Learning": ["Deep Learning"],
    "Data Analytics": [],
    "Deep Learning": []
}
# 2. Breadth-First Search (BFS)

def bfs(graph, start):
    visited = set()
    queue = deque([start])

    visited.add(start)

    print("\nBFS Traversal:")

    while queue:
        current = queue.popleft()
        print(current, end=" -> ")

        for neighbour in graph[current]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append(neighbour)

    print("END")


# 3. Depth-First Search (DFS)

def dfs(graph, current, visited):
    visited.add(current)

    print(current, end=" -> ")

    for neighbour in graph[current]:
        if neighbour not in visited:
            dfs(graph, neighbour, visited)


# 4. Detect and Identify Circular Prerequisites

def find_cycle(graph):
    state = {}
    path = []
    position = {}

    def dfs_cycle(course):
        state[course] = 1
        position[course] = len(path)
        path.append(course)

        for neighbour in graph[course]:

            # Back edge: cycle found
            if state.get(neighbour, 0) == 1:
                start_index = position[neighbour]
                return path[start_index:] + [neighbour]

            # Visit an unvisited course
            if state.get(neighbour, 0) == 0:
                cycle = dfs_cycle(neighbour)

                if cycle:
                    return cycle

        path.pop()
        position.pop(course)
        state[course] = 2

        return None

    for course in graph:
        if state.get(course, 0) == 0:
            cycle = dfs_cycle(course)

            if cycle:
                return cycle

    return None


# 5. Run BFS

bfs(graph, "Python Basics")


# 6. Run DFS

print("\nDFS Traversal:")

visited = set()
dfs(graph, "Python Basics", visited)

print("END")


# 7. Check Original Graph for Cycles

print("\n===== ORIGINAL GRAPH CYCLE DETECTION =====")

cycle = find_cycle(graph)

if cycle:
    print("Circular prerequisite exists!")
    print("Courses involved:", cycle)
else:
    print("No circular prerequisite exists.")


# 8. Test with a Circular Prerequisite Graph

circular_graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Data Structures"],
    "Data Structures": ["Python Basics"],
    "Machine Learning": ["Deep Learning"],
    "Deep Learning": []
}

print("\n===== CIRCULAR GRAPH CYCLE DETECTION =====")

cycle = find_cycle(circular_graph)

if cycle:
    print("Circular prerequisite exists!")
    print("Courses involved in the cycle:")

    for course in cycle:
        print(course)


else:
    print("No circular prerequisite exists.")