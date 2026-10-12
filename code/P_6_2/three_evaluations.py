#!/usr/bin/env python3
"""Three-evaluation normalization at0,infinity,1; default unapproved."""
import sys
sys.dont_write_bytecode = True
from constraints import inputs,packet

SELECTED_WORDS=(1,32,63)


def three_evaluation_packet(starting_variables,artifacts=(),*,approved=False):
    extra,(first,second,output)=inputs(starting_variables)
    for s,word in enumerate(SELECTED_WORDS):
        for family in (first,second):
            for i,var in enumerate(family[s]):
                extra.add(var if word>>i&1 else -var)
    for s in range(16):
        extra.add(output[s][0] if s==0 else -output[s][0])
        extra.add(output[s][10] if s==1 else -output[s][10])
        extra.parity(output[s][1:10],int(s<3))
    for family in (first,second):
        for word in family:extra.add(*word)
    assert extra.variables==starting_variables+112
    assert len(extra.clauses)==580
    return packet('three_evaluation_product_shape',extra,starting_variables,
                  artifacts,approved)
