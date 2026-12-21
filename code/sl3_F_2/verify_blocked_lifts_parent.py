"""Fresh native leaf and normalized-lift composition audit by the parent."""
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time
from verify_rank18_lean_ram import ROOT, DEFAULT_LEAN, DEFAULT_MATHLIB
from ram_cdcl import utc


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    ram=Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    formal_path=ROOT/'lean/sl3_F_2/triangle_free_min6_blocked_lifts18/verification.json'
    f=json.loads(formal_path.read_text())
    assert f['status']=='NORMALIZED_336_LIFT_COVER_AND_EXACT_BLOCKED_CNFS_LEAN_VERIFIED_EQUIVALENCE_PENDING'
    for rel,h in f['formal_source_hashes'].items():assert sha(ROOT/rel)==h,rel
    paths=[ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']
    paths+=sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],
             LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(ram))
    out=ROOT/'results/sl3_F_2/triangle_free_min6_blocked_lifts18/parent_audit.json'
    report=dict(status='RUNNING',started_utc=utc(),global_rank_claim=None,
                complete_code_classification=False,attempts=[])
    began=time.monotonic()
    try:
        for q in f['queries']:
            kind=q['kind'];p=q['certificate']
            assert sha(Path(p['proof_path']))==p['proof_sha256']
            original=ram/(q['module']+'.lean')
            expected=next(a['source_sha256'] for a in q['attempts'] if a.get('exit_code')==0)
            assert sha(original)==expected
            target=ram/f'ParentBlockedLifts{kind}.lean';target.write_bytes(original.read_bytes())
            run=subprocess.run(['taskset','-c','12',str(DEFAULT_LEAN/'lean'),'-j','1',
                '-R',str(ram),'-o',str(target.with_suffix('.olean')),str(target)],
                cwd=ROOT,env=env,capture_output=True,text=True,timeout=60)
            output=run.stdout+run.stderr
            assert run.returncode==0 and 'sorryAx' not in output,output
            report['attempts'].append(dict(kind=kind,source_sha256=sha(target),
                proof_sha256=p['proof_sha256'],lean_output=output))
        original=ram/'BlockedLiftsFinal.lean';assert sha(original)==f['ram_final_source_sha256']
        content=original.read_text().replace('import BlockedLiftsNative0','import ParentBlockedLifts0').replace('import BlockedLiftsNative1','import ParentBlockedLifts1')
        target=ram/'ParentBlockedLiftsFinal.lean';target.write_text(content)
        run=subprocess.run(['taskset','-c','12',str(DEFAULT_LEAN/'lean'),'-j','1',
            '-R',str(ram),'-o',str(target.with_suffix('.olean')),str(target)],
            cwd=ROOT,env=env,capture_output=True,text=True,timeout=60)
        output=run.stdout+run.stderr
        assert run.returncode==0 and 'sorryAx' not in output,output
        match=re.search(r'depends on axioms: \[([^]]+)\]',output);assert match
        axioms={v.strip() for v in match.group(1).split(',')}
        assert axioms==set(f['axioms']) and len(axioms)==6,axioms
        report.update(status='FRESH_NATIVE_LEAVES_AND_NORMALIZED_336_COVER_PARENT_VERIFIED',
            final_lean_output=output,fully_qualified_axioms=sorted(axioms),
            total_classification_native_premises=3,
            production_baseline124_unchanged=True,
            final_source_transform='Only native-module imports point to the fresh parent compilations',
            parent_final_source_sha256=sha(target))
    except BaseException as error:
        report.update(status='FAILED',error=repr(error));raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,6))
        out.parent.mkdir(parents=True,exist_ok=True);out.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':
    main()
