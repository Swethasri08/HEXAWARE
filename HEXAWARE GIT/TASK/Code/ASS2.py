activities = [(1,3), (2,5), (4,6), (6,8), (5,9)]
last_end = 0
count = 0

for start, end in activities:
    if start >= last_end:
        print(start, end)
        last_end = end
        count += 1

print("Maximum activities:", count)