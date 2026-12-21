"""Rep2: 315 unrestricted-other-mode linear separators and 28 live-ten caps."""
from pathlib import Path
from collections import Counter
import argparse, hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=HERE.parent
SOURCE=P/'flag_middle_ten_more_six_line_obstructions18/verify.py'
s=importlib.util.spec_from_file_location('frozen_rep2_full_domains',SOURCE)
F=importlib.util.module_from_spec(s);s.loader.exec_module(F)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()

def compute():
 parent=json.loads((SOURCE.parent/'data.json').read_text())
 assert parent['verifier_sha256']==sha(SOURCE)
 F.select_case(2);first=F.FIRST
 old=next(r for r in parent['cases']if r['index']==2)
 assert old['fixed_first']==first
 modes=F.all_modes();assert len(modes)==343
 assert modes==old['mode_choices']
 base=F.V.D.branch_domains(first,0)
 assert not base['near']
 full=[{'basis_covectors8':[2,4,8,16,32,64,128]}for _ in first]
 rows=[];counts={'LINEAR_SEPARATOR':0,'INSIDE_LIVE_CAPACITY':0}
 for r in modes:
  dom={'U':[{'basis_covectors8':bs}for bs in r['domains']],'V':full}
  labels,gs=F.V.generators(first,dom)
  h=F.V.membership(gs,F.TARGET)
  out={'mode_choice':r['index'],'line_masks':r['line_masks'],
       'chosen_mode_full_domains':r['domains']}
  if h is not None:
   assert 0<h<1<<196 and F.V.parity(h,F.TARGET)
   assert all(not F.V.parity(h,g)for g in gs)
   out.update(kind='LINEAR_SEPARATOR',separator196=h,generator_count=len(gs))
  else:
   # A full domain is W-live iff some basis covector is nonzero on W.
   live=[i for i,bs in enumerate(r['domains'])if any(any(F.V.parity(b,w)for w in F.V.D.B.W)for b in bs)]
   assert len(live)<=10
   out.update(kind='INSIDE_LIVE_CAPACITY',possibly_W_live_slots=live,
              inside_W_live_upper=len(live),required_inside_W_live_lower=11)
  counts[out['kind']]+=1;rows.append(out)
 assert counts=={'LINEAR_SEPARATOR':315,'INSIDE_LIVE_CAPACITY':28}
 live_hist=Counter(r['inside_W_live_upper']for r in rows if r['kind']=='INSIDE_LIVE_CAPACITY')
 assert live_hist=={7:4,9:12,10:12}
 deps={str(SOURCE.relative_to(ROOT)):sha(SOURCE),str((SOURCE.parent/'data.json').relative_to(ROOT)):sha(SOURCE.parent/'data.json')}
 deps.update(F.deps())
 f=P/'flag_near5_commuting_strict_live16_18/data.json';deps[str(f.relative_to(ROOT))]=sha(f)
 return {'scope':'Complete rep2 single-opposite-mode obstruction: all343 full line-domain choices fail; other mode remains unrestricted Ann(x)7.',
         'source_sha256':sha(HERE/'verify.py'),'dependencies':deps,
         'first_code_index':2,'fixed_first':first,'tight_inputs':base['tight'],'near_inputs':base['near'],
         'three_FLAG_six_inputs':F.flags(),'unrestricted_other_full_basis':[2,4,8,16,32,64,128],
         'all343_single_mode_choices':rows,'counts':counts,
         'inside_live_capacity_histogram':{str(k):v for k,v in sorted(live_hist.items())},
         'required_opposite_own_W_live_lower':16,'outside_slot_upper':5,'required_inside_W_live_lower':11,
         'needs_common_I_line_case_split':False,'needs_point_or_pencil_capacity':False,
         'needs_FLAG_line_activity_support_lower':False,'needs_slot_rank_one_minors':False,
         'one_mode_failure_alone_suffices':True,'whole_rep2_excluded':True,
         'other_middle_ten_representatives_excluded_here':False,'solver_calls':0,
         'formal_pending':True,'global_rank_claim':None}

def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'REP2_ALL343_MODES_315_LINEAR_28_INSIDE_LIVE_CAPACITY_PASS',
      'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),
      'single_mode_choices':343,**d['counts'],'other_mode_unrestricted_Annx7':True,
      'inside_W_live_lower':11,'residual_inside_live_cap_upper':10,
      'inside_live_capacity_histogram':d['inside_live_capacity_histogram'],
      'whole_rep2_excluded':True,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))

if __name__=='__main__':main()
