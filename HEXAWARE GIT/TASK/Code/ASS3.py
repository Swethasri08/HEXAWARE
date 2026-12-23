def find_max(arr, n):
    if n == 1:
        return arr[0]

    return max(arr[n-1], find_max(arr, n-1))

arr = [10, 25, 5, 40, 15]
print(find_max(arr, len(arr)))