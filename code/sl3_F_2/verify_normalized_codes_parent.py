"""Independently recompile the selected-code normalization bridge in RAM."""
import hashlib
import json
import os
import re
import subprocess
import tempfile
import time
from pathlib import Path
from ram_cdcl import REPO, utc
from verify_rank18_lean_ram import DEFAULT_LEAN, DEFAULT_MATHLIB


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    verification = REPO/'lean/sl3_F_2/rank4_low_direction18/verification.json'
    formal = json.loads(verification.read_text())
    assert formal['status'] == 'INTRINSIC_OBSTRUCTIONS_AND_INVERTIBLE_NORMALIZATION_LEAN_VERIFIED_CLASSIFICATION_PENDING'
    assert not formal['classification_complete'] and not formal['actual_rank4_low_direction_theorem_complete']
    for rel,digest in formal['sources'].items():
        assert sha(REPO/rel)==digest,rel
    prior = json.loads((REPO/'results/sl3_F_2/rank4_low_direction18/parent_intrinsic_audit.json').read_text())
    assert prior['axiom_count_per_theorem']==3
    for code in (19,20):
        artifact=REPO/f'lean/.lake/build/lib/lean/sl3_F_2/code{code}_tight_domain_obstruction18/Main.olean'
        assert sha(artifact)==prior['theorems'][str(code)]['main_olean_sha256']
    ram=Path(tempfile.mkdtemp(prefix='sl3-parent-normalized-',dir='/dev/shm'))
    # Lean resolves a package prefix from its first search root. Mirror the
    # existing sl3_F_2 modules while overriding only the two fresh bridge files.
    package=ram/'sl3_F_2';package.mkdir()
    existing=REPO/'lean/.lake/build/lib/lean/sl3_F_2'
    for child in existing.iterdir():
        if child.name!='rank4_low_direction18':
            (package/child.name).symlink_to(child,target_is_directory=child.is_dir())
    override=package/'rank4_low_direction18';override.mkdir()
    for child in (existing/'rank4_low_direction18').iterdir():
        if child.stem not in ('Normalize','Obstructions'):
            (override/child.name).symlink_to(child,target_is_directory=child.is_dir())
    paths=[ram,REPO/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']
    paths+=sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(ram))
    started=utc(); began=time.monotonic(); logs=[]
    for name in ('Normalize','Obstructions'):
        original=REPO/f'lean/sl3_F_2/rank4_low_direction18/{name}.lean'
        target=ram/f'sl3_F_2/rank4_low_direction18/{name}.lean'
        target.parent.mkdir(parents=True,exist_ok=True);target.write_bytes(original.read_bytes())
        result=subprocess.run(['taskset','-c','12',str(DEFAULT_LEAN/'lean'),'-R',str(ram),'-o',str(target.with_suffix('.olean')),str(target)],cwd=REPO,env=env,capture_output=True,text=True)
        output=result.stdout+result.stderr
        assert result.returncode==0,output
        assert 'sorryAx' not in output and 'native_decide.ax' not in output
        logs.append(dict(module=name,exit_code=result.returncode,output=output,source_sha256=sha(target),olean_sha256=sha(target.with_suffix('.olean'))))
    source=ram/'ParentNormalizedTwoCodes.lean'
    source.write_text('''import sl3_F_2.rank4_low_direction18.Obstructions
set_option pp.fullNames true
#check Sl3Rank.CodeNormalization.exclude_normalized_code19
#check Sl3Rank.CodeNormalization.exclude_normalized_code20
#print axioms Sl3Rank.CodeNormalization.exclude_normalized_code19
#print axioms Sl3Rank.CodeNormalization.exclude_normalized_code20
''')
    result=subprocess.run(['taskset','-c','12',str(DEFAULT_LEAN/'lean'),'-R',str(ram),str(source)],cwd=REPO,env=env,capture_output=True,text=True)
    output=result.stdout+result.stderr
    assert result.returncode==0,output
    groups=re.findall(r'depends on axioms: \[([^]]+)\]',output)
    expected=sorted(['propext','Classical.choice','Quot.sound'])
    assert len(groups)==2 and all(sorted(a.strip() for a in g.split(','))==expected for g in groups)
    report=dict(status='PARENT_NORMALIZED_CODE19_CODE20_BRIDGES_STANDARD_ONLY_RECOMPILED',started_utc=started,stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,3),formal_verification_sha256=sha(verification),parent_source_sha256=sha(source),auditor_sha256=sha(Path(__file__)),axioms=expected,axiom_count_per_theorem=3,compile_logs=logs,lean_output=output,source_hashes=formal['sources'],ram_artifacts=str(ram),complete_actual_classification_instantiated=False,global_rank_claim=None,certified_rank_interval=[18,19])
    path=REPO/'results/sl3_F_2/rank4_low_direction18/parent_normalization_audit.json'
    path.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:report[k] for k in ('status','started_utc','stopped_utc','elapsed_s','axiom_count_per_theorem')}))


if __name__=='__main__':
    main()
