"""Audit actual FLAG (5,4,5) hypotheses through the nine-slot necessities."""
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
    metadata = REPO / 'lean/sl3_F_2/flag_near5_tight_four_obstruction18/actual_bridge_verification.json'
    formal = json.loads(metadata.read_text())
    assert formal['status'] == 'ACTUAL_FLAG_545_NINE_SLOT_NECESSITIES_LEAN_VERIFIED'
    sources = formal['formal_source_hashes']
    assert len(sources) == 11
    for rel, digest in sources.items():
        assert sha(REPO / rel) == digest, rel
    ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    parent = ram / 'ParentFlagFourActualBridge.lean'
    parent.write_text('''import sl3_F_2.flag_near5_tight_four_obstruction18.Actual
set_option pp.fullNames true
set_option autoImplicit false
namespace Sl3Rank.ParentFlagFourActualBridge
open Bits Sl3 Sl3.FlagFour
theorem actual_pair_spaces (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :
    AltThree.altSpace≤AltThree.productSpan (cubeDecomp D hD ha hb hc).a (cubeDecomp D hD ha hb hc).c ∧
    AltThree.altSpace≤AltThree.productSpan (cubeDecomp D hD ha hb hc).b (cubeDecomp D hD ha hb hc).a ∧
    AltThree.altSpace≤AltThree.productSpan (cubeDecomp D hD ha hb hc).b (cubeDecomp D hD ha hb hc).c :=
  canonical_pair_spaces D hD ha hb hc
theorem actual_rank_and_distinct (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (ha : D.wt1 (vec 8 1)=5) (hb : D.wt2 (vec 8 1)=4) (hc : D.wt3 (vec 8 1)=5) :
    Module.finrank F2 (AltThree.productSpan (cubeDecomp D hD ha hb hc).a (cubeDecomp D hD ha hb hc).c)=6 ∧
    Function.Injective (fun t => AltThree.productVector
      ((cubeDecomp D hD ha hb hc).a t) ((cubeDecomp D hD ha hb hc).c t)) :=
  canonical_ac_rank_and_distinct D hD ha hb hc
#print axioms actual_pair_spaces
#print axioms actual_rank_and_distinct
end Sl3Rank.ParentFlagFourActualBridge
''')
    paths = [ram, REPO / 'lean/.lake/build/lib/lean', DEFAULT_MATHLIB / '.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, PATH=str(DEFAULT_LEAN) + ':' + os.environ['PATH'],
               LEAN_PATH=':'.join(map(str, paths)), TMPDIR=str(ram), PYTHONDONTWRITEBYTECODE='1')
    target = REPO / 'results/sl3_F_2/flag_near5_tight_four_obstruction18/actual_bridge_parent_audit.json'
    target.parent.mkdir(parents=True, exist_ok=True)
    allowed = {'propext', 'Classical.choice', 'Quot.sound',
               'Sl3Rank.Sl3.verify_E12_t12._native.native_decide.ax_1_1'}
    report = dict(status='RUNNING', started_utc=utc(), global_rank_claim=None,
                  formal_verification_sha256=sha(metadata), parent_source_sha256=sha(parent),
                  parent_auditor_sha256=sha(Path(__file__)))
    start = time.monotonic()
    target.write_text(json.dumps(report, indent=2) + '\n')
    try:
        result = subprocess.run(['taskset', '-c', '12', str(DEFAULT_LEAN / 'lean'),
                                 '-j', '1', '-R', str(ram), str(parent)], cwd=REPO,
                                env=env, capture_output=True, text=True, timeout=120)
        output = result.stdout + result.stderr
        assert result.returncode == 0 and 'sorryAx' not in output, output
        sets = [set(v.strip() for v in group.split(','))
                for group in re.findall(r'depends on axioms: \[([^]]+)\]', output)]
        assert len(sets) == 2 and all(s == allowed for s in sets), output
        assert sha(metadata) == report['formal_verification_sha256']
        for rel, digest in sources.items():
            assert sha(REPO / rel) == digest, rel
        report.update(status='ACTUAL_FLAG_545_NINE_SLOT_BRIDGE_EXACT4_PARENT_PASS',
                      Lean_exit_code=0, Lean_output=output, source_files_checked=11,
                      qualified_axioms=sorted(allowed), new_native_premises=0,
                      only_actual_decomposition_and_point_weights_assumed=True,
                      projected_pair_spaces_derived=3, pair_span_dimension=6,
                      product_distinctness_derived=True, finite_AC_cover_pending=True,
                      full_FLAG_contradiction_pending=True, production_admitted=False)
    except BaseException as error:
        report.update(status='FAILED', error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(), elapsed_s=round(time.monotonic() - start, 6))
        target.write_text(json.dumps(report, indent=2) + '\n')
    print(json.dumps({k: v for k, v in report.items() if k != 'Lean_output'}, indent=2))


if __name__ == '__main__':
    main()
