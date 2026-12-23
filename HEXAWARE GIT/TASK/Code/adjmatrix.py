# 1. Adjacency List

graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}

print("Adjacency List:", graph)

# 2. Connected courses
print("Connected Courses:", graph["Python Basics"])

# 3. Print all vertices
print("Vertices:", list(graph.keys()))

# 4. Adjacency Matrix
graph_matrix = [
    [0, 1, 0, 0, 0],
    [0, 0, 0, 1, 0],
    [0, 0, 0, 0, 1],
    [0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0]
]

print("Adjacency Matrix:")

for row in graph_matrix:
    print(row)