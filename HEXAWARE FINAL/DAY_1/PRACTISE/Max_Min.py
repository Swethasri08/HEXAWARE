def find_max(numbers, left, right):
    # Base case: only one element
    if left == right:
        return numbers[left]

    mid = (left + right) // 2

    # Find maximum in the left half
    left_max = find_max(numbers, left, mid)

    # Find maximum in the right half
    right_max = find_max(numbers, mid + 1, right)

    # Combine the results
    return max(left_max, right_max)


numbers = [12, 45, 7, 89, 23, 56]
result = find_max(numbers, 0, len(numbers) - 1)

print("Maximum element:", result)
