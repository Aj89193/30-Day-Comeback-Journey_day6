#usiong sorting
#space- O(n)
#time -O(nlogn)

def is_anagram_sorting(s,t):
    if len(s) != len(t):
        return False
    return sorted(s)==sorted(t)


# using hash map
#time - O(n)
#space -O(n)
def is_anagram_hashmap(s,t):
    if len(s) != len(t):
        return False
    count=set(s)
    for char in count:
        if s.count(char) != t.count(char):
            return False
    return True





# Test
print(is_anagram_sorting("anagram", "nagaram"))  # True
print(is_anagram_hashmap("rat", "car"))          # False
print(is_anagram_hashmap("listen", "silent"))    # True