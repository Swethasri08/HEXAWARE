#Find duplicate in list using brute force
numbers = [2, 6, 4, 4, 4]
duplicates = set()   

for i in range(len(numbers)):
    for j in range(i+1, len(numbers)):
        if numbers[i] == numbers[j]:
            duplicates.add(numbers[i])

print(duplicates)  
