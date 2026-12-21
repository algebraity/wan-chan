"""Fresh source and semantic audit of the binary nine-slot grouping theorem."""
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
    package = Path('lean/sl3_F_2/rankone_group_projection_F2')
    metadata = REPO / package / 'verification.json'
    formal = json.loads(metadata.read_text())
    assert formal['status'] == 'BINARY_NINE_SLOT_GROUPED_PRODUCT_RANK_SIX_DISTINCTNESS_LEAN_VERIFIED'
    sources = formal['formal_source_hashes']
    assert {str(p.relative_to(REPO)) for p in (REPO / package).glob('*.lean')} == set(sources)
    for rel, digest in sources.items():
        assert sha(REPO / rel) == digest, rel
    ram = Path(tempfile.mkdtemp(prefix='sl3-group-nine-parent-', dir='/dev/shm'))
    module = ram / 'sl3_F_2/rankone_group_projection_F2'
    module.mkdir(parents=True)
    old_ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    for base in [old_ram, REPO / 'lean/.lake/build/lib/lean']:
        if not (base / 'sl3_F_2').is_dir():
            continue
        for dependency in (base / 'sl3_F_2').iterdir():
            link = ram / 'sl3_F_2' / dependency.name
            if not link.exists():
                link.symlink_to(dependency, target_is_directory=dependency.is_dir())
    order = ['Incidence', 'Groups', 'LinearGroups', 'Sums', 'Products',
             'Projections', 'Annihilators', 'Nine', 'Main']
    for name in order:
        (module / (name + '.lean')).write_bytes((REPO / package / (name + '.lean')).read_bytes())
    parent = ram / 'ParentNineSlotGrouping.lean'
    parent.write_text('''import sl3_F_2.rankone_group_projection_F2.Main
set_option pp.fullNames true
set_option autoImplicit false
namespace Sl3Rank.ParentNineSlotGrouping
open Matrix Bits Finset AltThree AltThree.GroupProjection
theorem full_nine_slot_statement (a b c : Fin 9 → V3)
    (hnz : ∀ t,productVector (a t) (c t)≠0)
    (hAC : altSpace≤productSpan a c) (hBA : altSpace≤productSpan b a)
    (hB : Module.finrank F2 (Submodule.span F2 (Set.range b))=3)
    (hz : ∀ i j,∑ t : Fin 9,productVector (a t) (c t) i*b t j=0) :
    Module.finrank F2 (productSpan a c)=6 ∧
      Function.Injective (fun t => productVector (a t) (c t)) :=
  pair_rank_six_and_injective a b c hnz hAC hBA hB hz
#print axioms full_nine_slot_statement
end Sl3Rank.ParentNineSlotGrouping
''')
    paths = [ram, old_ram, REPO / 'lean/.lake/build/lib/lean',
             DEFAULT_MATHLIB / '.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, PATH=str(DEFAULT_LEAN) + ':' + os.environ['PATH'],
               LEAN_PATH=':'.join(map(str, paths)), TMPDIR=str(ram), PYTHONDONTWRITEBYTECODE='1')
    target = REPO / 'results/sl3_F_2/rankone_group_projection_F2/parent_audit.json'
    target.parent.mkdir(parents=True, exist_ok=True)
    standard = {'propext', 'Classical.choice', 'Quot.sound'}
    report = dict(status='RUNNING', started_utc=utc(), global_rank_claim=None,
                  formal_verification_sha256=sha(metadata), parent_source_sha256=sha(parent),
                  parent_auditor_sha256=sha(Path(__file__)), ram_directory=str(ram),
                  fresh_source_compilations=[])
    start = time.monotonic()
    target.write_text(json.dumps(report, indent=2) + '\n')
    try:
        for name in order + ['ParentNineSlotGrouping']:
            source = parent if name == 'ParentNineSlotGrouping' else module / (name + '.lean')
            result = subprocess.run(['taskset', '-c', '13', str(DEFAULT_LEAN / 'lean'),
                                     '-j', '1', '-R', str(ram), '-o', str(source.with_suffix('.olean')),
                                     str(source)], cwd=REPO, env=env,
                                    capture_output=True, text=True, timeout=180)
            output = result.stdout + result.stderr
            assert result.returncode == 0 and 'sorryAx' not in output, output
            sets = [set(v.strip() for v in group.split(','))
                    for group in re.findall(r'depends on axioms: \[([^]]+)\]', output)]
            expected = len(re.findall(r'^#print axioms ', source.read_text(), re.MULTILINE))
            assert expected > 0 and len(sets) == expected and all(s == standard for s in sets), output
            report['fresh_source_compilations'].append(dict(name=name, Lean_exit_code=0,
                                                           source_sha256=sha(source), Lean_output=output))
            target.write_text(json.dumps(report, indent=2) + '\n')
        assert sha(metadata) == report['formal_verification_sha256']
        for rel, digest in sources.items():
            assert sha(REPO / rel) == digest, rel
        report.update(status='NINE_SLOT_GROUPED_PRODUCT_RANK_SIX_DISTINCTNESS_FRESH_STANDARD3_PARENT_PASS',
                      slot_count=9, pair_span_dimension=6, pair_products_distinct=True,
                      distinctness_is_premise=False, factor_uniqueness_proved=True,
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
