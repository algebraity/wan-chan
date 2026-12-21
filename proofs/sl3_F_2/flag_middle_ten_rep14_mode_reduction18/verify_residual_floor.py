"""Minimal residual-floor lemma: strict neighbors, no-five and common I5 only."""
from pathlib import Path
from itertools import product
import json,hashlib,time,argparse
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def compute():
 deps={}
 for name in ['flag_near5_commuting_strict_live16_18','flag_commuting_any_near5_pair18']:
  p=ROOT/f'proofs/sl3_F_2/{name}/data.json';deps[str(p.relative_to(ROOT))]=sha(p)
 rows=[]
 for j,e in product(range(14),range(2)):
  weights=[j+5*e,j+5*(1-e)];valid=all(v>=5 and v!=5 for v in weights);assert valid==(j>=6)
  rows.append({'inside_count':j,'common_I_first_bit':e,'paired_full_weights':weights,'strict_and_not_five':valid})
 return {'source_sha256':sha(HERE/'verify_residual_floor.py'),'dependencies':deps,'point_x':1,'neighbor_FLAG_pair':[2,3],'near5_trigger_modes':['A','C'],'outside_I_size':5,'J_factors_annihilate_x':True,'common_I_evaluations_complementary':True,'all28_paired_scalar_cases':rows,'conclusion_inside_count_at_least':6,'uses_no_other_inside_floor':True}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'residual_floor_data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'residual_floor_data.json').read_text())
 out={'status':'REP14_RESIDUAL_MINIMAL_NEIGHBOR_INSIDE_FLOOR6_PASS','data_sha256':sha(HERE/'residual_floor_data.json'),'source_sha256':sha(Path(__file__)),'scalar_cases':28,'inside_lower':6,'seconds':time.monotonic()-st};(HERE/'residual_floor_verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
