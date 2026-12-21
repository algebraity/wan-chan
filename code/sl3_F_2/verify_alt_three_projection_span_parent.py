"""Fresh source compilation and exact-axiom audit of binary Alt3 span floors."""
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
import time

from ram_cdcl import REPO, utc
from verify_rank18_lean_ram import DEFAULT_LEAN, DEFAULT_MATHLIB


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    package = Path('lean/sl3_F_2/alternating_three_projection_span_floors_F2')
    metadata = REPO / package / 'verification.json'
    formal = json.loads(metadata.read_text())
    assert formal['status'] == 'BINARY_PROJECTED_ALTERNATING_MATRIX_SPAN_FLOORS_LEAN_VERIFIED'
    sources = formal['formal_source_hashes']
    assert {str(p.relative_to(REPO)) for p in (REPO / package).glob('*.lean')} == set(sources)
    for rel, digest in sources.items():
        assert sha(REPO / rel) == digest, rel
    # Recompile these three sources in a fresh RAM module tree. Earlier frozen
    # foundations remain available in the established Lean environment.
    ram = Path(tempfile.mkdtemp(prefix='sl3-alt3-span-parent-', dir='/dev/shm'))
    module = ram / 'sl3_F_2/alternating_three_projection_span_floors_F2'
    module.mkdir(parents=True)
    old_ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    # Lean resolves a package prefix as a unit. Populate the fresh sl3_F_2
    # prefix with frozen dependency links, while keeping this package local.
    for base in [old_ram, REPO / 'lean/.lake/build/lib/lean']:
        if not (base / 'sl3_F_2').is_dir():
            continue
        for dependency in (base / 'sl3_F_2').iterdir():
            link = ram / 'sl3_F_2' / dependency.name
            if not link.exists():
                link.symlink_to(dependency, target_is_directory=dependency.is_dir())
    for name in ['Two', 'Maps', 'Main']:
        (module / (name + '.lean')).write_bytes((REPO / package / (name + '.lean')).read_bytes())
    parent = ram / 'ParentProjectedSpanFloors.lean'
    parent.write_text('''import sl3_F_2.alternating_three_projection_span_floors_F2.Main
set_option pp.fullNames true
set_option autoImplicit false
namespace Sl3Rank.ParentProjectedSpanFloors
open Bits AltThree AltThree.ProjectedSpanFloors
theorem all_two_rows {r : ℕ} (a b : ℕ) (ha0 : 0<a) (ha : a<8)
    (hb0 : 0<b) (hb : b<8) (hab : a≠b) (u v : Fin r → V3)
    (h : altSpace≤productSpan u v) :
    4≤Module.finrank F2 ((productSpan u v).map (twoRowMap (vec 3 a) (vec 3 b))) :=
  two_row_floor a b ha0 ha hb0 hb hab u v h
theorem all_one_rows (a : ℕ) (ha0 : 0<a) (ha : a<8) (Q : Submodule F2 V9)
    (h : altSpace≤Q) :
    2≤Module.finrank F2 (Q.map (oneRowMap (vec 3 a))) := one_row_floor a ha0 ha Q h
#print axioms all_two_rows
#print axioms all_one_rows
end Sl3Rank.ParentProjectedSpanFloors
''')
    paths = [ram, old_ram, REPO / 'lean/.lake/build/lib/lean',
             DEFAULT_MATHLIB / '.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, PATH=str(DEFAULT_LEAN) + ':' + os.environ['PATH'],
               LEAN_PATH=':'.join(map(str, paths)), TMPDIR=str(ram), PYTHONDONTWRITEBYTECODE='1')
    target = REPO / 'results/sl3_F_2/alternating_three_projection_span_floors_F2/parent_audit.json'
    target.parent.mkdir(parents=True, exist_ok=True)
    standard = {'propext', 'Classical.choice', 'Quot.sound'}
    report = dict(status='RUNNING', started_utc=utc(), global_rank_claim=None,
                  formal_verification_sha256=sha(metadata), parent_source_sha256=sha(parent),
                  parent_auditor_sha256=sha(Path(__file__)), ram_directory=str(ram),
                  fresh_source_compilations=[])
    start = time.monotonic()
    target.write_text(json.dumps(report, indent=2) + '\n')
    try:
        for name in ['Two', 'Maps', 'Main', 'ParentProjectedSpanFloors']:
            source = parent if name == 'ParentProjectedSpanFloors' else module / (name + '.lean')
            result = subprocess.run(['taskset', '-c', '12', str(DEFAULT_LEAN / 'lean'),
                                     '-j', '1', '-R', str(ram), '-o', str(source.with_suffix('.olean')),
                                     str(source)], cwd=REPO, env=env,
                                    capture_output=True, text=True, timeout=180)
            output = result.stdout + result.stderr
            assert result.returncode == 0 and 'sorryAx' not in output, output
            sets = [set(v.strip() for v in group.split(','))
                    for group in re.findall(r'depends on axioms: \[([^]]+)\]', output)]
            expected = 1 if name == 'Two' else 2
            assert len(sets) == expected and all(s == standard for s in sets), output
            report['fresh_source_compilations'].append(dict(name=name, Lean_exit_code=0,
                                                           source_sha256=sha(source), Lean_output=output))
            target.write_text(json.dumps(report, indent=2) + '\n')
        assert sha(metadata) == report['formal_verification_sha256']
        for rel, digest in sources.items():
            assert sha(REPO / rel) == digest, rel
        report.update(status='PROJECTED_ALT3_MATRIX_SPAN_FLOORS_FRESH_STANDARD3_PARENT_PASS',
                      independent_two_row_maps=42, nonzero_one_row_maps=7,
                      arbitrary_generator_count=True, zero_and_repeated_generators_allowed=True,
                      two_row_rank_one_generation_required=True,
                      one_row_arbitrary_containing_space=True,
                      qualified_axioms=sorted(standard), new_native_premises=0,
                      full_actual_FLAG_completion_pending=True, production_admitted=False)
    except BaseException as error:
        report.update(status='FAILED', error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(), elapsed_s=round(time.monotonic() - start, 6))
        target.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: v for k, v in report.items() if k != 'fresh_source_compilations'}, indent=2))


if __name__ == '__main__':
    main()
