"""Independent artifact/axiom audit of both complete intrinsic code lemmas."""
import hashlib
import json
import os
import re
import subprocess
import time
from pathlib import Path

from ram_cdcl import REPO, utc
from verify_rank18_lean_ram import DEFAULT_LEAN, DEFAULT_MATHLIB


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    reports = {}
    for code in (19,20):
        folder = REPO/f'lean/sl3_F_2/code{code}_tight_domain_obstruction18'
        path = folder/'verification.json'
        report = json.loads(path.read_text())
        assert report['status'] == f'CODE{code}_INTRINSIC_TIGHT_DOMAIN_OBSTRUCTION_LEAN_VERIFIED'
        assert not report['sorry'] and report['new_native_axioms'] == 0
        for rel,digest in report['sources'].items():
            assert sha(REPO/rel) == digest,rel
        artifact = REPO/f'lean/.lake/build/lib/lean/sl3_F_2/code{code}_tight_domain_obstruction18/Main.olean'
        assert sha(artifact) == report['main_olean_sha256']
        assert sha(REPO/f'proofs/sl3_F_2/code{code}_tight_domain_obstruction18/data.json') == report['source_data_sha256']
        reports[str(code)] = dict(verification_sha256=sha(path),
                                  main_olean_sha256=sha(artifact),source_hashes=report['sources'])
    source = ram/'ParentIntrinsicTwoCodes.lean'
    source.write_text('''import sl3_F_2.code19_tight_domain_obstruction18.Main
import sl3_F_2.code20_tight_domain_obstruction18.Main
set_option pp.fullNames true
#check Sl3Rank.CodeTightDomains.Code19.impossible
#check Sl3Rank.CodeTightDomains.Code20.impossible
#print axioms Sl3Rank.CodeTightDomains.Code19.impossible
#print axioms Sl3Rank.CodeTightDomains.Code20.impossible
''')
    paths = [ram,REPO/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ,PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],
               LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(ram))
    began = time.monotonic()
    started = utc()
    result = subprocess.run(['taskset','-c','12',str(DEFAULT_LEAN/'lean'),
                             '-R',str(ram),str(source)],cwd=REPO,env=env,
                            capture_output=True,text=True)
    output = result.stdout+result.stderr
    assert result.returncode == 0,output
    assert 'sorryAx' not in output and 'native_decide.ax' not in output
    groups = re.findall(r'depends on axioms: \[([^]]+)\]',output)
    assert len(groups) == 2
    expected = sorted(['propext','Classical.choice','Quot.sound'])
    assert all(sorted(x.strip() for x in g.split(',')) == expected for g in groups)
    report = dict(status='PARENT_BOTH_INTRINSIC_CODE_THEOREMS_STANDARD_ONLY_VERIFIED',
                  started_utc=started,stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,3),
                  parent_source_sha256=sha(source),auditor_sha256=sha(Path(__file__)),
                  lean_exit_code=result.returncode,lean_output=output,
                  axioms=expected,axiom_count_per_theorem=3,theorems=reports,
                  complete_actual_classification_instantiated=False,
                  global_rank_claim=None,certified_rank_interval=[18,19])
    path = REPO/'results/sl3_F_2/rank4_low_direction18/parent_intrinsic_audit.json'
    path.write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps({k:report[k] for k in ('status','started_utc','stopped_utc','elapsed_s','axiom_count_per_theorem')}))


if __name__=='__main__':
    main()
