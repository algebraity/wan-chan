"""Fresh parent compile of the complete binary two-code classification."""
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
    ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    directory = ROOT / 'lean/sl3_F_2/triangle_free_min6_equivalence18'
    formal = json.loads((directory / 'verification.json').read_text())
    assert formal['classification_complete']
    assert not formal['actual_rank4_low_direction_complete']
    assert formal['additional_native_premises'] == 0
    assert len(formal['chunk_verification']) == 17
    assert all(q['exit_code'] == 0 and q['clean'] for q in formal['chunk_verification'])
    for rel, digest in formal['formal_source_hashes'].items():
        assert sha(ROOT / rel) == digest, rel
    analytic = ROOT / 'proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json'
    assert sha(analytic) == formal['analytic_source_sha256']
    source = ram / 'TriangleFreeEquivalenceFinal.lean'
    assert sha(source) == formal['ram_source_sha256']
    blocked = json.loads((ROOT / 'results/sl3_F_2/triangle_free_min6_blocked_lifts18/parent_audit.json').read_text())
    assert blocked['status'] == 'FRESH_NATIVE_LEAVES_AND_NORMALIZED_336_COVER_PARENT_VERIFIED'
    assert sha(ram / 'ParentBlockedLiftsFinal.lean') == blocked['parent_final_source_sha256']
    paths = [ram, ROOT / 'lean/.lake/build/lib/lean', DEFAULT_MATHLIB / '.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],
               LEAN_PATH=':'.join(map(str, paths)), TMPDIR=str(ram))
    out = ROOT / 'results/sl3_F_2/triangle_free_min6_equivalence18/parent_audit.json'
    report = dict(status='RUNNING', started_utc=utc(), global_rank_claim=None,
                  actual_rank4_low_direction_complete=False, production_admitted=False,
                  checked_kernel_witnesses=336, checked_kernel_chunks=17,
                  parent_verifier_sha256=sha(Path(__file__)))
    began = time.monotonic()
    try:
        target = ram / 'ParentTriangleFreeEquivalenceFinal.lean'
        target.write_text(source.read_text().replace('import BlockedLiftsFinal',
                                                    'import ParentBlockedLiftsFinal'))
        run = subprocess.run(['taskset', '-c', '12', str(DEFAULT_LEAN / 'lean'), '-j', '1',
                              '-R', str(ram), '-o', str(target.with_suffix('.olean')), str(target)],
                             cwd=ROOT, env=env, capture_output=True, text=True, timeout=60)
        output = run.stdout + run.stderr
        assert run.returncode == 0 and 'sorryAx' not in output, output
        groups = re.findall(r'depends on axioms: \[([^]]+)\]', output)
        assert len(groups) == 2
        axioms = [set(v.strip() for v in group.split(',')) for group in groups]
        expected = set(formal['qualified_axioms'])
        assert len(expected) == 6 and all(group == expected for group in axioms), axioms
        assert expected == set(blocked['fully_qualified_axioms'])
        report.update(status='FRESH_TWO_CODE_CLASSIFICATION_AND_CONDITIONAL_INTRINSIC_EXCLUSION_PARENT_VERIFIED',
                      lean_output=output, qualified_axioms=sorted(expected),
                      classification_complete=True, coordinate_equivalence_classes=2,
                      additional_native_premises=0, total_classification_native_premises=3,
                      production_baseline124_unchanged=True,
                      source_inventory_hashes_verified=True,
                      source_sha256=formal['ram_source_sha256'],
                      parent_final_source_sha256=sha(target),
                      source_transform='Only blocked-cover import points to the fresh parent compilation')
    except BaseException as error:
        report.update(status='FAILED', error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(), elapsed_s=round(time.monotonic()-began, 6))
        out.parent.mkdir(parents=True, exist_ok=True)
        out.write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps(report, indent=2))


if __name__ == '__main__':
    main()
