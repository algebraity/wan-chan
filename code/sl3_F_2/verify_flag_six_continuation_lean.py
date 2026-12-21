#!/usr/bin/env python3
"""Fresh-source replay of the same-E stage15 continuation; leaves frozen prefix unchanged."""
import datetime,hashlib,json,os,pathlib,re,subprocess,time
ROOT=pathlib.Path(__file__).resolve().parents[2]
REL=pathlib.Path('lean/sl3_F_2/flag_six_common_lines_capacity18_continuation')
def main():
 meta=json.loads((ROOT/REL/'verification.json').read_text())
 for rel,digest in meta['formal_source_hashes'].items():assert hashlib.sha256((ROOT/rel).read_bytes()).hexdigest()==digest
 output=ROOT/'.work/agent3/flag_six_continuation_fresh_source_replay';output.mkdir(exist_ok=True)
 mathlib=pathlib.Path('/tmp/sl3rank-mathlib-4.34.1')
 paths=[ROOT/'lean/.lake/build/lib/lean',mathlib/'.lake/build/lib/lean']+sorted((mathlib/'.lake/packages').glob('*/.lake/build/lib/lean'))
 env=dict(os.environ,LEAN_PATH=':'.join(map(str,paths)))
 started=datetime.datetime.now(datetime.timezone.utc).isoformat();tick=time.monotonic()
 run=subprocess.run(['/hdd/math/wan-chan-ranks/.work/agent3/lean-4.34.1-linux/bin/lean','-o',str(output/'Main.olean'),str(ROOT/REL/'Main.lean')],cwd=ROOT,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
 (output/'Main.log').write_text(run.stdout)
 assert run.returncode==0 and 'error:' not in run.stdout and 'sorryAx' not in run.stdout,run.stdout[-4000:]
 ax=sorted(x.strip() for x in re.search(r'depends on axioms:\s*\[([^]]*)\]',run.stdout,re.S).group(1).split(','))
 assert ax==meta['qualified_conditional_axioms']
 receipt=dict(status='FRESH_SAME_E_STAGE15_CONTINUATION_PASS',started_utc=started,stopped_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),elapsed_seconds=time.monotonic()-tick,qualified_conditional_axioms=ax,conditional_axiom_count=len(ax),source_hashes_checked=len(meta['formal_source_hashes']),frozen_stage15_modified=False,production_changed=False)
 (output/'replay.json').write_text(json.dumps(receipt,indent=2)+'\n');print(receipt['status'],receipt['elapsed_seconds'])
if __name__=='__main__':main()
