"""Check the unconditional FLAG near-five lower-ten model and exact whole CNF in tmpfs."""
import argparse, hashlib, json, os, re, subprocess, sys, time
from pathlib import Path
from verify_rank18_lean_ram import ROOT, DEFAULT_LEAN, DEFAULT_MATHLIB
from ram_cdcl import utc


def main():
    p = argparse.ArgumentParser()
    p.add_argument('--ram', type=Path, required=True)
    p.add_argument('--cpu', type=int, default=15)
    p.add_argument('--out', type=Path, default=ROOT/'lean/sl3_F_2/flag_near5_lower10_capacity18/verification.json')
    a = p.parse_args()
    began = time.monotonic()
    report = dict(status='RUNNING', started_utc=utc(), proof_storage='retained certificates and new CNF dump are tmpfs only', production_admitted=False)
    a.out.write_text(json.dumps(report, indent=2)+'\n')
    try:
        bound = json.loads((ROOT/'lean/sl3_F_2/multiset_floor_chain/unconditional_verification.json').read_text())
        assert bound['status'] == 'UNCONDITIONAL_ORDINARY_BRACKET_RANK_GE_18_LEAN_VERIFIED'
        assert (a.ram/'Final.olean').is_file()
        dump = a.ram/'flag-near5-lower10-capacity.cnf'
        source = f'''import Final
import BlockedLiftsFinal
import sl3_F_2.flag_near5_lower10_capacity18.Main
namespace Sl3Rank.Sl3.RamFlagNearFiveLower10Capacity18
set_option pp.fullNames true
theorem model_unconditional
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval = tau) :
    ∃ σ : ℕ → Bool, (Sat.toCNF Sat.FlagNearFiveLower10Capacity.encode).eval σ = true :=
  Sat.FlagNearFiveLower10Capacity.encode_sat RamAffineCap12.unsat
    RamBlockedLifts18.unsat RamRank18.rank_tau_ge_18 D hD
#print axioms model_unconditional
#eval show IO Unit from do
  let s := Sat.FlagNearFiveLower10Capacity.encode
  let header := "p cnf " ++ toString s.defs.size ++ " " ++ toString s.clauses.size ++ "\\n"
  let lines : List String := s.clauses.toList.map fun (c : List ℤ) =>
    String.intercalate " " (c.map fun (l : ℤ) => toString l) ++ " 0\\n"
  IO.FS.writeFile "{dump}" (header ++ String.join lines)
  IO.println ("DUMP_COUNTS " ++ toString s.defs.size ++ " " ++ toString s.clauses.size)
end Sl3Rank.Sl3.RamFlagNearFiveLower10Capacity18
'''
        src = a.ram/'FlagNearFiveLower10CapacityFinal.lean'
        src.write_text(source)
        paths = [a.ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']
        paths += sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
        env = dict(os.environ, PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'], LEAN_PATH=':'.join(map(str,paths)), TMPDIR=str(a.ram))
        run = subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-R',str(a.ram),'-o',str(a.ram/'FlagNearFiveLower10CapacityFinal.olean'),str(src)], cwd=ROOT, env=env, capture_output=True, text=True)
        report.update(lean_exit_code=run.returncode, lean_output=run.stdout+run.stderr, final_source_sha256=hashlib.sha256(source.encode()).hexdigest())
        assert run.returncode == 0 and 'sorryAx' not in report['lean_output'], report['lean_output']
        matched = re.search(r'depends on axioms: \[([^]]+)\]', report['lean_output'])
        assert matched
        axioms = [v.strip() for v in matched.group(1).split(',')]
        actual = json.loads((ROOT/'lean/sl3_F_2/rank4_low_direction18/verification.json').read_text())
        expected_axioms = actual['qualified_axioms']
        assert len(axioms) == 127 and set(axioms) == set(expected_axioms), dict(new=sorted(set(axioms)-set(expected_axioms)),missing=sorted(set(expected_axioms)-set(axioms)))
        report['qualified_axioms'] = axioms
        report['axiom_count'] = 127
        report['production124_plus_three_classification_native_premises'] = True
        report['classification_native_premises'] = actual['new_classification_native_premises']
        report['new_native_premises_in_cnf_bridge'] = 0
        sys.path.insert(0,str(ROOT/'code/sat'))
        sys.path.insert(0,str(ROOT/'code/verification'))
        import check_centralizer as cc
        from sl3 import TAU
        import flag_near5_lower10_capacity18 as stage
        cc.TERMS = 18
        enc = cc.encode(TAU)
        assert (enc.n,len(enc.clauses)) == (225133,667195)
        manifest = json.loads((ROOT/'.work/sl3_F_2/admitted_tau18.json').read_text())[:15]
        assert [m['name'] for m in manifest] == ['plane65_capacity18','minimal_factors18','pencil_capacity18','fresh_capacity18','plane13_capacity18','two_eights_capacity18','flag_live14_capacity18','regular_tight_live_capacity18','radical_live_pairs_capacity18','rank4_low_direction_capacity18','minimal_pair_products_capacity18','flag_near5_profile_capacity18','flag_near5_upper12_capacity18','flag_near5_upper10_capacity18','flag_six_common_lines_capacity18']
        for m in manifest:
            path = Path(m['clauses_file'])
            assert hashlib.sha256(path.read_bytes()).hexdigest() == m['clauses_sha256']
            packet = json.loads(path.read_text())
            assert packet['start_var'] == enc.n
            enc.n = packet['variables']
            enc.clauses.extend(packet['clauses'])
        assert (enc.n,len(enc.clauses)) == (1085998,3056947)
        packet_path = ROOT/'.work/sl3_F_2/flag_near5_lower10_packet18.json'
        packet = json.loads(packet_path.read_text())
        tail, counts = stage.build(enc.n)
        assert packet['start_var'] == enc.n and packet['variables'] == tail.n and packet['clauses'] == tail.clauses
        for rel,h in packet['source_sha256'].items():
            assert hashlib.sha256((ROOT/rel).read_bytes()).hexdigest() == h, rel
        report.update(packet_sha256=hashlib.sha256(packet_path.read_bytes()).hexdigest(), packet_exact_builder_equality=True)
        enc.n = tail.n
        enc.clauses.extend(tail.clauses)
        expected = (f'p cnf {enc.n} {len(enc.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in enc.clauses)).encode()
        actual = dump.read_bytes()
        assert actual == expected, dict(actual_sha=hashlib.sha256(actual).hexdigest(),expected_sha=hashlib.sha256(expected).hexdigest())
        report.update(variables=enc.n,clauses=len(enc.clauses), added_variables=20754,added_clauses=43515,cnf_sha256=hashlib.sha256(actual).hexdigest(), lean_python_byte_identical=True)
        source_dirs = ['flag_near5_lower10_capacity18','flag_near5_high_profile18','flag_near5_nine_obstruction18','flag_six_common_lines_capacity18_continuation']
        report['formal_source_hashes'] = {str(f.relative_to(ROOT)):hashlib.sha256(f.read_bytes()).hexdigest() for d in source_dirs for f in sorted((ROOT/'lean/sl3_F_2'/d).glob('*.lean'))}
        helper = ROOT/'lean/sl3_F_2/flag_near5_commuting_strict_live16_18/Dependence.lean'
        report['formal_source_hashes'][str(helper.relative_to(ROOT))] = hashlib.sha256(helper.read_bytes()).hexdigest()
        report['status'] = 'UNCONDITIONAL_FLAG_NEAR5_LOWER10_MODEL_AND_EXACT_FULL_CNF_LEAN_VERIFIED'
    except BaseException as e:
        report.update(status='FAILED',error=str(e))
        raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-began,3))
        a.out.write_text(json.dumps(report,indent=2)+'\n')
    print(report['status'],report['elapsed_s'],flush=True)


if __name__ == '__main__':
    main()
