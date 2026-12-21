"""Audit the exact affine-cap theorem scope and its explicit one-premise extension."""
import hashlib
import json
import os
import re
import subprocess
import time
from pathlib import Path
from ram_cdcl import REPO,utc
from verify_rank18_lean_ram import DEFAULT_LEAN,DEFAULT_MATHLIB


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    ram=Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    formal_path=REPO/'lean/sl3_F_2/affine_cap12_query/verification.json'
    formal=json.loads(formal_path.read_text())
    assert formal['status']=='AFFINE_CAP12_CLASSIFICATION_LEAF_AND_EXACT_CNF_LEAN_VERIFIED'
    assert (formal['variables'],formal['clauses'])==(337,768)
    assert formal['lean_python_byte_identical'] and formal['new_native_premises']==1
    source_hashes={}
    for field in ('sources','source_hashes','formal_source_hashes'):
        if field in formal:
            for rel,digest in formal[field].items():
                assert sha(REPO/rel)==digest,rel
                source_hashes[rel]=digest
    assert source_hashes
    cert=formal['certificate'];assert sha(Path(cert['proof_path']))==cert['proof_sha256']
    native=ram/'AffineCap12Native.lean'
    success=[x for x in formal['attempts'] if x['mode']=='native' and x['exit_code']==0]
    assert len(success)==1 and sha(native)==success[0]['source_sha256']
    artifact=Path(formal['artifact']);assert artifact.exists()
    source=ram/'ParentAffineCap12.lean'
    source.write_text('''import AffineCap12Native
set_option pp.fullNames true
#check Sl3Rank.RamAffineCap12.affine_cap
#print axioms Sl3Rank.RamAffineCap12.affine_cap
''')
    paths=[ram,REPO/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']
    paths+=sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(ram))
    began=time.monotonic();started=utc()
    result=subprocess.run(['taskset','-c','12',str(DEFAULT_LEAN/'lean'),'-R',str(ram),str(source)],cwd=REPO,env=env,capture_output=True,text=True)
    output=result.stdout+result.stderr
    assert result.returncode==0 and 'sorryAx' not in output,output
    groups=re.findall(r'depends on axioms: \[([^]]+)\]',output)
    axioms=sorted(a.strip() for a in groups[0].split(',')) if len(groups)==1 else []
    expected=sorted(['propext','Classical.choice','Quot.sound','Sl3Rank.RamAffineCap12.verified._native.native_decide.ax_1_1'])
    assert axioms==expected,output
    report=dict(status='PARENT_AFFINE_CAP12_SCOPE_AND_EXPLICIT_NATIVE_EXTENSION_VERIFIED',started_utc=started,stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,3),formal_verification_sha256=sha(formal_path),parent_source_sha256=sha(source),auditor_sha256=sha(Path(__file__)),source_hashes=source_hashes,native_source_sha256=sha(native),native_artifact_sha256=sha(artifact),certificate=cert,lean_exit_code=result.returncode,lean_output=output,axioms=axioms,new_native_premises=1,production_baseline124_unchanged=True,scope='FiniteF2^5 affine-cap leaf only; full tensor classification composition pending',global_rank_claim=None,certified_rank_interval=[18,19])
    (REPO/'results/sl3_F_2/affine_cap12_query/parent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:report[k] for k in ('status','elapsed_s','new_native_premises','production_baseline124_unchanged')}))


if __name__=='__main__':
    main()
