#!/usr/bin/env python3
"""Eight-label abstraction of normalized nonzero first factors.

Finite support/capacity proofs and the exact Boolean extension must close
before approval; the default remains unapproved. The concrete closure is in
lean/P_6_3/factor_class_capacity/Complete.lean.
"""
from itertools import combinations, product
import json
import sys
sys.dont_write_bytecode = True
from constraints import ROOT, inputs, packet

EVALUATION_WORDS = (1, 243, 364, 455)
COLOR_SOURCE = "proofs/P_6_3/factor_compatibility_rank_15/color_certificate.json"


def projective_words():
    return sorted(sum(value * 3 ** i for i, value in enumerate(row))
        for high in range(6) for lower in product(range(3), repeat=high)
        for row in [lower + (1,) + (0,) * (5 - high)])


def classes():
    color = json.loads((ROOT / COLOR_SOURCE).read_text())
    table = {int(word): value for word, value in color["color_table"].items()}
    words = projective_words()
    if (len(words) != 364 or len(set(words)) != 364 or
        set(table) != set(words) - set(EVALUATION_WORDS) or
        any(type(value) is not int or value not in range(4) for value in table.values())):
        raise ValueError("color table does not cover the actual normalized nonzero rows")
    return {word: 4 + EVALUATION_WORDS.index(word) if word in EVALUATION_WORDS
            else table[word] for word in words}


def factor_class_capacity_packet(starting_variables, artifacts=(), *, approved=False):
    extra, (first, _, _) = inputs(starting_variables)
    labels = [[extra.new() for _ in range(8)] for _ in range(14)]
    for row in labels:
        extra.add(*row)
        for left, right in combinations(row, 2):
            extra.add(-left, -right)
    for word, label in classes().items():
        digits = [(word // 3 ** i) % 3 for i in range(6)]
        for s in range(14):
            extra.add(*(-first[s][i][digits[i]] for i in range(6)), labels[s][label])
    for label in range(4):
        for pair in combinations(range(14), 2):
            extra.add(*(-labels[s][label] for s in pair))
    for label in range(4, 8):
        for triple in combinations(range(14), 3):
            extra.add(*(-labels[s][label] for s in triple))
    assert extra.variables == starting_variables + 112
    assert len(extra.clauses) == 7322
    return packet("first_factor_four_colors_four_evaluations_capacity", extra,
                  starting_variables, artifacts, approved)
