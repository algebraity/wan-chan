"""Root complete classes1/2/26 line-domain and product-certificate replay; no solver."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time
from ram_cdcl import REPO, utc

SPEC=REPO/'proofs/sl3_F_2/flag_middle_ten_more_six_line_obstructions18'
PINS={
 'data.json':'b8e9fab65e2acf19d2e440d4cd5cdbbae08086f63e17d07bdcd68f44d8dd2309',
 'verify.py':'4fc8864d89fcccd88be716e4c5a91241149e46d6538c09ccede655c7454dbe6a',
 'independent_audit.py':'c227f8fe5affde0a86f1d800f9899d6559cb2ae546e9709837c6e3996082cc46',
}


def main():
 for rel,pin in PINS.items():
  assert hashlib.sha256((SPEC/rel).read_bytes()).hexdigest()==pin
 target=REPO/'results/sl3_F_2/flag_middle_ten_more_six_line_obstructions18/parent_audit.json'
 target.parent.mkdir(parents=True,exist_ok=True)
 report=dict(status='RUNNING',started_utc=utc(),pins=PINS,global_rank_claim=None,
             mathematical_argument_read_and_reviewed=True,formal_composition_pending=True,
             production_admitted=False,parent_auditor_sha256=hashlib.sha256(Path(__file__).read_bytes()).hexdigest())
 started=time.monotonic()
 try:
  results={}
  for script in ['verify.py','independent_audit.py']:
   report['phase']=script
   target.write_text(json.dumps(report,indent=2)+'\n')
   run=subprocess.run(['taskset','-c','18',sys.executable,'-B',str(SPEC/script)],cwd=REPO,
                      capture_output=True,text=True,timeout=240)
   assert run.returncode==0,run.stdout+run.stderr
   value=json.loads(run.stdout);assert 'PASS' in value['status'];results[script]=value
  primary,peer=results['verify.py'],results['independent_audit.py']
  assert [c['index'] for c in primary['cases']]==[1,2,26]==[c['index'] for c in peer['cases']]
  assert [c['capacity_survivors'] for c in primary['cases']]==[130,0,132]==[c['capacity_survivors'] for c in peer['cases']]
  assert all(c['single_mode_choices']==343 for c in primary['cases']+peer['cases'])
  assert peer['cases'][1]['capacity_histogram']=={'LIVE_CAPACITY':343}
  assert sum(c.get('product_representatives',0) for c in primary['cases'])==peer['total_product_leaves']==206
  assert sum(c.get('linear_xor_identities',0) for c in primary['cases'])==sum(c.get('minor_xors',0) for c in peer['cases'])==348
  assert sum(c.get('generator_separator_pairings',0) for c in primary['cases'])==sum(c.get('generator_separator_pairings',0) for c in peer['cases'])==3625648
  assert len(peer['complete_actual_first_lists'])==20
  assert peer['full_covectors_and_affine_preimages_retained'] is True
  assert peer['near_constraints_not_inserted_into_domains'] is True
  for rel,pin in PINS.items():
   assert hashlib.sha256((SPEC/rel).read_bytes()).hexdigest()==pin
  report.update(status='INDEPENDENT_AND_ROOT_COMPLETE_CLASSES1_2_26_LINE_MINOR_CERTIFICATES_PASS_LEAN_PENDING',
                primary=primary,independent=peer,excluded_representatives=[1,2,26],
                transported_first_lists=peer['complete_actual_first_lists'],
                all_full_factor_extensions_retained=True,solver_calls=0,
                prior_solver_timeout_unchanged=True,complete_middle10_excluded=False)
 except BaseException as error:
  report.update(status='FAILED',error=repr(error))
  raise
 finally:
  report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-started,6))
  target.write_text(json.dumps(report,indent=2)+'\n')
 print(json.dumps(report,indent=2))


if __name__=='__main__':
 main()
