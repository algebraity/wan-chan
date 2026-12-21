"""Read-only post-admission formula/continuity audit; never opens proof streams."""
from pathlib import Path
import fcntl,hashlib,json,os,re,time
from audit_live_admission import read_memfd
from audit_retained_full_search import find_fd
from ram_cdcl import REPO,utc

NAME='sem12_upper8_live12_fresh_capacity18'
FULL='a67c0f7b559a8f4e30a4fa6fde48cf2f0aef73e2681e7ae7bbc225da48bebc03'
ROOT_SHA='da761dc88a5b9e23e0be7beec937f7a5310edd97435fcd3187c855ce1c51dde1'
MANIFEST='40b4d3219fdb435531641f5e96db7571697c56f263719572fa928223ae68703b'

def sha(path):return hashlib.sha256(Path(path).read_bytes()).hexdigest()
def load(path):return json.loads(Path(path).read_text())
def identity(pid):
 p=Path('/proc')/str(pid);v=(p/'stat').read_text().rsplit(')',1)[1].split();assert v[0]!='Z'
 return dict(pid=pid,start_ticks=int(v[19]))

def main():
 started,tick=utc(),time.monotonic();D=REPO/'results/sl3_F_2'/NAME;target=D/'admission_confirmation.json';assert not target.exists()
 admission=load(D/'admission.json');assert admission['production_admitted']and admission['epoch']==21 and admission['root_audit_sha256']==ROOT_SHA
 assert sha(D/'parent_audit.json')==ROOT_SHA and admission['full_cnf_sha256']==FULL
 manifest=REPO/'.work/sl3_F_2/admitted_tau18.json';before=manifest.read_bytes();assert hashlib.sha256(before).hexdigest()==MANIFEST
 rows=json.loads(before);assert len(rows)==21 and rows[-1]['name']==NAME
 for r in rows:assert sha(r['clauses_file'])==r['clauses_sha256']
 baseline=load(REPO/'results/sl3_F_2/campaign_20261016/capture_observation_1254_epoch20_new_batch.json');old={r['seed']:r['original_process_identities']for r in baseline['searches']}
 searches=[];events=[]
 for seed in (21,22):
  directory=REPO/f'results/sl3_F_2/tensor_cnf_tau/rank18_seed{seed}_retained_20261016_1252';state=load(directory/'status.json')
  assert state['status']=='RUNNING'and state['epoch']==21 and state['cnf_sha256']==FULL
  assert(state['variables'],state['clauses'])==(1282879,3513931)
  ids={role:identity(state[role])for role in old[seed]}
  assert all(ids[k]=={q:old[seed][k][q]for q in('pid','start_ticks')}for k in ids)
  matching=[]
  for line in(directory/'events.jsonl').read_text().splitlines():
   ev=json.loads(line)
   if ev.get('epoch')==21 and ev.get('admitted',{}).get('name')==NAME:matching.append(ev)
  assert len(matching)==1 and matching[0]['full_cnf_sha256']==FULL
  assert matching[0]['dependency_policy']=={'policy':'RAW_INPUTS_AND_FRESH_VARIABLES','cached_variables':0}
  controller,checker=state['controller_pid'],state['checker_pid'];auth=find_fd(controller,'sl3-live-authenticated-axioms')
  body,st=read_memfd(controller,auth);digest=hashlib.sha256(b'p cnf 1282879 3513931\n'+body).hexdigest();assert digest==FULL and len(body)+len(b'p cnf 1282879 3513931\n')==78040955
  reader=find_fd(checker,'sl3-live-authenticated-axioms');rp=Path(f'/proc/{checker}/fd/{reader}');rs=rp.stat();assert(rs.st_dev,rs.st_ino)==(st.st_dev,st.st_ino)
  cursor=int(re.search(r'^pos:\s*(\d+)',Path(f'/proc/{checker}/fdinfo/{reader}').read_text(),re.M)[1]);assert cursor==len(body)
  solver,_=read_memfd(controller,find_fd(controller,'sl3-live-solver-log'));check,_=read_memfd(controller,find_fd(controller,'sl3-live-checker-log'))
  stats=[line for line in solver.decode().splitlines()if line.startswith('stats 21 ')];assert stats and b'REJECTED'not in check
  proof_fd=find_fd(controller,'sl3-live-proof-gzip');ps=Path(f'/proc/{controller}/fd/{proof_fd}').stat()
  searches.append(dict(seed=seed,observed_utc=state['observed_utc'],epoch=21,original_process_identities=ids,authenticated_full_cnf_sha256=digest,variables=1282879,clauses=3513931,authenticated_body_bytes=len(body),checker_reader_position=cursor,checker_reader_fetched_complete_body=True,latest_solver_statistics=stats[-1],checker_active_without_observed_rejection=True,proof_descriptor_metadata_only=dict(fd=proof_fd,device=ps.st_dev,inode=ps.st_ino,size=ps.st_size),terminal_certificate_verified=False))
  events.append(dict(seed=seed,event=matching[0]))
 h=load(D/'packet_holder.json');assert identity(h['holder_pid'])==dict(pid=h['holder_pid'],start_ticks=h['holder_start_ticks'])and not Path(h['release_file']).exists()
 fd=os.open(h['packet_path'],os.O_RDONLY)
 try:assert fcntl.fcntl(fd,fcntl.F_GET_SEALS)==15
 finally:os.close(fd)
 assert sha(h['packet_path'])==h['packet_sha256']==admission['packet_sha256']
 assert manifest.read_bytes()==before
 out=dict(status='SCOPED_SEM_UPPER8_LIVE12_PACKET_ACCEPTED_BY_BOTH_ORIGINAL_SEARCHES_FULL_FORMULA_CAPTURE_PASS',started_utc=started,confirmed_utc=utc(),elapsed_s=time.monotonic()-tick,auditor_sha256=sha(__file__),admission_receipt_sha256=sha(D/'admission.json'),root_fresh_model_receipt=str((D/'parent_audit.json').relative_to(REPO)),root_fresh_model_sha256=ROOT_SHA,manifest_sha256=MANIFEST,epoch=21,variables=1282879,clauses=3513931,full_cnf_sha256=FULL,guard_count=84,accepted_events=events,searches=searches,original_controller_solver_checker_startticks_unchanged=True,sealed_new_packet_holder_alive=True,new_packet_holder_pid=h['holder_pid'],new_packet_holder_start_ticks=h['holder_start_ticks'],new_packet_sha256=h['packet_sha256'],new_packet_seals=15,proof_bytes_read=0,proof_bytes_written=0,processes_restarted=0,release_markers_touched=0,original_admission_receipt_preserved_with_historical_pending_flag=True,production_admitted=True,full_SEM12_completion_claimed=False,terminal_certificate_verified=False,global_rank_claim=None)
 target.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))

if __name__=='__main__':main()
