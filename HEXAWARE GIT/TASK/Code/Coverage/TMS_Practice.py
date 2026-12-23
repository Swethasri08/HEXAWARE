learners = [
    {"id": 101, "name": "Amit", "score": 85},
    {"id": 102, "name": "Bhavi", "score": 72},
    {"id": 103, "name": "Ravi", "score": 90},
    {"id": 104, "name": "Neha", "score": 65},
    {"id": 105, "name": "Karan", "score": 85}
]

# 1. Search for learner ID 103 using Linear Search

for learner in learners:
    if learner["id"] == 103:
        print("Learner Found:", learner)
        break
else:
    print("Learner Not Found")


# 2. Sort learners by score in descending order

sorted_learners = sorted(
    learners,
    key=lambda x: x["score"],
    reverse=True
)

print("\nSorted Learners:")
for learner in sorted_learners:
    print(learner)


# 3. Find duplicate scores using a set

seen = set()
duplicates = set()

for learner in learners:
    score = learner["score"]

    if score in seen:
        duplicates.add(score)
    else:
        seen.add(score)

print("\nDuplicate Scores:", duplicates)


# 4. Calculate the average assessment score

total = 0

for learner in learners:
    total += learner["score"]

average = total / len(learners)

print("\nAverage Score:", average)