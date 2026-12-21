"""Fresh semantic and exact-axiom audit of all binary one-row Alt3 projections."""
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
    formal_path = REPO / 'lean/sl3_F_2/alternating_three_projection_rank2_F2/verification.json'
    formal = json.loads(formal_path.read_text())
    assert formal['status'] == 'ALL_BINARY_ONE_ROW_ALT3_PROJECTIONS_RANK_GE_TWO_LEAN_VERIFIED'
    for rel, digest in formal['formal_source_hashes'].items():
        assert sha(REPO / rel) == digest, rel
    source_files = {str(p.relative_to(REPO)) for p in formal_path.parent.glob('*.lean')}
    assert source_files == set(formal['formal_source_hashes'])
    ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    assert ram.is_dir()
    source = ram / 'ParentAlternatingThreeProjectionTwo.lean'
    source.write_text('''import sl3_F_2.alternating_three_projection_rank2_F2.Main
set_option pp.fullNames true
namespace Sl3Rank.ParentAlternatingOneProjection
open AltThree.ProjectionOne
theorem all_rows (a : ℕ) (ha0 : 0<a) (ha : a<8) :
    2 ≤ (projectedTensor a).rank := rank_ge_two a ha0 ha
theorem canonical_exact : (projectedTensor 1).rank=2 := canonical_rank_eq_two
#print axioms all_rows
#print axioms canonical_exact
end Sl3Rank.ParentAlternatingOneProjection
''')
    paths = [ram, REPO / 'lean/.lake/build/lib/lean', DEFAULT_MATHLIB / '.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, PATH=str(DEFAULT_LEAN) + ':' + os.environ['PATH'],
               LEAN_PATH=':'.join(map(str, paths)), TMPDIR=str(ram), PYTHONDONTWRITEBYTECODE='1')
    target = REPO / 'results/sl3_F_2/alternating_three_projection_rank2_F2/parent_audit.json'
    target.parent.mkdir(parents=True, exist_ok=True)
    report = dict(status='RUNNING', started_utc=utc(), global_rank_claim=None,
                  formal_verification_sha256=sha(formal_path),
                  parent_source_sha256=sha(source), parent_auditor_sha256=sha(Path(__file__)))
    start = time.monotonic()
    target.write_text(json.dumps(report, indent=2) + '\n')
    try:
        result = subprocess.run(['taskset', '-c', '12', str(DEFAULT_LEAN / 'lean'),
                                 '-j', '1', '-R', str(ram), str(source)],
                                cwd=REPO, env=env, capture_output=True, text=True, timeout=120)
        output = result.stdout + result.stderr
        assert result.returncode == 0 and 'sorryAx' not in output, output
        sets = [set(v.strip() for v in group.split(','))
                for group in re.findall(r'depends on axioms: \[([^]]+)\]', output)]
        standard = {'propext', 'Classical.choice', 'Quot.sound'}
        assert len(sets) == 2 and all(s == standard for s in sets), output
        # Direct coefficient check in packed row-major coordinates, independent
        # of a solver and of any abstract rank statement.
        codes = [10, 68, 160]
        upper = list(zip([1, 2], [1, 1], [2, 4]))
        for i in range(3):
            for j in range(1):
                for k in range(3):
                    value = sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                                for a, b, c in upper) % 2
                    assert value == ((codes[i] >> (3 * j + k)) & 1)
        assert sha(formal_path) == report['formal_verification_sha256']
        for rel, digest in formal['formal_source_hashes'].items():
            assert sha(REPO / rel) == digest, rel
        report.update(status='ALL_ONE_ROW_ALT3_PROJECTIONS_RANK_TWO_STANDARD3_PARENT_PASS',
                      Lean_exit_code=0, Lean_output=output, canonical_exact_rank=2, nonzero_row_maps=7,
                      source_files_checked=len(source_files), explicit_upper_coefficients_checked=9,
                      arbitrary_generator_count=True, zero_and_repeated_generators_allowed=True,
                      qualified_axioms=sorted(standard), new_native_premises=0,
                      full_actual_FLAG_completion_pending=True, production_admitted=False)
    except BaseException as error:
        report.update(status='FAILED', error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(), elapsed_s=round(time.monotonic() - start, 6))
        target.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: v for k, v in report.items() if k != 'Lean_output'}, indent=2))


if __name__ == '__main__':
    main()
