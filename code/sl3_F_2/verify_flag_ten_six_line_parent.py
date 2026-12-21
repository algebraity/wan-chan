"""Root complete rep5 line-domain and product-certificate replay; no solver."""
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time
from ram_cdcl import REPO, utc

SPEC=REPO/'proofs/sl3_F_2/flag_middle_ten_six_line_obstruction18'
PINS={
 'data.json':'4595c2c3042fbbb340b077e73150ccf86543f91e34a3c5a15616285e4ca3d3b5',
 'verify.py':'41e8d4789da36c3cb7ad0df35f8e45c7a355b744ebb7faf604a05f063d114f8b',
 'independent_audit.py':'252ecf6c20070632ea850766e2158fe5edb5364766e9e6e7537e0c42979839dd',
}


def main():
 for rel,pin in PINS.items():
  assert hashlib.sha256((SPEC/rel).read_bytes()).hexdigest()==pin
 target=REPO/'results/sl3_F_2/flag_middle_ten_six_line_obstruction18/parent_audit.json'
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
  assert primary['single_mode_choices']==peer['single_mode_choices']==343
  assert primary['capacity_survivors']==peer['surviving_mode_choices']==252
  assert primary['ordered_pairs']==peer['ordered_pairs']==63504
  assert primary['linear_negative_pairs']==peer['negative_separator_pairs']==57148
  assert primary['generator_separator_pairings']==peer['generator_separator_pairings']==9167188
  assert primary['positive_pairs']==peer['positive_pairs']==6356
  assert primary['product_representatives']==peer['product_leaves']==846
  assert primary['linear_xor_identities']==peer['minor_xors']==1138
  assert peer['actual_orbit_first_lists']==[5,9,25,35]
  assert peer['all_full_affine_preimages_retained'] is True
  assert peer['boolean_square_scope_F2_only'] is True
  for rel,pin in PINS.items():
   assert hashlib.sha256((SPEC/rel).read_bytes()).hexdigest()==pin
  report.update(status='INDEPENDENT_AND_ROOT_COMPLETE_REP5_LINE_MINOR_CERTIFICATES_PASS_LEAN_PENDING',
                primary=primary,independent=peer,excluded_representatives=[5],
                transported_first_lists=peer['actual_orbit_first_lists'],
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
