scores = [10, 20, 30, 40, 50, 60]
target = 70

left = 0
right = len(scores) - 1

while left < right:
    total = scores[left] + scores[right]

    if total == target:
        print("Pair found:", scores[left], scores[right])
        break

    elif total < target:
        left += 1

    else:
        right -= 1



# Problem B
def remove_duplicates(ids):
    if len(ids) == 0:
        return []

    left = 0

    for right in range(1, len(ids)):
        if ids[right] != ids[left]:
            left += 1
            ids[left] = ids[right]

    return ids[:left + 1]


ids = [101, 101, 102, 103, 104, 105]

unique_ids = remove_duplicates(ids)
print(unique_ids)
print("Unique Learner IDs:", unique_ids)