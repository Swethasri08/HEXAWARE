attendance = [1, 1, 0, 1, 1, 1, 0, 1]

left = 0
max_streak = 0

for right in range(len(attendance)):

    if attendance[right] == 0:
        left = right + 1

    current_streak = right - left + 1

    if current_streak > max_streak:
        max_streak = current_streak

print("Longest attendance streak:", max_streak)

scores = [70, 80, 90, 60, 85, 95]

k = 3

window_sum = 0

# Calculate first window
for i in range(k):
    window_sum += scores[i]

print("Rolling averages:")

print(window_sum / k)

# Slide the window
for i in range(k, len(scores)):

    window_sum += scores[i]
    window_sum -= scores[i - k]

    print(window_sum / k)

    

def max_three_day_attendance(attendance):
    if len(attendance) < 3:
        return "Not enough data"

    window_sum = sum(attendance[:3])
    max_sum = window_sum

    for right in range(3, len(attendance)):
        window_sum += attendance[right]
        window_sum -= attendance[right - 3]

        max_sum = max(max_sum, window_sum)

    return max_sum


attendance = [20, 18, 22, 19, 21, 25, 23]

result = max_three_day_attendance(attendance)

print("Maximum three-day attendance:", result)