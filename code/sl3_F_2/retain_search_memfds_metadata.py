"""Retain new live-search RAM inodes using source/process metadata only.

No proof, axiom or log body is read. Formula hashes in observations are
controller reports; this keeper makes no independent byte-authentication claim.
"""
from pathlib import Path
from datetime import datetime, timezone
import argparse,hashlib,json,os,time

ROOT=Path(__file__).resolve().parents[2]
NAMES={'compressed_proof':'sl3-live-proof-gzip','authenticated_axioms':'sl3-live-authenticated-axioms',
       'solver_log':'sl3-live-solver-log','checker_log':'sl3-live-checker-log'}
def now():return datetime.now(timezone.utc).isoformat()
def sha(p):
    assert not str(p).startswith('/proc/')
    return hashlib.sha256(p.read_bytes()).hexdigest()
def identity(pid):
    f=Path(f'/proc/{pid}/stat').read_text().rsplit(')',1)[1].split()
    assert f[0]!='Z'
    return dict(pid=pid,start_ticks=int(f[19]))

def main():
    ap=argparse.ArgumentParser();ap.add_argument('--search',type=Path,action='append',required=True)
    for name in ('out','status','release'):ap.add_argument('--'+name,type=Path,required=True)
    a=ap.parse_args();assert len(a.search)==2 and len(set(a.search))==2
    assert not a.out.exists() and not a.status.exists() and not a.release.exists()
    opened=[];records=[];keeper=identity(os.getpid())
    try:
        for home in a.search:
            launch=json.loads((home/'launch.json').read_text())
            assert launch['launcher_sha256']==sha(ROOT/'.work/sl3_F_2/launch_retained_epoch21_seed25_26_20261016.py')
            for name,h in launch['unchanged_driver_source_pins'].items():assert sha(ROOT/'code/sl3_F_2'/name)==h
            assert launch['manifest_sha256']==sha(ROOT/'.work/sl3_F_2/admitted_tau18.json')
            with (home/'events.jsonl').open() as f:start=json.loads(next(f))['start']
            assert start['status']=='RUNNING' and start['rank']==18 and start['seed']==launch['seed']
            ids={role:identity(start[role]) for role in ('controller_pid','solver_pid','checker_pid')}
            assert ids['controller_pid']==dict(pid=launch['controller_pid'],start_ticks=launch['controller_start_ticks'])
            assert os.sched_getaffinity(start['solver_pid'])=={launch['solver_cpu']}
            assert os.sched_getaffinity(start['checker_pid'])=={launch['checker_cpu']}
            files={}
            for role,name in NAMES.items():
                found=[p for p in Path(f"/proc/{start['controller_pid']}/fd").iterdir() if f'memfd:{name} ' in str(p.readlink())]
                assert found and len({(p.stat().st_dev,p.stat().st_ino) for p in found})==1
                original=min(found,key=lambda p:int(p.name));fd=os.open(original,os.O_RDONLY);opened.append(fd);s=os.fstat(fd)
                info=dict(z.split(':',1) for z in Path(f'/proc/{os.getpid()}/fdinfo/{fd}').read_text().splitlines())
                assert int(info['pos'])==0 and int(info['flags'].strip(),8)&os.O_ACCMODE==os.O_RDONLY
                files[role]=dict(keeper_path=f'/proc/{os.getpid()}/fd/{fd}',original_path=str(original),
                    device=s.st_dev,inode=s.st_ino,bytes_at_launch=s.st_size,descriptor=fd,read_only=True)
            records.append(dict(seed=start['seed'],source_status=str((home/'status.json').resolve()),original_processes=ids,
                source_launch_sha256=sha(home/'launch.json'),files=files))
        assert {r['seed'] for r in records}=={25,26}
        out=dict(status='READ_ONLY_SEARCH_EVIDENCE_MEMFDS_RETAINED_METADATA_ONLY',started_utc=now(),
            keeper_process=keeper,source_sha256=sha(Path(__file__)),release_marker=str(a.release.resolve()),searches=records,
            proof_axiom_and_log_body_bytes_read=0,body_bytes_written_or_copied=0,original_capture_offsets_changed=False,
            controller_formula_hash_not_independently_rehashed=True,terminal_proof_validation_performed=False,global_rank_claim=None)
        a.out.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2),flush=True)
        while not a.release.exists():
            observations=[]
            for r in records:
                try:s=json.loads(Path(r['source_status']).read_text());state={k:s.get(k) for k in ('seed','status','epoch','cnf_sha256','observed_utc')}
                except (OSError,ValueError):state=dict(status='ADMISSION_OR_OBSERVATION_PENDING')
                files={role:dict(bytes=os.fstat(e['descriptor']).st_size,device=e['device'],inode=e['inode']) for role,e in r['files'].items()}
                observations.append(dict(seed=r['seed'],reported_search=state,retained_files=files))
            tmp=a.status.with_suffix('.tmp');tmp.write_text(json.dumps(dict(status='SEARCH_EVIDENCE_REFERENCES_ALIVE',
                observed_utc=now(),keeper_process=keeper,searches=observations,global_rank_claim=None),indent=2)+'\n');tmp.replace(a.status)
            for _ in range(10):
                if a.release.exists():break
                time.sleep(1)
    finally:
        for fd in opened:os.close(fd)

if __name__=='__main__':main()
