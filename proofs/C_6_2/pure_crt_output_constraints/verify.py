#!/usr/bin/env python3
S = [5,10,15,17,20,21,27,30,34,39,40,42,45,51,54,57,60,63]

def reverse(mask):
    return sum(((mask >> i) & 1) << ((-i) % 6) for i in range(6))

for i in range(6):
    for j in range(6):
        for k in range(6):
            assert ((i+j)%6 == k) == (((-k)%6+j)%6 == (-i)%6)
assert all(reverse(reverse(mask)) == mask for mask in range(64))
assert sorted(reverse(mask) for mask in S) == S
print('Verified216cyclicslotidentities,64reversalinvolutions,and18allowedmaskreversals.')
print([(mask,reverse(mask)) for mask in S])
