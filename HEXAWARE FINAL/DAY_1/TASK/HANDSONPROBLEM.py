# Problem 1
def search_learner(learners, learner_id):
    for learner in learners:
        if learner["id"] == learner_id:
            return learner

    return None


learners = [
    {"id": 101, "name": "Amit", "course": "Python"},
    {"id": 102, "name": "Neha", "course": "Java"},
    {"id": 103, "name": "Raj", "course": "Python"},
    {"id": 104, "name": "Priya", "course": "SQL"}
]

print(search_learner(learners, 103))
print(search_learner(learners, 105))


# Problem 2
def sort_learners(learners):
    n = len(learners)

    for i in range(n):
        for j in range(n - i - 1):
            if learners[j]["score"] < learners[j + 1]["score"]:
                learners[j], learners[j + 1] = learners[j + 1], learners[j]

    return learners


learners = [
    {"id": 101, "name": "Amit", "score": 75},
    {"id": 102, "name": "Neha", "score": 92},
    {"id": 103, "name": "Raj", "score": 68},
    {"id": 104, "name": "Priya", "score": 85}
]

result = sort_learners(learners)

for learner in result:
    print(learner)


# Problem 3
def find_duplicate_enrollments(enrollments):
    seen = set()
    duplicate_set = set()
    duplicates = []

    for enrollment in enrollments:
        if enrollment in seen:
            if enrollment not in duplicate_set:
                duplicates.append(enrollment)
                duplicate_set.add(enrollment)
        else:
            seen.add(enrollment)

    return duplicates


enrollments = [
    (101, "Python"),
    (102, "Java"),
    (103, "Python"),
    (101, "Python"),
    (104, "SQL"),
    (102, "Java")
]

print(find_duplicate_enrollments(enrollments))

# Problem 4
def running_attendance(attendance):
    total = 0
    result = []

    for count in attendance:
        total = total + count
        result.append(total)

    return result


daily_attendance = [20, 18, 22, 19, 21]

print(running_attendance(daily_attendance))