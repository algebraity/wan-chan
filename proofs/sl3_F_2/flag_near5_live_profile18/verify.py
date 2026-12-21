"""Finite geometry pin and scalar consequence check for the written near-five proof."""
from pathlib import Path
import hashlib,json,itertools,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
SRC=ROOT/'proofs/sl3_F_2/minimal_restriction_live18/data.json'
PAIR=ROOT/'proofs/sl3_F_2/radical_live_pairs19/data.json'
NEAR=ROOT/'proofs/sl3_F_2/flag_near5_frames18/frames.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();D=json.loads((HERE/'data.json').read_text());assert D['dependencies']=={'minimal_restriction':sha(SRC),'radical_live_pair':sha(PAIR),'near5_frame_geometry':sha(NEAR)};rows=[{'x':r['x'],'radical_basis':r['radical_basis'],'slice_rank':r['slice_rank'],'restriction_rank_lower':r['restriction_rank_lower']} for r in json.loads(SRC.read_text())['directions'] if r['type']=='flag'];assert D['flag_records']==rows and len(rows)==21 and all(r['slice_rank']==4 and r['restriction_rank_lower']==13 for r in rows)
 # Constraint consequences from the separately proved lemmas in README.
 feasible=set();checked=0
 for live in itertools.product(range(13,19),repeat=3):
  if sum(l==13 for l in live)>1:continue
  for wt in itertools.product(range(4,19),repeat=3):
   if any(w>l for w,l in zip(wt,live)):continue
   if any(w!=5 and any(live[j]<14 for j in range(3) if j!=i) for i,w in enumerate(wt)):continue
   if any(w==5 and all(live[j]>13 for j in range(3) if j!=i) for i,w in enumerate(wt)):continue
   if any(l==13 and any(wt[j]>5 for j in range(3) if j!=i) for i,l in enumerate(live)):continue
   checked+=1;five=[i for i,w in enumerate(wt) if w==5];assert len(five) in (0,2)
   if five:
    k=next(i for i in range(3) if i not in five);assert live[k]==13 and all(live[i]>=14 for i in five) and (wt[k]==4 or 6<=wt[k]<=13)
   feasible.add(wt)
 assert any(w==(5,5,4) for w in feasible) and any(w==(5,5,13) for w in feasible)
 report={'status':'FLAG_NEAR5_PROFILE_DATA_AND_SCALAR_IMPLICATIONS_PASS','actual_FLAG_records':21,'abstract_necessary_profiles_checked':checked,'abstract_weight_profiles':len(feasible),'geometry_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'scope':'written proof uses actual restriction and existing generic near/pair/tight/high lemmas; scalar arithmetic only supplementary','formal_pending':True,'no_solver':True,'global_interval':[18,19],'seconds':time.monotonic()-st};print(json.dumps(report,indent=2))
if __name__=='__main__':main()
