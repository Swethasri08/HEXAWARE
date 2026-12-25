# HEXAWARE - PYTHON FOUNDATION TRAINING - DAY 2 HOMEWORK

# Assignment 1: Binary Search Tree
# Answer:
print("\nAssignment 1: Binary Search Tree")
class Node:
    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None

def insert(root, value):
    if root is None:
        return Node(value)
    if value < root.value:
        root.left = insert(root.left, value)
    elif value > root.value:
        root.right = insert(root.right, value)
    return root

def inorder(root):
    if root:
        inorder(root.left)
        print(root.value, end=" ")
        inorder(root.right)

def preorder(root):
    if root:
        print(root.value, end=" ")
        preorder(root.left)
        preorder(root.right)

def postorder(root):
    if root:
        postorder(root.left)
        postorder(root.right)
        print(root.value, end=" ")

def search(root, value):
    if root is None:
        return False
    if root.value == value:
        return True
    if value < root.value:
        return search(root.left, value)
    return search(root.right, value)

root = None
for value in [50, 30, 70, 20, 40, 60, 80]:
    root = insert(root, value)
print("Inorder:"); inorder(root)
print("\nPreorder:"); preorder(root)
print("\nPostorder:"); postorder(root)
print("\nSearch 60:", search(root, 60))

# Assignment 2: Hashing
# Answer:
print("\nAssignment 2: Hashing")
learner_ids = [101, 102, 103, 104, 102, 105, 103, 106]
seen = set()
duplicates = set()
for learner_id in learner_ids:
    if learner_id in seen:
        duplicates.add(learner_id)
    else:
        seen.add(learner_id)
print("Duplicate IDs:", sorted(duplicates))

learners = {
    101: "Arun", 102: "Priya", 103: "Kumar",
    104: "Divya", 105: "Rahul", 106: "Meena"
}
print("Learners:", learners)

key = 103
print("Search:", learners.get(key, "Not found"))

update_id = 102
if update_id in learners:
    learners[update_id] = "Priyanka"
    print("Updated name:", learners[update_id])
else:
    print("Learner not found")

learner_list = list(learners.items())
print("Dictionary lookup:", learners.get(key, "Not found"))
result = "Not found"
for learner_id, name in learner_list:
    if learner_id == key:
        result = name
        break
print("List lookup:", result)

# Assignment 3: Graphs - BFS and DFS (Part A: Adjacency List and Matrix)
# Answer:
print("\nAssignment 3: Graphs - BFS and DFS (Part A: Adjacency List and Matrix)")
from collections import deque

graph = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "Machine Learning": [],
    "SQL Basics": ["Data Analytics"],
    "Data Analytics": []
}

print("Adjacency list:")
for course, neighbours in graph.items():
    print(course, ":", neighbours)

courses = list(graph)
n = len(courses)
matrix = [[0] * n for _ in range(n)]
course_index = {course: i for i, course in enumerate(courses)}

for course in graph:
    for neighbour in graph[course]:
        i = course_index[course]
        j = course_index[neighbour]
        matrix[i][j] = 1

print("Adjacency matrix:")
for row in matrix:
    print(row)

# Assignment 3: Graphs - BFS and DFS (Part B: Traversal and Path)
# Answer:
print("\nAssignment 3: Graphs - BFS and DFS (Part B: Traversal and Path)")
def bfs(graph, start):
    if start not in graph:
        return []
    visited = {start}
    queue = deque([start])
    result = []
    while queue:
        node = queue.popleft()
        result.append(node)
        for neighbour in graph[node]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append(neighbour)
    return result

def dfs(graph, start):
    visited = set()
    result = []
    def visit(node):
        visited.add(node)
        result.append(node)
        for neighbour in graph[node]:
            if neighbour not in visited:
                visit(neighbour)
    if start in graph:
        visit(start)
    return result

def find_path(graph, start, end):
    if start not in graph or end not in graph:
        return None
    queue = deque([start])
    parent = {start: None}
    while queue:
        node = queue.popleft()
        if node == end:
            path = []
            while node is not None:
                path.append(node)
                node = parent[node]
            return path[::-1]
        for neighbour in graph[node]:
            if neighbour not in parent:
                parent[neighbour] = node
                queue.append(neighbour)
    return None

print("BFS:", bfs(graph, "Python Basics"))
print("DFS:", dfs(graph, "Python Basics"))
path = find_path(graph, "Python Basics", "Machine Learning")
print("Path:", " -> ".join(path) if path else "No path")

# Assignment 4: Two-Pointer Technique
# Answer:
print("\nAssignment 4: Two-Pointer Technique")
def two_sum(scores, target):
    left = 0
    right = len(scores) - 1
    while left < right:
        total = scores[left] + scores[right]
        if total == target:
            return left, right
        elif total < target:
            left += 1
        else:
            right -= 1
    return None

scores = [10, 20, 30, 40, 50, 60, 70]
target = 90
result = two_sum(scores, target)
if result is not None:
    i, j = result
    print("Scores:", scores[i], "and", scores[j])
    print("Indices:", i, "and", j)
    print("Positions:", i + 1, "and", j + 1)
else:
    print("No pair found")

# Assignment 5: Sliding Window Technique
# Answer:
print("\nAssignment 5: Sliding Window Technique")
def sliding_window(attendance, k):
    n = len(attendance)
    if k <= 0 or k > n:
        return None, [], None

    window_sum = sum(attendance[i] for i in range(k))
    max_sum = window_sum
    max_start = 0
    averages = [window_sum / k]

    for i in range(k, n):
        window_sum = window_sum - attendance[i - k] + attendance[i]
        averages.append(window_sum / k)
        if window_sum > max_sum:
            max_sum = window_sum
            max_start = i - k + 1

    return max_sum, averages, max_start

attendance = [80, 90, 70, 85, 95, 75, 100]
k = 3
max_sum, averages, start = sliding_window(attendance, k)
if max_sum is None:
    print("Invalid window size")
else:
    for i, avg in enumerate(averages):
        print(f"Days {i + 1}-{i + k}: {avg:.2f}%")
    print("Maximum total attendance:", max_sum)
    print(f"Maximum average: {max_sum / k:.2f}%")
    print("Best days:", start + 1, "to", start + k)
