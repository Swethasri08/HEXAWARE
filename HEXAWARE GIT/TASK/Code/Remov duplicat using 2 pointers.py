def remove_duplicate(ids):
    left = 0

    for right in range(1, len(ids)):
        if ids[left] != ids[right]:
            left += 1
            ids[left] = ids[right]

    return ids[:left + 1]

ids = [101, 101, 102, 103, 104, 105]

print(remove_duplicate(ids))