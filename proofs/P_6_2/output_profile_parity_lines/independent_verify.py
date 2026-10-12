#!/usr/bin/env python3
"""Bind every selected mask line to existing full and standalone DAG atoms."""
import hashlib
import itertools
import json
from pathlib import Path
import re
import sys

sys.dont_write_bytecode=True
ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'code/P_6_2'))
from output_profile_parity_lines import parity_lines,atom,full_output_parity_lines_packet,profile_parity_lines_packet
from output_quotient_tail_support import output_quotient_tail_support_packet
from output_profile import encode_profile

def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def expected_atoms(full):
    counter=14552 if full else 104;atoms=[]
    for row in range(13):
        current={}
        for mask in range(1,256):
            bit=next(i for i in range(8) if mask&(1<<i))
            if mask==(1<<bit):
                current[mask]=(227+11*row+bit) if full else (1+8*row+bit)
            else:
                counter+=1;current[mask]=counter
            assert atom(mask,row,full=full)==current[mask]
        atoms.append(current)
    assert counter==(17763 if full else 3315)
    return atoms

def check_old_dag(atoms,old):
    index=0
    for row in range(13):
        for mask in range(1,256):
            bit=next(i for i in range(8) if mask&(1<<i))
            if mask==(1<<bit):continue
            x=atoms[row][mask^(1<<bit)];y=atoms[row][1<<bit];z=atoms[row][mask]
            expected=[[x,y,-z],[x,-y,z],[-x,y,z],[-x,-y,-z]]
            assert old[index:index+4]==expected;index+=4
    assert index==12844

def main():
    anchors={1,73,146,170,219,255}
    family=[]
    for a in range(1,256):
        for b in range(a+1,256):
            c=a^b
            if b<c and anchors&{a,b,c}:family.append((a,b,c))
    assert len(family)==len(set(family))==748 and family==parity_lines()
    assert [sum(len(set(t)&anchors)==k for t in family) for k in [1,2,3]]==[735,12,1]
    literal_path=ROOT/'lean/P_6_2/output_profile_parity_lines/Lines.lean'
    text=literal_path.read_text()
    match=re.search(r'^def linePairs : [^\n]+ :=\s*!\[([^\]]*)\]',text,re.M)
    assert match
    constructor=match.group(1)
    pairs=[[int(a),int(b)] for a,b in re.findall(r'\(\s*(\d+)\s*,\s*(\d+)\s*\)',constructor)]
    residue=re.sub(r'\(\s*\d+\s*,\s*\d+\s*\)', '',constructor)
    assert re.fullmatch(r'[\s,]*',residue)
    assert len(pairs)==748 and all(0<=a<255 and 0<=b<255 for a,b in pairs)
    assert pairs==[[a-1,b-1] for a,b,c in family]
    literal_digest=hashlib.sha256(json.dumps(pairs,separators=(',',':')).encode()).hexdigest()
    full_atoms=expected_atoms(True);profile_atoms=expected_atoms(False)
    old_full=output_quotient_tail_support_packet(14552)
    old_profile,_=encode_profile()
    check_old_dag(full_atoms,old_full['clauses']);check_old_dag(profile_atoms,old_profile.clauses)
    calibrations=[]
    for full,start in [(False,3471),(False,4000),(True,21203),(True,22000)]:
        actual=(full_output_parity_lines_packet(start) if full else profile_parity_lines_packet(start))
        atoms=full_atoms if full else profile_atoms;expected=[]
        for a,b,c in family:
            for row in range(13):
                x,y,z=(atoms[row][q] for q in [a,b,c])
                expected.extend([[x,y,-z],[x,-y,z],[-x,y,z],[-x,-y,-z]])
        assert actual['clauses']==expected and actual['variables']==start
        assert len(expected)==38896 and sum(map(len,expected))==116688
        assert all(abs(l)<=start for c in expected for l in c)
        assert actual['lean_verified'] is False
        calibrations.append({'target':'full_formula' if full else 'standalone_profile',
                             'starting_variables':start,'unchanged_variables':True,
                             'all38896_ordered_clauses_matched':True})
    assignments=0
    for a,b,c in family:
        for row_word in range(256):
            x,y,z=(bool((q&row_word).bit_count()%2) for q in [a,b,c])
            assert z==(x!=y)
            assert all([x or y or not z,x or not y or z,not x or y or z,not x or not y or not z])
            assignments+=1
    assert assignments==191488
    for x,y,z in itertools.product([False,True],repeat=3):
        actual=all([x or y or not z,x or not y or z,not x or y or z,not x or not y or not z])
        assert actual==(z==(x!=y))
    paths=['code/P_6_2/encode.py','code/P_6_2/constraints.py',
           'code/P_6_2/output_profile.py','code/P_6_2/output_quotient_tail_support.py',
           'code/P_6_2/output_profile_parity_lines.py','code/P_6_2/audit_output_profile_parity_lines.py',
           'proofs/P_6_2/output_profile_parity_lines/proof.md',str(Path(__file__).resolve().relative_to(ROOT))]
    result={'status':'INDEPENDENT_OUTPUT_PARITY_LINES_LITERAL_REVIEW_PASSED',
            'sources_sha256':{name:sha(ROOT/name) for name in paths},
            'anchors':sorted(anchors),'canonical_lines':748,
            'anchor_incidence_profile':[735,12,1],
            'typed_Lean_pair_count':748,'typed_Lean_index_fields':1496,
            'typed_Lean_pair_array_canonical_sha256':literal_digest,
            'typed_pair_scope_matches_native_word_minus_one':True,
            'all_full_and_profile_3315_atom_allocations_matched':True,
            'existing_DAG_XOR_clauses_checked_each_target':12844,
            'fresh_variables':0,'clauses':38896,'signed_literals':116688,
            'calibrations':calibrations,'all_actual_row_word_line_cases':assignments,
            'local_XOR_assignments':8,'generic_analytic_same_assignment_argument_manually_reviewed':True,
            'new_Lean_closure_or_profile_unsat_claimed':False,
            'scope':'Native existing-atom/literal and final pair-array binding; enclosing Lean source may still receive proof-format changes before separate formal closure.'}
    print(json.dumps(result,indent=2))
if __name__=='__main__':main()
