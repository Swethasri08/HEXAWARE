def hash_function(key,size):
    return key%size
print(hash_function(101,10))
print(hash_function(112,10))

class HashTable:
    def __init__(self, size):
        self.size = size
        self.table = [[] for _ in range(size)]

    def hash_function(self, key):
        return key % self.size

    def insert(self, key, value):
        index = self.hash_function(key)
        self.table[index].append((key, value))

    def search(self, key):
        index = self.hash_function(key)

        for sorted_key, value in self.table[index]:
            if sorted_key == key:
                return value

        return None


ht = HashTable(10)

ht.insert(101, "Python")
ht.insert(112, "Java")
ht.insert(103, "Cloud")
ht.insert(104, "AI")
ht.insert(105, "SQL")

print(ht.search(101))
print(ht.search(112))
print(ht.search(103))
print(ht.search(110))