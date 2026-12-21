"""Authenticate only new accepted literal artifacts and preserve a partial progress chain."""
from pathlib import Path
from datetime import datetime,timezone
import hashlib,json,re

ROOT=Path(__file__).resolve().parents[2]
PRIOR='results/sl3_F_2/semisimple_minimal12_exclusion18/PARTIAL_LEAN_COUNT_SNAPSHOT_20261016_1439.json'
PRIOR_SHA='c3931c240e37ff0a08480012831db5720c36ff44139451899ea290cce8cf80f0'
STD={'propext','Classical.choice','Quot.sound'}
def sha(p):return hashlib.sha256((ROOT/p).read_bytes()).hexdigest()
def previous_records(path):
 d=json.loads((ROOT/path).read_text());out={}
 if 'prior_snapshot_path'in d:out=previous_records(d['prior_snapshot_path'])
 for family in ['genuine2240','augmented384']:
  for key in ['completed_objects_and_logs','new_completed_objects_and_logs']:
   out.update(d[family].get(key,{}))
 return out

def main():
 assert sha(PRIOR)==PRIOR_SHA;old=previous_records(PRIOR)
 now=datetime.now(timezone.utc);snapshot=dict(status='DURABLE_DIFFERENTIAL_PARTIAL_LEAN_LITERAL_PROGRESS_ONLY',
  sampled_utc=now.isoformat(),prior_snapshot_path=PRIOR,prior_snapshot_sha256=PRIOR_SHA,
  new_native_premises=0,production_changed=False,unconditional_point6_proved=False,global_rank_claim=None)
 for family,folder,base,retrydir in [
  ('genuine2240','.work/agent3/sem12_genuine2240_eight_worker_continue',50,'semisimple_minimal12_point6_multi_round_direct_stage_targets18'),
  ('augmented384','.work/agent3/sem12_all_augmented_direct_fresh2',2,'semisimple_minimal12_point6_augmented_direct_stage_targets18')]:
  complete={};failed={};workers={}
  for path in sorted((ROOT/folder).glob('*progress.json')):
   data=json.loads(path.read_text());workers[str(path.relative_to(ROOT))]=sha(path.relative_to(ROOT))
   for source,item in data['completed'].items():assert source not in complete;complete[source]=item
   failed.update(data['failed'])
  delta={};unchanged=0
  for source,item in complete.items():
   if source in old:
    assert all(old[source].get(k)==v for k,v in item.items()),source;unchanged+=1;continue
   assert item['returncode']==0
   assert sha(item['log_path'])==item['log_sha256'];text=(ROOT/item['log_path']).read_text()
   assert 'error:'not in text and 'sorryAx'not in text
   gates={n:{x.strip()for x in raw.split(',')}for n,raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",text,re.S)}
   assert gates and all(v<=STD for v in gates.values())
   assert gates=={n:set(v)for n,v in item['exact_public_axiom_gates'].items()}
   v=dict(item);v['source_sha256']=sha(source);v['olean_sha256']=sha(item['olean_path']);delta[source]=v
  rejections={}
  for source,item in failed.items():
   assert sha(item['log_path'])==item['log_sha256'];assert 'sorryAx'in(ROOT/item['log_path']).read_text()
   v=dict(item);v['source_sha256']=sha(source);v['olean_present']=(ROOT/item['olean_path']).exists()
   if v['olean_present']:v['olean_sha256']=sha(item['olean_path'])
   rejections[source]=v
  retries=[]
  for path in sorted((ROOT/'results/sl3_F_2'/retrydir).glob('retry_*_12gb.json')):
   data=json.loads(path.read_text());assert data['status'].endswith('LEAN_PASS')and data['new_native_premises']==0
   for source,item in data['rebuilt_objects_and_logs'].items():
    assert source in failed and source not in complete
    assert sha(source)==data['formal_source_hashes'][source]
    assert sha(item['olean_path'])==item['olean_sha256']and sha(item['log_path'])==item['log_sha256']
   retries.append(dict(receipt_path=str(path.relative_to(ROOT)),receipt_sha256=sha(path.relative_to(ROOT)),case=data['literal_representative_case']))
  snapshot[family]=dict(prior_successful_literals=base,controller_successful_literal_total=base+len(complete),
   accepted_literal_total_including_unchanged_retries=base+len(complete)+len(retries),
   accepted_unchanged_retries=retries,unchanged_prior_snapshot_successes=unchanged,
   new_successes_since_prior_snapshot=len(delta),new_completed_objects_and_logs=delta,
   workers=workers,rejected_original_failures=len(failed),failed_records=rejections,
   complete_actual_family_collection_proved=False)
 for key,path in [
  ('upper8_arithmetic','lean/sl3_F_2/semisimple_minimal12_point_upper8_18/arithmetic_verification.json'),
  ('actual_upper8','lean/sl3_F_2/semisimple_minimal12_point_upper8_18/verification.json')]:
  d=json.loads((ROOT/path).read_text());assert d['status'].endswith('LEAN_PASS')and d['new_native_premises']==0
  snapshot[key]=dict(receipt_path=path,receipt_sha256=sha(path),status=d['status'],fresh_sources_compiled=d['fresh_sources_compiled'])
 snapshot['mem_available']=next(l for l in Path('/proc/meminfo').read_text().splitlines()if l.startswith('MemAvailable:'))
 p=ROOT/'results/sl3_F_2/semisimple_minimal12_exclusion18'/('PARTIAL_LEAN_COUNT_SNAPSHOT_'+now.strftime('%Y%m%d_%H%M%S')+'.json')
 assert not p.exists();p.write_text(json.dumps(snapshot,indent=2)+'\n')
 print(json.dumps(dict(path=str(p.relative_to(ROOT)),sha256=sha(p.relative_to(ROOT)),sampled_utc=snapshot['sampled_utc'],
  genuine=snapshot['genuine2240']['accepted_literal_total_including_unchanged_retries'],
  augmented=snapshot['augmented384']['accepted_literal_total_including_unchanged_retries'],
  rejected_genuine=snapshot['genuine2240']['rejected_original_failures'],rejected_augmented=snapshot['augmented384']['rejected_original_failures'])))

if __name__=='__main__':main()
