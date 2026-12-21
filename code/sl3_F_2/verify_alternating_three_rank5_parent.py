"""Fresh semantic and exact-axiom audit of the binary Alt3 foundation."""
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
    formal_path = REPO / 'lean/sl3_F_2/alternating_three_rank5_F2/verification.json'
    formal = json.loads(formal_path.read_text())
    assert formal['status'] == 'ORDINARY_BINARY_ALTERNATING_THREE_TENSOR_RANK_EQ_FIVE_LEAN_VERIFIED'
    for rel, digest in formal['formal_source_hashes'].items():
        assert sha(REPO / rel) == digest, rel
    source_files = {str(p.relative_to(REPO)) for p in formal_path.parent.glob('*.lean')}
    assert source_files == set(formal['formal_source_hashes'])
    ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    assert ram.is_dir()
    source = ram / 'ParentAlternatingThreeRankFive.lean'
    source.write_text('''import sl3_F_2.alternating_three_rank5_F2.Main
set_option pp.fullNames true
namespace Sl3Rank.ParentAlternatingThree
theorem exact_rank : AltThree.tensor.rank = 5 := AltThree.rank_eq_five
theorem arbitrary_generators_floor {r : ℕ}
    (a b : Fin r → AltThree.V3)
    (h : AltThree.altSpace ≤ AltThree.productSpan a b) :
    5 ≤ Module.finrank F2 (AltThree.productSpan a b) :=
  AltThree.productSpan_dim_ge_five a b h
#print axioms exact_rank
#print axioms arbitrary_generators_floor
end Sl3Rank.ParentAlternatingThree
''')
    paths = [ram, REPO / 'lean/.lake/build/lib/lean', DEFAULT_MATHLIB / '.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, PATH=str(DEFAULT_LEAN) + ':' + os.environ['PATH'],
               LEAN_PATH=':'.join(map(str, paths)), TMPDIR=str(ram), PYTHONDONTWRITEBYTECODE='1')
    target = REPO / 'results/sl3_F_2/alternating_three_rank5_F2/parent_audit.json'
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
        upper = list(zip([2, 5, 4, 3, 7], [1, 6, 2, 5, 4], [6, 1, 5, 2, 3]))
        for i in range(3):
            for j in range(3):
                for k in range(3):
                    value = sum(((a >> i) & 1) * ((b >> j) & 1) * ((c >> k) & 1)
                                for a, b, c in upper) % 2
                    assert value == ((codes[i] >> (3 * j + k)) & 1)
        assert sha(formal_path) == report['formal_verification_sha256']
        for rel, digest in formal['formal_source_hashes'].items():
            assert sha(REPO / rel) == digest, rel
        report.update(status='ORDINARY_ALT3_RANK_FIVE_AND_ARBITRARY_SPAN_STANDARD3_PARENT_PASS',
                      Lean_exit_code=0, Lean_output=output, exact_rank=5,
                      source_files_checked=len(source_files), explicit_upper_coefficients_checked=27,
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
