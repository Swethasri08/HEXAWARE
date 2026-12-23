learners = {
    101:"Swe",
    102:"Nova",
    103:"Theon"
}
print(learners)
print(learners.get(102))
learners[102]="Bubblo"
print(learners)
ids = [101,102,102,104]
seen = set()
for i in ids:
    if i in seen:
        print("Duplicat:",i)
    else:
        seen.add(i)
