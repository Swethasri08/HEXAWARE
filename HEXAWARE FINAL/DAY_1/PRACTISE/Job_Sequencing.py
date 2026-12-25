jobs = [
    ("A", 2, 100),
    ("B", 1, 19),
    ("C", 2, 27),
    ("D", 1, 25),
    ("E", 3, 15)
]

# Sort jobs by profit in descending order
jobs.sort(key=lambda job: job[2], reverse=True)

max_deadline = max(job[1] for job in jobs)
slots = [None] * (max_deadline + 1)

total_profit = 0

for job_id, deadline, profit in jobs:
    # Find the latest free slot on or before the deadline
    for slot in range(deadline, 0, -1):
        if slots[slot] is None:
            slots[slot] = job_id
            total_profit += profit
            break

print("Scheduled jobs:", [job for job in slots[1:] if job is not None])
print("Maximum profit:", total_profit)
