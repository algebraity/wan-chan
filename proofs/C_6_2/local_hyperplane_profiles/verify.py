#!/usr/bin/env python3
from itertools import product

EXPECTED = [
    [0,2,1,2,0,1,0,1], [0,1,2,2,0,0,1,1], [0,2,2,1,0,1,1,0],
    [0,1,1,1,1,1,1,1], [0,2,1,2,1,0,1,0], [0,1,2,2,1,1,0,0],
    [0,2,2,1,1,0,0,1],
]
RHO = [0,4,4,4,2,4,4,4]
solutions = []
tested = 0
for lower in product(range(3), repeat=3):
    for upper in product(range(2), repeat=4):
        tested += 1
        n = [0,*lower,*upper]
        if sum(n) > 7:
            continue
        weights = [sum(n[h] * ((a & h).bit_count()%2) for h in range(8)) for a in range(8)]
        if all(weights[a] >= RHO[a] for a in range(8)):
            solutions.append(n)
assert tested == 432
assert sorted(solutions) == sorted(EXPECTED)
print('All432boundedcounttupleschecked: exactlysevenfirst-formprofiles.')
