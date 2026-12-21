"""Freeze inherited21 flag bases and exact small slack rank possibilities."""
from pathlib import Path
import hashlib,json,itertools
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 p=ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json'
 flags=[r for r in json.loads(p.read_text())['directions'] if r['type']=='flag'];assert len(flags)==21
 for r in flags:assert r['slice_rank']==4 and r['restriction_rank_lower']==13 and len(r['radical_basis'])==4
 cases={k:[[a,b] for a,b in itertools.product(range(1,5),repeat=2) if a+b<=k-4] for k in (6,7)}
 assert cases[6]==[[1,1]] and cases[7]==[[1,1],[1,2],[2,1]]
 patterns=[]
 for P,Q in itertools.product(range(1,64),repeat=2):
  if P.bit_count()>=2 and Q.bit_count()>=2 and not (P&Q).bit_count()%2:patterns.append([P,Q])
 out={'scope':'Unconditional actual flag weight6/7 necessary local lines at r<=18','term_limit':18,'source_sha256':sha(p),'flag_directions':flags,'rank_pairs':cases,'nonzero_line_masks':list(range(1,16)),'weight6_each_active_nonzero_minimum':2,'weight7_each_active_nonzero_minimum':3,'weight6_full_opposite_ranks':[5,5],'weight6_support_pairs_with_necessary_parity':patterns,'formal_composition_pending':True,'admitted':False}
 (HERE/'data.json').write_text(json.dumps(out,indent=2)+'\n')
 rep={'status':'FLAG_SLACK_LINE_FINITE_DATA_VERIFIED','flags':21,'line_masks':15,'weight6_rank_pairs':cases[6],'weight7_rank_pairs':cases[7],'weight6_necessary_support_patterns':len(patterns),'source_sha256':sha(Path(__file__)),'data_sha256':sha(HERE/'data.json'),'new_global_bound':False}
 (HERE/'verification.json').write_text(json.dumps(rep,indent=2)+'\n');print(json.dumps(rep,indent=2))
if __name__=='__main__':main()
