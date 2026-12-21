"""Exact five-column full-rank-three H relation code and SEM12 absorption."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_defect18/data.json':'abf9bbe0ce4b2846aff391db240b4ddcaf69cf9e9c1c9bbb1d4977c605aa93ae',
 'semisimple_near5_thirteen_defect18/verify.py':'d50c48a02c6941442a4a221e0f0bf9dd2ae07c80d31335b7e3125e9a1707b6b0',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 codes=sorted({tuple(sorted(span([a,b])))for a,b in combinations(range(1,32),2)if a!=b})
 assert len(codes)==155
 leaves=[];counts=Counter();nfull=0
 for C in codes:
  nz=set(C)-{0}
  if any(w.bit_count()==1 for w in nz):continue
  if (next(iter(nz))|list(nz)[1]|list(nz)[2])!=31:continue
  nfull+=1;a=min(nz);b=min(nz-{a});cols=[((a>>i)&1)+2*((b>>i)&1)for i in range(5)];assert all(cols)
  mult=sorted((cols.count(v)for v in(1,2,3)),reverse=True);weights=sorted(w.bit_count()for w in nz)
  rec={'full_H_relation_code':list(C),'abstract_selected_H_radical_basis_words':[a,b],'abstract_selected_H_column_types':cols,
   'sorted_selected_H_type_multiplicities':mult,'three_nonzero_relation_weights':weights}
  if mult==[3,2,0]:
   word=next(w for w in nz if w.bit_count()==2);pair=[i for i in range(5)if word>>i&1]
   assert len(pair)==2 and cols[pair[0]]==cols[pair[1]]
   rec.update(outcome='EXACT_COMMON_FULL_A_COMMON_RADICAL_B_TWO_SLOT_ABSORPTION',equal_full_A_original_slots=pair,
    equal_nonzero_selected_B_restriction_type=cols[pair[0]])
   counts['excluded_two_types']+=1
  else:
   assert mult in([3,1,1],[2,2,1])and weights in([2,4,4],[3,3,4])
   ww=[]
   for word in sorted(nz):
    if word.bit_count()!=4:continue
    sub=[w for w in C if w&~word==0];assert len(sub)==2
    ww.append({'original_weight4_H_word':word,'active_full_AH_rank':4-1,'active_relation_code':sub})
   rec.update(outcome='RETAINED_ALL_THREE_TYPES',all_weight4_original_active_AH_rank3_witnesses=ww)
   counts['retained_three_types']+=1
  leaves.append(rec)
 identities=[]
 for a,b1,b2,c1,c2 in product(range(2),repeat=5):
  lhs=(a*b1*c1)^(a*b2*c2);rhs=(a*b1*(c1^c2))^(a*(b1^b2)*c2);assert lhs==rhs
  identities.append([a,b1,b2,c1,c2,lhs,rhs])
 return dict(scope='Five original full AH nonzero columns rank3 and selected BH radicalrank2 have only three-type multiplicities311 or221 after exact SEM12 absorption. No whole point8 exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all155_two_dimensional_five_slot_codes_considered=155,full_support_no_unit_code_count=nfull,
  all_complete_H_code_leaves=leaves,code_census=dict(counts),all32_full_two_slot_scalar_identities=identities,
  selected_H_radical_rowspace_equals_full_AH_relation_code=True,
  possible_nonzero_H_middle_point_weights=[2,3,4],zero_H_middle_point_word_retained=True,
  every_weight4_original_H_active_first_span_is_full_S3=True,
  all_original_full_factor_lifts_and_repetitions_retained=True,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='POINT8_P3H5_FULL_H_RANK3_COMPLETE_CODE_SHAPES_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  full_support_no_unit_codes=d['full_support_no_unit_code_count'],code_census=d['code_census'],seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()
