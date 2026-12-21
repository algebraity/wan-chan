"""Independent full-model and emitted-byte audit before stage15 admission."""
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time

from ram_cdcl import REPO, utc
from verify_rank18_lean_ram import DEFAULT_LEAN, DEFAULT_MATHLIB


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    ram = Path('/dev/shm/sl3rank18-unconditional-iu39_n4t')
    formal_path = REPO / 'lean/sl3_F_2/flag_six_common_lines_capacity18/verification.json'
    formal = json.loads(formal_path.read_text())
    assert formal['status'] == 'UNCONDITIONAL_FLAG_SIX_COMMON_LINES_MODEL_AND_EXACT_FULL_CNF_LEAN_VERIFIED'
    for rel, digest in formal['formal_source_hashes'].items():
        assert sha(REPO / rel) == digest, rel
    manifest_path = REPO / '.work/sl3_F_2/admitted_tau18.json'
    manifest_bytes = manifest_path.read_bytes()
    manifest = json.loads(manifest_bytes)
    assert len(manifest) == 14 and manifest[-1]['name'] == 'flag_near5_upper10_capacity18'
    baseline = json.loads((REPO / 'results/sl3_F_2/radical_live_pairs_capacity18/parent_admission.json').read_text())
    classification = {
        'Sl3Rank.RamAffineCap12.verified._native.native_decide.ax_1_1',
        'Sl3Rank.RamBlockedLifts0.verified._native.native_decide.ax_1_1',
        'Sl3Rank.RamBlockedLifts1.verified._native.native_decide.ax_1_1',
    }
    expected = set(baseline['fully_qualified_axioms']) | classification
    assert len(expected) == 127
    source = ram / 'ParentFlagSixCommonLinesCapacityFinal.lean'
    dump = ram / 'parent-flag-six-common-lines-capacity.cnf'
    source.write_text(f'''import Final
import ParentBlockedLiftsFinal
import sl3_F_2.flag_six_common_lines_capacity18.Main
set_option pp.fullNames true
namespace Sl3Rank.Sl3.ParentFlagSixCommonLinesCapacity18
theorem model_unconditional (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    ∃ σ : ℕ → Bool,(Sat.toCNF Sat.FlagSixCommonLinesCapacity.encode).eval σ=true :=
  Sat.FlagSixCommonLinesCapacity.encode_sat RamAffineCap12.unsat RamBlockedLifts18.unsat RamRank18.rank_tau_ge_18 D hD
#print axioms model_unconditional
#print axioms RamRank18.rank_tau_ge_18
#eval show IO Unit from do
  let s := Sat.FlagSixCommonLinesCapacity.encode
  let header := "p cnf " ++ toString s.defs.size ++ " " ++ toString s.clauses.size ++ "\\n"
  let lines : List String := s.clauses.toList.map fun (c : List ℤ) =>
    String.intercalate " " (c.map fun (l : ℤ) => toString l) ++ " 0\\n"
  IO.FS.writeFile "{dump}" (header ++ String.join lines)
end Sl3Rank.Sl3.ParentFlagSixCommonLinesCapacity18
''')
    paths = [ram, REPO / 'lean/.lake/build/lib/lean', DEFAULT_MATHLIB / '.lake/build/lib/lean']
    paths += sorted((DEFAULT_MATHLIB / '.lake/packages').glob('*/.lake/build/lib/lean'))
    env = dict(os.environ, PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],
               LEAN_PATH=':'.join(map(str, paths)), TMPDIR=str(ram), PYTHONDONTWRITEBYTECODE='1')
    out = REPO / 'results/sl3_F_2/flag_six_common_lines_capacity18/parent_admission.json'
    report = dict(status='RUNNING', started_utc=utc(), global_rank_claim=None,
                  manifest_before_sha256=hashlib.sha256(manifest_bytes).hexdigest(),
                  formal_verification_sha256=sha(formal_path),
                  parent_source_sha256=sha(source), parent_auditor_sha256=sha(Path(__file__)))
    began = time.monotonic()
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(report, indent=2)+'\n')
    try:
        result = subprocess.run(['taskset', '-c', '12', str(DEFAULT_LEAN / 'lean'),
                                 '-j', '1', '-R', str(ram), str(source)],
                                cwd=REPO, env=env, capture_output=True, text=True, timeout=180)
        output = result.stdout + result.stderr
        assert result.returncode == 0 and 'sorryAx' not in output, output
        groups = re.findall(r'depends on axioms: \[([^]]+)\]', output)
        assert len(groups) == 2
        model_axioms, lower_axioms = [set(v.strip() for v in g.split(',')) for g in groups]
        assert model_axioms == expected
        assert lower_axioms == set(baseline['fully_qualified_axioms'])
        sys.path.insert(0, str(REPO / 'code/sat'))
        sys.path.insert(0, str(REPO / 'code/verification'))
        import check_centralizer as cc
        from sl3 import TAU
        import flag_six_common_lines_capacity18 as stage
        cc.TERMS = 18
        enc = cc.encode(TAU)
        assert (enc.n, len(enc.clauses)) == (225133, 667195)
        for entry in manifest:
            path = Path(entry['clauses_file'])
            assert sha(path) == entry['clauses_sha256']
            packet = json.loads(path.read_text())
            assert packet['start_var'] == enc.n
            enc.n = packet['variables']
            enc.clauses.extend(packet['clauses'])
        assert (enc.n, len(enc.clauses)) == (1051528, 2952268)
        packet_path = REPO / '.work/sl3_F_2/flag_six_common_lines_packet18.json'
        assert sha(packet_path) == '89193e090ee613b226e1b964a942b436016c27128d7a1c2c9ecd0e03e59b59a4'
        packet = json.loads(packet_path.read_text())
        tail, counts, _ = stage.build(enc.n)
        assert packet['start_var'] == enc.n and packet['variables'] == tail.n
        assert packet['clauses'] == tail.clauses
        assert all(1 <= abs(lit) <= 432 or enc.n < abs(lit) <= tail.n
                   for clause in tail.clauses for lit in clause)
        for rel, digest in packet['source_sha256'].items():
            assert sha(REPO / rel) == digest, rel
        enc.n = tail.n
        enc.clauses.extend(tail.clauses)
        data = (f'p cnf {enc.n} {len(enc.clauses)}\n' + ''.join(
                ' '.join(map(str, clause))+' 0\n' for clause in enc.clauses)).encode()
        assert (enc.n, len(enc.clauses)) == (1085998, 3056947)
        assert dump.read_bytes() == data
        digest = hashlib.sha256(data).hexdigest()
        assert digest == '5b4c6e695e6678cfd7e66009dcedace3cc8e335f7b0f9f3b019529f4ab129123'
        assert manifest_path.read_bytes() == manifest_bytes, 'admitted prefix changed during audit'
        report.update(status='UNCONDITIONAL_FULL_MODEL_AND_EXACT_STAGE15_PARENT_AUDIT_PASS',
                      fully_qualified_axioms=sorted(model_axioms), axiom_count=127,
                      lower18_baseline_axioms=124,
                      inherited_classification_native_premises=sorted(classification),
                      new_native_premises_in_actual_and_CNF_bridges=0,
                      model_axioms_equal_lower18_union_classification_exactly=True,
                      parent_Lean_exit_code=0, parent_Lean_output=output,
                      variables=enc.n, clauses=len(enc.clauses), full_cnf_sha256=digest,
                      tail_counts=counts, packet_sha256=sha(packet_path),
                      packet_uses_only_raw_and_fresh_variables=True, byte_identical=True,
                      production_admitted=False)
    except BaseException as error:
        report.update(status='FAILED', error=repr(error))
        raise
    finally:
        report.update(stopped_utc=utc(), elapsed_s=round(time.monotonic()-began, 6))
        out.write_text(json.dumps(report, indent=2)+'\n')
    print(json.dumps({k: v for k, v in report.items()
                      if k not in ('fully_qualified_axioms', 'parent_Lean_output')}, indent=2))


if __name__ == '__main__':
    main()
