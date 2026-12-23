def find_pair(scores, target):
    left = 0
    right = len(scores) - 1

    while left < right:
        total = scores[left] + scores[right]

        if total == target:
            return True
        elif total < target:
            left += 1
        else:
            right -= 1

    return False

scores = [10, 20, 30, 40, 50, 60]

print(find_pair(scores, 70))