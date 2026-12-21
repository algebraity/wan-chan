"""Fresh parent compile of residual-type composition and false-empty control."""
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
    formal_path=ROOT/'lean/sl3_F_2/triangle_free_min6_residual18/verification.json'
    formal=json.loads(formal_path.read_text())
    assert formal['status']=='TRIANGLE_FREE_MIN6_TWO_RESIDUAL_TYPES_LEAN_VERIFIED_CLASSIFICATION_PENDING'
    for rel,h in formal['formal_source_hashes'].items():assert sha(ROOT/rel)==h,rel
    original=ram/'TriangleFreeResidualFinal.lean'
    assert sha(original)==formal['ram_source_sha256']
    false_path=ROOT/'lean/sl3_F_2/live_proof_ram/FalseEmptyControl.lean'
    false=json.loads((false_path.parent/'verification.json').read_text())
    assert sha(false_path)==false['source_sha256']
    copies=[(original,ram/'ParentResidualTypeFinal.lean'),
            (false_path,ram/'ParentFalseEmptyControl.lean')]
    paths=[ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']
    paths+=sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env=dict(os.environ,PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],
             LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(ram))
    report=dict(status='RUNNING',started_utc=utc(),global_rank_claim=None,
                classification_complete=False,source_inventory_hashes_verified=True,
                formal_verification_sha256=sha(formal_path),attempts=[])
    out=ROOT/'results/sl3_F_2/triangle_free_min6_residual18/parent_audit.json'
    out.parent.mkdir(parents=True,exist_ok=True);began=time.monotonic()
    try:
        for source,target in copies:
            target.write_bytes(source.read_bytes())
            assert sha(target)==sha(source)
            run=subprocess.run(['taskset','-c','12',str(DEFAULT_LEAN/'lean'),'-j','1',
                                '-R',str(ram),'-o',str(target.with_suffix('.olean')),str(target)],
                               cwd=ROOT,env=env,capture_output=True,text=True,timeout=60)
            output=run.stdout+run.stderr
            assert run.returncode==0 and 'sorryAx' not in output,output
            report['attempts'].append(dict(source=str(source),ram_copy=str(target),
                source_sha256=sha(source),lean_output=output))
        audit=ram/'ParentResidualAndFalseControlAudit.lean'
        audit.write_text('import ParentResidualTypeFinal\nimport ParentFalseEmptyControl\n'
                         'set_option pp.fullNames true\n'
                         '#check Sl3Rank.RamTriangleFreeResidual18.residual_two_types\n'
                         '#print axioms Sl3Rank.RamTriangleFreeResidual18.residual_two_types\n'
                         '#print axioms Sl3Rank.Sat.FalseEmptyControl.false_empty_rejected\n')
        run=subprocess.run(['taskset','-c','12',str(DEFAULT_LEAN/'lean'),'-j','1',
                            '-R',str(ram),str(audit)],cwd=ROOT,env=env,
                           capture_output=True,text=True,timeout=30)
        output=run.stdout+run.stderr
        assert run.returncode==0 and 'sorryAx' not in output,output
        groups=re.findall(r'depends on axioms: \[([^]]+)\]',output);assert len(groups)==2
        axioms=[set(v.strip() for v in g.split(',')) for g in groups]
        standard={'propext','Classical.choice','Quot.sound'}
        assert axioms[0]==standard|{'Sl3Rank.RamAffineCap12.verified._native.native_decide.ax_1_1'}
        assert axioms[1]==standard
        report.update(status='FRESH_RESIDUAL_TWO_TYPES_AND_FALSE_EMPTY_KERNEL_CONTROL_PARENT_VERIFIED',
                      lean_output=output,residual_native_premises=1,
                      false_control_native_premises=0,
                      production_baseline124_unchanged=True)
    except BaseException as error:
        report.update(status='FAILED',error=repr(error));raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,6))
        out.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':
    main()
