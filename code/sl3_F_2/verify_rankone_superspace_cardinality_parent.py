"""Fresh generic six-point theorem audit, including frozen dependencies."""
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import time

from ram_cdcl import REPO, utc
from verify_rank18_lean_ram import DEFAULT_LEAN, DEFAULT_MATHLIB


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    formal_path = REPO / 'lean/sl3_F_2/rankone_superspace_cardinality_F2/verification.json'
    dependency_path = REPO / 'lean/sl3_F_2/alternating_three_rank5_F2/verification.json'
    formal = json.loads(formal_path.read_text())
    assert formal['status'] == 'BINARY_DIMENSION_FIVE_ALTERNATING_SUPERSPACE_SIX_RANKONE_POINT_BOUND_LEAN_VERIFIED'
    parent = json.loads((REPO / 'results/sl3_F_2/alternating_three_rank5_F2/parent_audit.json').read_text())
    assert sha(dependency_path) == parent['formal_verification_sha256']
    for package in (formal, json.loads(dependency_path.read_text())):
        for rel, digest in package['formal_source_hashes'].items():
            assert sha(REPO / rel) == digest, rel
    ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    source = ram / 'ParentRankOneSuperspaceCardinality.lean'
    source.write_text('''import sl3_F_2.rankone_superspace_cardinality_F2.Main
set_option pp.fullNames true
namespace Sl3Rank.ParentRankOneCardinality
theorem bound (P : Submodule F2 AltThree.V9)
    (h : AltThree.altSpace ≤ P) (hP : Module.finrank F2 P = 5) :
    (AltThree.rankOnePoints P).card ≤ 6 :=
  AltThree.dimension_five_rankOnePoints_le_six P h hP
#print axioms bound
end Sl3Rank.ParentRankOneCardinality
''')
    paths = [ram, REPO / 'lean/.lake/build/lib/lean', DEFAULT_MATHLIB / '.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, PATH=str(DEFAULT_LEAN) + ':' + os.environ['PATH'],
               LEAN_PATH=':'.join(map(str, paths)), TMPDIR=str(ram), PYTHONDONTWRITEBYTECODE='1')
    target = REPO / 'results/sl3_F_2/rankone_superspace_cardinality_F2/parent_audit.json'
    target.parent.mkdir(parents=True, exist_ok=True)
    report = dict(status='RUNNING', started_utc=utc(), global_rank_claim=None,
                  formal_verification_sha256=sha(formal_path),
                  dependency_verification_sha256=sha(dependency_path),
                  parent_source_sha256=sha(source), parent_auditor_sha256=sha(Path(__file__)))
    start = time.monotonic()
    try:
        result = subprocess.run(['taskset', '-c', '12', str(DEFAULT_LEAN / 'lean'),
                                 '-j', '1', '-R', str(ram), str(source)],
                                cwd=REPO, env=env, capture_output=True, text=True, timeout=120)
        output = result.stdout + result.stderr
        assert result.returncode == 0 and 'sorryAx' not in output, output
        groups = re.findall(r'depends on axioms: \[([^]]+)\]', output)
        assert len(groups) == 1
        axioms = {v.strip() for v in groups[0].split(',')}
        assert axioms == {'propext', 'Classical.choice', 'Quot.sound'}, output
        assert sha(formal_path) == report['formal_verification_sha256']
        report.update(status='GENERIC_DIMENSION_FIVE_SIX_POINT_STANDARD3_PARENT_PASS',
                      Lean_exit_code=0, Lean_output=output, qualified_axioms=sorted(axioms),
                      new_native_premises=0, superspace_enumeration_used=False,
                      rank_one_spanning_assumption=False, full_actual_FLAG_completion_pending=True,
                      production_admitted=False)
    except BaseException as error:
        report.update(status='FAILED', error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(), elapsed_s=round(time.monotonic() - start, 6))
        target.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: v for k, v in report.items() if k != 'Lean_output'}, indent=2))


if __name__ == '__main__':
    main()
