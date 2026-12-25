# HEXAWARE - DAY 1 HOMEWORK

# Question 1: Search Learners by Course Using Linear Search
# Answer:
def search_by_course(learners, course_name):
    result = []
    for i in range(len(learners)):
        if learners[i]['course'] == course_name:
            result.append(learners[i])
    return result

learners = [
    {'id': 101, 'name': 'Amit', 'course': 'Python'},
    {'id': 102, 'name': 'Neha', 'course': 'Java'},
    {'id': 103, 'name': 'Raj', 'course': 'Python'},
    {'id': 104, 'name': 'Priya', 'course': 'SQL'},
    {'id': 105, 'name': 'Karan', 'course': 'Python'}
]
course_name = 'Python'
result = search_by_course(learners, course_name)
print(result)

# Question 2: Sort Learners by Score Using Insertion Sort
# Answer:
def sort_by_score(learners):
    arr = learners.copy()
    n = len(arr)
    for i in range(1, n):
        j = i - 1
        key = arr[i]
        while j >= 0 and arr[j]['score'] < key['score']:
            arr[j + 1] = arr[j]
            j = j - 1
        arr[j + 1] = key
    return arr

learners = [
    {'id': 101, 'name': 'Amit', 'score': 75},
    {'id': 102, 'name': 'Neha', 'score': 92},
    {'id': 103, 'name': 'Raj', 'score': 68},
    {'id': 104, 'name': 'Priya', 'score': 85},
    {'id': 105, 'name': 'Karan', 'score': 92}
]
result = sort_by_score(learners)
print(result)

# Question 3: Find Duplicate Course Enrollments Using Sets
# Answer:
def find_duplicate_enrollments(enrollments):
    seen = set()
    duplicates = set()
    for i in range(len(enrollments)):
        if enrollments[i] in seen:
            duplicates.add(enrollments[i])
        else:
            seen.add(enrollments[i])
    return duplicates

enrollments = [
    (101, 'Python'),
    (102, 'Java'),
    (103, 'Python'),
    (101, 'Python'),
    (104, 'SQL'),
    (102, 'Java'),
    (105, 'Python')
]
result = find_duplicate_enrollments(enrollments)
print(result)

# Question 4: Calculate Attendance Percentage for Each Learner
# Answer:
def calculate_attendance_percentage(attendance):
    result = []
    for i in range(len(attendance)):
        name = attendance[i]['name']
        attended = attendance[i]['attended']
        total = attendance[i]['total']
        if total == 0:
            percentage = 0
        else:
            percentage = (attended / total) * 100
        result.append({'name': name, 'percentage': percentage})
    return result

attendance = [
    {'name': 'Amit', 'attended': 18, 'total': 20},
    {'name': 'Neha', 'attended': 15, 'total': 20},
    {'name': 'Raj', 'attended': 20, 'total': 20},
    {'name': 'Priya', 'attended': 12, 'total': 20}
]
result = calculate_attendance_percentage(attendance)
print(result)

# Question 5: Find the Top Two Scoring Learners Without Sorting
# Answer:
def find_top_two(learners):
    first = None
    second = None
    for i in range(len(learners)):
        if first is None or learners[i]['score'] > first['score']:
            second = first
            first = learners[i]
        elif second is None or learners[i]['score'] > second['score']:
            second = learners[i]
    result = []
    if first is not None:
        result.append(first)
    if second is not None:
        result.append(second)
    return result

learners = [
    {'id': 101, 'name': 'Amit', 'score': 75},
    {'id': 102, 'name': 'Neha', 'score': 92},
    {'id': 103, 'name': 'Raj', 'score': 68},
    {'id': 104, 'name': 'Priya', 'score': 85},
    {'id': 105, 'name': 'Karan', 'score': 88}
]
result = find_top_two(learners)
print(result)
