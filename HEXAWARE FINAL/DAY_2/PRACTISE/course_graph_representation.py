# 1. Create a dictionary for learners
learners = {
    101: "Arun",
    102: "Bala",
    103: "Kumar",
    104: "Priya"
}

print(learners)

# 2. Search by learner ID
learner_id = 102

if learner_id in learners:
    print("Learner found:", learners[learner_id])
else:
    print("Learner not found")

# 3. Update a learner's name
learner_id = 103

if learner_id in learners:
    learners[learner_id] = "Karthik"
    print("Name updated successfully")
else:
    print("Learner not found")

print(learners)

# 4. Use a set to identify duplicate learner IDs
learner_ids = [101, 102, 103, 102, 104, 101, 105]

seen = set()
duplicates = set()

for learner_id in learner_ids:
    if learner_id in seen:
        duplicates.add(learner_id)
    else:
        seen.add(learner_id)

print("Unique learner IDs:", seen)
print("Duplicate learner IDs:", duplicates)