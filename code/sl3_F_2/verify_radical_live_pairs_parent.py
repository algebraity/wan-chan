"""Independent parent audit before admitting the radical-live-pair packet.

This only writes a compact audit and tmpfs sources/formula. Manifest mutation
is a separate root-owned step after inspecting the successful audit.
"""
import hashlib
import json
import os
import re
import subprocess
import sys
import time
from pathlib import Path

from ram_cdcl import REPO, utc
from verify_rank18_lean_ram import DEFAULT_LEAN, DEFAULT_MATHLIB


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    formal_path = REPO/'lean/sl3_F_2/radical_live_pairs_capacity18/verification.json'
    formal = json.loads(formal_path.read_text())
    assert formal['status'] == 'UNCONDITIONAL_RADICAL_LIVE_PAIRS_MODEL_AND_EXACT_FULL_CNF_LEAN_VERIFIED'
    baseline = json.loads((REPO/'results/sl3_F_2/regular_tight_live_capacity18/parent_admission.json').read_text())
    for rel, digest in formal['formal_source_hashes'].items():
        assert sha(REPO/rel) == digest, rel
    manifest_path = REPO/'.work/sl3_F_2/admitted_tau18.json'
    manifest_bytes = manifest_path.read_bytes()
    manifest = json.loads(manifest_bytes)
    assert [m['name'] for m in manifest] == [
        'plane65_capacity18', 'minimal_factors18', 'pencil_capacity18', 'fresh_capacity18', 'plane13_capacity18', 'two_eights_capacity18', 'flag_live14_capacity18', 'regular_tight_live_capacity18']
    source = ram/'ParentRadicalLivePairsCapacityFinal.lean'
    dump = ram/'parent-radical-live-pairs-capacity.cnf'
    content = f'''import Final
import sl3_F_2.radical_live_pairs_capacity18.Main
set_option pp.fullNames true
namespace Sl3Rank.Sl3.ParentRadicalLivePairsCapacity18
theorem model_unconditional
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval = tau) :
    ∃ σ : ℕ → Bool, (Sat.toCNF Sat.RadicalLivePairsCapacity.encode).eval σ = true :=
  Sat.RadicalLivePairsCapacity.encode_sat RamRank18.rank_tau_ge_18 D hD
#print axioms model_unconditional
#print axioms RamRank18.rank_tau_ge_18
#eval show IO Unit from do
  let s := Sat.RadicalLivePairsCapacity.encode
  let header := "p cnf " ++ toString s.defs.size ++ " " ++ toString s.clauses.size ++ "\\n"
  let lines : List String := s.clauses.toList.map fun (c : List ℤ) =>
    String.intercalate " " (c.map fun (l : ℤ) => toString l) ++ " 0\\n"
  IO.FS.writeFile "{dump}" (header ++ String.join lines)
end Sl3Rank.Sl3.ParentRadicalLivePairsCapacity18
'''
    source.write_text(content)
    paths = [ram, REPO/'lean/.lake/build/lib/lean', DEFAULT_MATHLIB/'.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],
               LEAN_PATH=':'.join(map(str, paths)), TMPDIR=str(ram))
    report = dict(status='RUNNING', started_utc=utc(),
                  formal_verification_sha256=sha(formal_path),
                  manifest_before_sha256=hashlib.sha256(manifest_bytes).hexdigest(),
                  parent_source_sha256=sha(source), parent_auditor_sha256=sha(Path(__file__)), global_rank_claim=None)
    began = time.monotonic()
    output = REPO/'.work/sl3_F_2/radical_live_pairs_parent_pre_admission.json'
    output.write_text(json.dumps(report, indent=2)+'\n')
    try:
        result = subprocess.run(['taskset', '-c', '12', str(DEFAULT_LEAN/'lean'),
                                 '-R', str(ram), str(source)], cwd=REPO,
                                env=env, capture_output=True, text=True)
        report.update(parent_Lean_exit_code=result.returncode,
                      parent_Lean_output=result.stdout+result.stderr)
        assert result.returncode == 0 and 'sorryAx' not in report['parent_Lean_output']
        groups = re.findall(r'depends on axioms: \[([^]]+)\]', report['parent_Lean_output'])
        assert len(groups) == 2
        model_axioms, bound_axioms = [sorted(x.strip() for x in g.split(',')) for g in groups]
        assert model_axioms == bound_axioms == sorted(baseline['fully_qualified_axioms'])
        assert len(model_axioms) == 124
        report.update(fully_qualified_axioms=model_axioms, axiom_count=124,
                      axioms_equal_lower18_exactly=True)
        sys.path.insert(0, str(REPO/'code/sat'))
        sys.path.insert(0, str(REPO/'code/verification'))
        import check_centralizer as cc
        from sl3 import TAU
        import radical_live_pairs_capacity18 as stage
        cc.TERMS = 18
        encoding = cc.encode(TAU)
        assert (encoding.n, len(encoding.clauses)) == (225133, 667195)
        for entry in manifest:
            path = Path(entry['clauses_file'])
            assert sha(path) == entry['clauses_sha256']
            packet = json.loads(path.read_text())
            assert packet['start_var'] == encoding.n
            encoding.n = packet['variables']
            encoding.clauses.extend(packet['clauses'])
        assert (encoding.n, len(encoding.clauses)) == (831046, 2397994)
        packet_path = REPO/'.work/sl3_F_2/radical_live_pairs_packet18.json'
        packet = json.loads(packet_path.read_text())
        assert sha(packet_path) == '09bff844f930393136263923d2c9c73cb40fc4ee5b10fb79032cc790496f8f12'
        tail, _ = stage.build(18, encoding.n)
        assert packet['start_var'] == encoding.n and packet['variables'] == tail.n
        assert packet['clauses'] == tail.clauses
        for rel, digest in packet['source_sha256'].items():
            assert sha(REPO/rel) == digest, rel
        # The new stage may use only frozen raw bits or its newly defined gates.
        assert all(1 <= abs(l) <= 432 or 831046 < abs(l) <= tail.n
                   for c in tail.clauses for l in c)
        encoding.n = tail.n
        encoding.clauses.extend(tail.clauses)
        expected = (f'p cnf {encoding.n} {len(encoding.clauses)}\n'+
                    ''.join(' '.join(map(str,c))+' 0\n' for c in encoding.clauses)).encode()
        assert dump.read_bytes() == expected
        assert (encoding.n, len(encoding.clauses)) == (966289, 2760202)
        full_sha = hashlib.sha256(expected).hexdigest()
        assert formal['cnf_sha256'] == full_sha
        assert manifest_path.read_bytes() == manifest_bytes
        report.update(status='PARENT_RADICAL_LIVE_PAIRS_UNCONDITIONAL_MODEL_AND_EXACT_BYTES_VERIFIED',
                      variables=encoding.n, clauses=len(encoding.clauses),
                      new_variables=135243, new_clauses=362208,
                      packet_sha256=sha(packet_path), full_cnf_sha256=full_sha,
                      Lean_python_bytes_identical=True,
                      formal_source_hashes=formal['formal_source_hashes'])
    except BaseException as error:
        report.update(status='FAILED', error=str(error))
        raise
    finally:
        report.update(stopped_utc=utc(), elapsed_s=round(time.monotonic()-began, 3))
        output.write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps({k:report[k] for k in ('status', 'elapsed_s', 'axiom_count',
                                           'variables', 'clauses', 'full_cnf_sha256')}))


if __name__ == '__main__':
    main()
