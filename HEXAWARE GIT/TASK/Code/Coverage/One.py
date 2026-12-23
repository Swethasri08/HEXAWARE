#Brute forcce to get target number
numbers= [1,4,2,3,6]
target = 5
for i in range(len(numbers)):
    for j in range (i+1, len(numbers)):
        if numbers[i]+numbers[j]==target:
            print(numbers[i], numbers[j])

