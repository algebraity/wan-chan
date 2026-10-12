#!/usr/bin/env python3
"""Check existing selector/coordinate IDs and exact coordinate refinements."""
import hashlib
import itertools
import json
from pathlib import Path
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'code/P_6_2'))
from hankel_selected_column_coordinates import hankel_selected_column_coordinates_packet
from hankel_column_basis_selection import hankel_column_basis_selection_packet
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def selector(d,s):return 21204+13*d+s
def coordinate(d,s):return 17889+13*d+s

def main():
    old_selectors=hankel_column_basis_selection_packet(21203)
    for d in range(5):assert old_selectors['clauses'][79*d]==[selector(d,s) for s in range(13)]
    old_factors=hankel_rank_five_tail_factorization_packet(17763)
    products_checked=0
    for r in range(25):
        for s in range(13):
            for d in range(5):
                offset=37*(13*r+s)+3*d
                z=coordinate(d,s);b=17764+5*r+d;p=17954+10*(13*r+s)+d
                assert old_factors['clauses'][offset:offset+3]==[[-p,b],[-p,z],[p,-b,-z]]
                products_checked+=1
    expected=[]
    for s in range(13):
        for j in range(5):expected.append([-selector(0,s),coordinate(j,s) if j==0 else -coordinate(j,s)])
    for d in range(1,5):
        for s in range(13):
            for j in range(5):expected.append([-selector(d,s),selector(d-1,s),coordinate(j,s) if j==d else -coordinate(j,s)])
    for d in range(1,5):
        for s in range(13):
            for t in range(13):expected.append([-selector(d-1,s),-selector(d,s),-coordinate(d,t)])
    assert len(expected)==1001 and sum(map(len,expected))==2938
    expected_old_atoms={selector(d,s) for d in range(5) for s in range(13)}|{coordinate(d,s) for d in range(5) for s in range(13)}
    assert {abs(l) for c in expected for l in c}==expected_old_atoms and len(expected_old_atoms)==130
    calibrations=[]
    for start in [21268,23000]:
        actual=hankel_selected_column_coordinates_packet(start)
        assert actual['clauses']==expected and actual['variables']==start
        assert actual['lean_verified'] is False
        calibrations.append({'starting_variables':start,'all1001_ordered_clauses_matched':True,
                             'no_fresh_variables':True})
    patterns=0;algebra_cases=0
    for indices in itertools.combinations_with_replacement(range(13),5):
        first={s:indices.index(s) for s in set(indices)}
        values={selector(d,s):indices[d]==s for d in range(5) for s in range(13)}
        values.update({coordinate(d,s):s in first and first[s]==d for d in range(5) for s in range(13)})
        assert all(any(values[abs(l)]==(l>0) for l in c) for c in expected)
        # Synthetic algebra tests cover zero B and completely dependent
        # equal B columns, even when several actual indices are distinct.
        for constant in [0,(1<<25)-1]:
            old=[(17*s+7*sum(indices)+19*(constant!=0))&31 for s in range(13)]
            if constant:
                for s in first:
                    if old[s].bit_count()%2==0:old[s]^=1
            before=[constant if z.bit_count()%2 else 0 for z in old]
            assert all(before[indices[d]]==constant for d in range(5))
            new=[]
            for s,z in enumerate(old):
                merged=0
                for d in range(5):
                    if z&(1<<d):merged^=1<<first[indices[d]]
                new.append((1<<first[s]) if s in first else merged)
            after=[constant if z.bit_count()%2 else 0 for z in new]
            assert before==after
            assert all(new[s]==1<<d for s,d in first.items())
            inactive=[d for d in range(5) if first[indices[d]]!=d]
            assert all(not(z&(1<<d)) for z in new for d in inactive)
            algebra_cases+=1
        patterns+=1
    assert patterns==6188 and algebra_cases==12376
    for previous,selected,bit in itertools.product([False,True],repeat=3):
        assert (not selected or previous or bit)==(not(selected and not previous) or bit)
        assert (not previous or not selected or not bit)==(not(previous and selected) or not bit)
    paths=['code/P_6_2/encode.py','code/P_6_2/constraints.py',
           'code/P_6_2/hankel_rank_five_tail_factorization.py',
           'code/P_6_2/hankel_column_basis_selection.py',
           'code/P_6_2/hankel_selected_column_coordinates.py',
           'code/P_6_2/audit_hankel_selected_column_coordinates.py',
           'proofs/P_6_2/hankel_selected_column_coordinates/proof.md',
           str(Path(__file__).resolve().relative_to(ROOT))]
    result={'status':'INDEPENDENT_HANKEL_SELECTED_COORDINATES_LITERAL_REVIEW_PASSED',
            'sources_sha256':{name:sha(ROOT/name) for name in paths},
            'fresh_variables':0,'clauses':1001,'signed_literals':2938,
            'old_selector_bits':65,'old_coordinate_bits':65,
            'existing_factor_AND_entry_scopes_checked':products_checked,
            'calibrations':calibrations,'all_nondecreasing_selector_patterns':patterns,
            'synthetic_zero_and_dependent_factor_reselection_cases':algebra_cases,
            'guard_assignments_checked':8,
            'B_selectors_pre_Hankel_values_and_q1_retained':True,
            'Z_and_dependent_factor_states_may_be_reselected':True,
            'generic_analytic_argument_manually_reviewed':True,
            'generic_Lean_reselection_or_tensor_rank_claimed':False,
            'scope':'Native exact ID/clause and synthetic field-reselection corroboration. Generic Lean joint refinement remains separate; synthetic matrices are not tensor formulas.'}
    print(json.dumps(result,indent=2))
if __name__=='__main__':main()
