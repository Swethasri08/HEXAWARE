# Challenge 1: Course Prerequisite Path Finder
from collections import deque

courses = {
    "Python Basics": ["Advanced Python"],
    "Advanced Python": ["Machine Learning"],
    "SQL": ["Data Analytics"],
    "Machine Learning": []
}


def find_path(graph, start, target):
    queue = deque([(start, [start])])
    visited = set()

    while queue:
        current, path = queue.popleft()

        if current == target:
            return path

        if current not in visited:
            visited.add(current)

            for neighbour in graph.get(current, []):
                if neighbour not in visited:
                    queue.append((neighbour, path + [neighbour]))

    return None


result = find_path(courses, "Python Basics", "Machine Learning")

print("Path:", result)

# Challenge 2: Duplicate Learner Detection
learner_ids = [101, 102, 103, 101, 104, 102, 105]

seen = set()
duplicates = set()

for learner_id in learner_ids:
    if learner_id in seen:
        duplicates.add(learner_id)
    else:
        seen.add(learner_id)

print("Duplicate learner IDs:", sorted(duplicates))