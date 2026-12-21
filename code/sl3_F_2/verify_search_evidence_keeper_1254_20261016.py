"""Metadata-only keeper audit: no proof/axiom body is opened or read."""
from pathlib import Path
from datetime import datetime,timezone
import hashlib,json,os,time
ROOT=Path(__file__).resolve().parents[2];OUT=ROOT/'results/sl3_F_2/campaign_20261016'
SOURCE='fbaffab712f440729268f280a2c31d2d5269d9e87005c9d58845a0194bd6f0c1'
LAUNCH='eca694a623cbddd6121237480776e339cc3f13d7b2c09dfc94656a180e54b931';BASELINE='0988c8322dd32b3b05afe8d30ce4adc223dc5a869dd94daeeb642cb9656fec4a'
FORMULA='8b1ad88603291b17f14b4ceb9826b10b7a3fb970d63cc52e08851573a7ca7de1'
NAMES={'compressed_proof':'sl3-live-proof-gzip','authenticated_axioms':'sl3-live-authenticated-axioms','solver_log':'sl3-live-solver-log','checker_log':'sl3-live-checker-log'}
def digest(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def identity(pid):
 f=Path(f'/proc/{pid}/stat').read_text().rsplit(')',1)[1].split();assert f[0]!='Z';return dict(pid=pid,start_ticks=int(f[19]))
def info(pid,fd):
 d=dict(line.split(':',1)for line in Path(f'/proc/{pid}/fdinfo/{fd}').read_text().splitlines());return dict(position=int(d['pos']),flags=int(d['flags'].strip(),8),inode=int(d['ino']),mount_id=int(d['mnt_id']))
def main():
 st=time.monotonic();launch=OUT/'search_evidence_keeper_launch_1254.json';assert digest(launch)==LAUNCH;r=json.loads(launch.read_text());source=ROOT/'code/sl3_F_2/retain_search_memfds_next.py';assert digest(source)==SOURCE==r['source_sha256']
 baseline=Path(r['baseline']);assert digest(baseline)==BASELINE==r['baseline_sha256'];old=json.loads(baseline.read_text());assert old['status']=='LIVE_CAPTURE_AUTHENTICATED_FORMULA_AND_CONTINUITY_PASS'
 keeper=r['keeper_process'];assert keeper==dict(pid=3946349,start_ticks=194724950)and identity(keeper['pid'])==keeper
 release=ROOT/'.work/sl3_F_2/release_search_evidence_keeper_20261016_1254';assert Path(r['release_marker'])==release and not release.exists()
 cmd=Path(f"/proc/{keeper['pid']}/cmdline").read_bytes().split(b'\0');assert b'code/sl3_F_2/retain_search_memfds_next.py'in cmd and cmd[cmd.index(b'--seeds')+1:cmd.index(b'--seeds')+3]==[b'21',b'22']
 assert {s['seed']for s in r['searches']}=={21,22};seen=set();observed=[]
 for search in r['searches']:
  prior=next(s for s in old['searches']if s['seed']==search['seed']);state=json.loads(Path(search['source_status']).read_text());assert state['status']=='RUNNING'and state['seed']==search['seed']and state['rank']==18
  assert state['epoch']==search['epoch_at_launch']==20 and state['cnf_sha256']==search['formula_sha256_at_launch']==FORMULA
  assert state['variables']==1235953 and state['clauses']==3401743 and search['formula_body_bytes_at_launch']==75343287
  for role,p in search['original_processes'].items():
   assert identity(p['pid'])==p and state[role]==p['pid'];assert p=={k:prior['original_process_identities'][role][k]for k in('pid','start_ticks')}
  files={}
  for role,e in search['files'].items():
   assert role in NAMES;kp=Path(e['keeper_path']);op=Path(e['original_path']);pair=e['device'],e['inode'];assert pair not in seen;seen.add(pair)
   assert kp==Path(f"/proc/{keeper['pid']}/fd/{e['descriptor']}")and f"memfd:{NAMES[role]} "in str(kp.readlink())
   before=info(keeper['pid'],e['descriptor']);assert before['position']==0 and before['flags']&os.O_ACCMODE==os.O_RDONLY and before['inode']==e['inode']
   a,b=kp.stat(),op.stat();assert(a.st_dev,a.st_ino)==(b.st_dev,b.st_ino)==pair and a.st_size>=e['bytes_at_launch']
   if role=='authenticated_axioms':assert a.st_size==75343287
   assert info(keeper['pid'],e['descriptor'])==before
   files[role]=dict(device=a.st_dev,inode=a.st_ino,bytes_observed=a.st_size,bytes_at_launch=e['bytes_at_launch'],read_only=True,keeper_position=0,same_original_inode=True)
  observed.append(dict(seed=search['seed'],epoch=20,original_processes=search['original_processes'],retained_files=files))
 assert len(seen)==8 and identity(keeper['pid'])==keeper and not release.exists()and digest(source)==SOURCE and digest(launch)==LAUNCH and digest(baseline)==BASELINE
 out=dict(status='INDEPENDENT_METADATA_ONLY_KEEPER_EIGHT_ORIGINAL_LIVE_INODES_PASS',observed_utc=datetime.now(timezone.utc).isoformat(),audit_source_sha256=digest(Path(__file__)),keeper_source_sha256=SOURCE,unchanged_previously_independently_reviewed_keeper_source=True,launch_sha256=LAUNCH,baseline_sha256=BASELINE,keeper_process=keeper,searches=observed,all8_descriptors_read_only_and_at_position0=True,no_proof_axiom_or_log_body_opened_read_hashed_or_written=True,no_original_process_commands_signals_restarts_or_releases=True,release_marker_touched=False,terminal_proof_validation_performed=False,global_rank_claim=None,seconds=time.monotonic()-st)
 p=OUT/'independent_search_evidence_keeper_1254_audit.json';assert not p.exists();p.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()
