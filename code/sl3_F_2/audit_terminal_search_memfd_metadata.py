"""Read-only terminal-timeout and retained-inode audit, without proof reads.

Only an authoritative terminal status and matching terminal event permit this
audit. The original search processes must have exited. Retained proof bytes
are neither opened nor interpreted; this is never an UNSAT certificate.
"""
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parents[2]

def sha(p):
 return hashlib.sha256(Path(p).read_bytes()).hexdigest()

def identity(pid):
 try:
  f = Path(f'/proc/{pid}/stat').read_text().rsplit(')',1)[1].split()
  return dict(pid=pid,start_ticks=int(f[19]),state=f[0])
 except FileNotFoundError:
  return None

def info(pid,fd):
 return dict(line.split(':',1) for line in Path(f'/proc/{pid}/fdinfo/{fd}').read_text().splitlines())

def utc():
 return datetime.now(timezone.utc).isoformat()

def main():
 ap = argparse.ArgumentParser()
 ap.add_argument('--launch',type=Path,required=True)
 ap.add_argument('--launch-sha',required=True)
 ap.add_argument('--out',type=Path,required=True)
 args = ap.parse_args()
 assert not args.out.exists()
 start = utc()
 st = time.monotonic()
 raw = args.launch.read_bytes()
 assert hashlib.sha256(raw).hexdigest() == args.launch_sha
 launch = json.loads(raw)
 assert launch['status'] == 'READ_ONLY_SEARCH_EVIDENCE_MEMFDS_RETAINED'
 source = ROOT/'code/sl3_F_2/retain_search_memfds_next.py'
 assert sha(source) == launch['source_sha256'] == 'fbaffab712f440729268f280a2c31d2d5269d9e87005c9d58845a0194bd6f0c1'
 baseline = Path(launch['baseline'])
 assert sha(baseline) == launch['baseline_sha256']
 assert not Path(launch['release_marker']).exists()
 keeper = launch['keeper_process']
 k = identity(keeper['pid'])
 assert k and k['state'] != 'Z' and {a:k[a] for a in ('pid','start_ticks')} == keeper
 manifest_path = ROOT/'.work/sl3_F_2/admitted_tau18.json'
 manifest_bytes = manifest_path.read_bytes()
 manifest = json.loads(manifest_bytes)
 results = []
 for record in launch['searches']:
  p = Path(record['source_status'])
  state_bytes = p.read_bytes()
  state = json.loads(state_bytes)
  assert state['status'] == 'UNKNOWN_TIMEOUT' and state['rank'] == 18
  assert state['new_rank_claim'] is None
  assert state['cnf_sha256'] == record['formula_sha256_at_launch'] == manifest[state['epoch']-1]['full_cnf_sha256']
  assert state['epoch'] == record['epoch_at_launch']
  events_bytes = (p.parent/'events.jsonl').read_bytes()
  events = [json.loads(line) for line in events_bytes.splitlines()]
  terminal = events[-1]['terminal']
  assert terminal['status'] == state['status'] and terminal['stopped_utc'] == state['stopped_utc']
  assert not (p.parent/'decomposition.json').exists()
  exited = {}
  for role,old in record['original_processes'].items():
   assert state[role] == old['pid']
   current = identity(old['pid'])
   assert current is None or current['start_ticks'] != old['start_ticks']
   exited[role] = dict(original=old,current=current)
  files = {}
  for label,e in record['files'].items():
   retained = Path(e['keeper_path'])
   before = retained.stat()
   assert (before.st_dev,before.st_ino) == (e['device'],e['inode'])
   assert before.st_size >= e['bytes_at_launch']
   fdinfo = info(keeper['pid'],e['descriptor'])
   assert int(fdinfo['pos']) == 0 and int(fdinfo['flags'].strip(),8) & os.O_ACCMODE == os.O_RDONLY
   extra = {}
   if label == 'authenticated_axioms':
    fd = os.open(retained,os.O_RDONLY)
    try:
     h = hashlib.sha256(f"p cnf {state['variables']} {state['clauses']}\n".encode())
     offset = 0
     while chunk := os.pread(fd,1024*1024,offset):
      h.update(chunk)
      offset += len(chunk)
     assert offset == record['formula_body_bytes_at_launch'] and h.hexdigest() == state['cnf_sha256']
     extra.update(authenticated_body_bytes=offset,full_cnf_sha256=h.hexdigest())
    finally:
     os.close(fd)
   after = retained.stat()
   assert (after.st_dev,after.st_ino,after.st_size) == (before.st_dev,before.st_ino,before.st_size)
   assert info(keeper['pid'],e['descriptor']) == fdinfo
   files[label] = dict(path=str(retained),device=before.st_dev,inode=before.st_ino,bytes=before.st_size,read_only=True,keeper_position_unchanged=0,**extra)
  assert p.read_bytes() == state_bytes and (p.parent/'events.jsonl').read_bytes() == events_bytes
  results.append(dict(seed=state['seed'],status=state['status'],started_utc=state['started_utc'],stopped_utc=state['stopped_utc'],elapsed_s=state['elapsed_s'],variables=state['variables'],clauses=state['clauses'],epoch=state['epoch'],cnf_sha256=state['cnf_sha256'],source_status=str(p.relative_to(ROOT)),source_status_sha256=hashlib.sha256(state_bytes).hexdigest(),events_sha256=hashlib.sha256(events_bytes).hexdigest(),original_processes_exited=exited,retained_files=files,completed_unsat_certificate=False,tensor_decomposition_obtained=False,global_rank_claim=None))
 assert args.launch.read_bytes() == raw and manifest_path.read_bytes() == manifest_bytes
 assert not Path(launch['release_marker']).exists()
 out = dict(status='AUTHORITATIVE_TIMEOUTS_ORIGINAL_PROCESS_EXIT_AND_RETAINED_INODES_PASS',started_utc=start,stopped_utc=utc(),elapsed_s=time.monotonic()-st,auditor_sha256=sha(__file__),launch_sha256=args.launch_sha,baseline_sha256=launch['baseline_sha256'],manifest_sha256=hashlib.sha256(manifest_bytes).hexdigest(),keeper_process=keeper,searches=results,proof_bytes_read_or_written=False,formula_bytes_written_to_disk=False,release_markers_touched=False,signals_sent=0,timeout_does_not_prove_rank18_impossible=True,global_rank_claim=None,certified_interval=[18,19])
 args.out.write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(dict(status=out['status'],seconds=out['elapsed_s'],seeds=[dict(seed=r['seed'],status=r['status'],retained_proof_bytes=r['retained_files']['compressed_proof']['bytes']) for r in results])))

if __name__ == '__main__': main()
