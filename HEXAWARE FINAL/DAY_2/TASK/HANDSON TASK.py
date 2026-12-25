# 1. Create an Adjacency List
graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL Basics": ["Data Analytics"],
    "Machine Learning": [],
    "Data Analytics": []
}

print("Adjacency List:")
print(graph)

# 2. Print Connected Courses for Python Basics
print("Connected courses:", graph["Python Basics"])

# 3. Print All Vertices (Course Names)
print("All Vertices:")

for course in graph:
    print(course)

# 4. Create an Adjacency Matrix
vertices = list(graph.keys())

matrix = []

for course in vertices:
    row = []

    for connected_course in vertices:
        if connected_course in graph[course]:
            row.append(1)
        else:
            row.append(0)

    matrix.append(row)

print("Adjacency Matrix:")

for row in matrix:
    print(row)