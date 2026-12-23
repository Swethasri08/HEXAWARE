import time

# Dictionary
learners = {
    101: "Swetha",
    102: "Anu"
}

print(learners.get(102))

# Set
enrolled_id = {101, 102, 103}
enrolled_id.add(104)

print(enrolled_id)
print(104 in enrolled_id)

# Dictionary lookup time
learner_dict = {i: f"Learner-{i}" for i in range(10000)}

start = time.perf_counter()

learner_dict.get(9999)

end = time.perf_counter()

print("Lookup time:", end - start)