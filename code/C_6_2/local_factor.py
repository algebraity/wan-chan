#!/usr/bin/env python3
"""Auxiliary D(F4) tensor and conversion of rank8 SAT witnesses to C6 rank11.

Coordinates: (1,theta,epsilon,epsilon*theta); theta^2=theta+1,
epsilon^2=0. No rank assumption or direct-sum conjecture is used.
"""
import json
import sys

sys.dont_write_bytecode = True
from encode import check_decomposition


def tensor():
    result = [[[0 for _ in range(4)] for _ in range(4)] for _ in range(4)]
    for i in range(4):
        for j in range(4):
            epsilon_power = i // 2 + j // 2
            if epsilon_power >= 2:
                continue
            theta_power = i % 2 + j % 2
            coordinates = [theta_power] if theta_power < 2 else [0, 1]
            for theta_coordinate in coordinates:
                result[i][j][2*epsilon_power + theta_coordinate] = 1
    return result


def lift(terms):
    check_decomposition(terms, 4, tensor())
    input_coordinates = [45, 54, 10, 40]
    output_coordinates = [20, 5, 45, 27]

    def change(mask, coordinates):
        result = 0
        for i, coordinate in enumerate(coordinates):
            if (mask >> i) & 1:
                result ^= coordinate
        return result

    lifted = [[change(a, input_coordinates), change(b, input_coordinates),
               change(c, output_coordinates)] for a, b, c in terms]
    lifted.extend([[63, 63, 42], [42, 42, 63], [21, 21, 63]])
    verified = check_decomposition(lifted)
    return {"summands": lifted, "verification": verified}


if __name__ == "__main__":
    # Verify the standard rank9 tensor-product construction in D(F4).
    dual = [(1, 3), (2, 2), (3, 2)]
    field = [(1, 3), (2, 1), (3, 2)]

    def outer(x, y):
        return sum((((x >> i) & 1) * ((y >> j) & 1)) << (2*i+j)
                   for i in range(2) for j in range(2))

    terms = [[outer(a, b), outer(a, b), outer(c, d)]
             for a, c in dual for b, d in field]
    print(json.dumps({"local_rank9": check_decomposition(terms, 4, tensor()),
                      "lifted_rank12": lift(terms)["verification"]}))
