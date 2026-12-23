# Maximum Attendance in Three Consecutive Days

def max_attendance(attendance, k):
    if k <= 0 or k > len(attendance):
        return None

    current_sum = sum(attendance[:k])
    max_sum = current_sum

    for i in range(k, len(attendance)):
        current_sum += attendance[i]
        current_sum -= attendance[i - k]

        max_sum = max(max_sum, current_sum)

    return max_sum


attendance = [20, 30, 40, 50, 60, 25]
k = 3

print("Maximum Attendance:", max_attendance(attendance, k))