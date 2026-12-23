#bubble sort
scores = [75,90,60,85,95,82,76]
expected_result = [75, 60, 76, 82, 85, 90, 95]
def bubble_sort(arr):
    n = len(arr)
    for i in range (n):
        swapped = False
        for j in range(0, n-i-1):
            if arr[j]>arr[j+1]:
                arr[j],arr[j+1] = arr[j+1], arr[j]
                swapped = True
        if not swapped:
            break
    return arr 
numbers = bubble_sort(scores)
print("Sorted array:", numbers)

#selection sort 
def selection_sort(arr):
    n = len(arr)

    for i in range(n):
        min_index = i

        for j in range(i+1, n):
            if arr[j] < arr[min_index]:
                min_index = j

        arr[i], arr[min_index] = arr[min_index], arr[i]

    return arr

numbers = [8, 3, 1, 7, 4]

print("Selection Sorted:", selection_sort(numbers))

#inserrtion sort
def insertion_sort(arr):
    for i in range(1, len(arr)):
        key = arr[i]
        j = i - 1

        while j >= 0 and arr[j] > key:
            arr[j+1] = arr[j]
            j -= 1

        arr[j+1] = key

    return arr

numbers = [8, 3, 1, 7, 4]

print("Insertion Sorted:", insertion_sort(numbers))

