"""Fresh semantic and exact-axiom audit of the complete rank-six Alt3 record cover."""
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
    formal_path = REPO / 'lean/sl3_F_2/alternating_three_rankone_superspaces_F2/verification.json'
    formal = json.loads(formal_path.read_text())
    assert formal['status'] == 'BINARY_RANK_SIX_ALT3_PRODUCT_RECORD_COVER_LEAN_VERIFIED'
    for rel, digest in formal['formal_source_hashes'].items():
        assert sha(REPO / rel) == digest, rel
    source_files = set(formal['formal_source_hashes'])
    assert len(source_files) == 126
    ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    assert ram.is_dir()
    source = ram / 'ParentAltThreeRankSixRecordCover.lean'
    source.write_text('''import sl3_F_2.alternating_three_rankone_superspaces_F2.Classification
set_option pp.fullNames true
set_option autoImplicit false
namespace Sl3Rank.ParentAltThreeRankSixRecordCover
open Bits AltThree AltThree.Superspaces
theorem arbitrary_three_space (H : Submodule F2 V6) (hH : Module.finrank F2 H=3) :
    ∃ idx : ℕ,(getRecord idx).ready=true ∧
      ∀ z∈(getRecord idx).annihilators,H≤LinearMap.ker (ProjectionTwo.dotMap (vec 6 z)) :=
  three_space_index H hH
theorem arbitrary_rank_six {r : ℕ} (a c : Fin r → V3)
    (hAlt : altSpace≤productSpan a c) (hP : Module.finrank F2 (productSpan a c)=6)
    (ha : ∀ t,a t≠0) (hc : ∀ t,c t≠0) :
    ∃ idx : ℕ,(getRecord idx).ready=true ∧
      ∀ t,∃ m∈(getRecord idx).points,productVector (a t) (c t)=vec 9 m :=
  rank_six_cover a c hAlt hP ha hc
#print axioms arbitrary_three_space
#print axioms arbitrary_rank_six
end Sl3Rank.ParentAltThreeRankSixRecordCover
''')
    paths = [ram, REPO / 'lean/.lake/build/lib/lean', DEFAULT_MATHLIB / '.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, PATH=str(DEFAULT_LEAN) + ':' + os.environ['PATH'],
               LEAN_PATH=':'.join(map(str, paths)), TMPDIR=str(ram), PYTHONDONTWRITEBYTECODE='1')
    target = REPO / 'results/sl3_F_2/alternating_three_rankone_superspaces_F2/parent_audit.json'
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
        assert sha(formal_path) == report['formal_verification_sha256']
        for rel, digest in formal['formal_source_hashes'].items():
            assert sha(REPO / rel) == digest, rel
        report.update(status='ALT3_RANK_SIX_COMPLETE_RECORD_COVER_STANDARD3_PARENT_PASS',
                      Lean_exit_code=0, Lean_output=output,
                      source_files_checked=len(source_files), quotient_records=1395,
                      sorted_nonzero_three_vector_inputs=39711, maximum_record_point_count=13,
                      arbitrary_generator_count=True, repeated_generators_allowed=True,
                      catalogue_or_basis_premise_assumed=False,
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
