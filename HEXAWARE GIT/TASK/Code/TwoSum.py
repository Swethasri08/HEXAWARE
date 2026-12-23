def two_sum(scores, target):
    left = 0
    right = len(scores) - 1

    while left < right:
        total = scores[left] + scores[right]
        if total == target:
            return left, right
        elif total < target:
            left += 1
        else:
            right -= 1
    return -1


scores = [20, 30, 40, 50, 60, 70]
print(two_sum(scores, 100))
