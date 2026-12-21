"""Audit the unconditional fresh point/plane model and exact full DIMACS in tmpfs."""
import argparse,hashlib,json,os,subprocess,time
from pathlib import Path
from verify_rank18_lean_ram import ROOT,DEFAULT_LEAN,DEFAULT_MATHLIB
from ram_cdcl import utc

def main():
    p=argparse.ArgumentParser();p.add_argument('--ram',type=Path,required=True)
    p.add_argument('--cpu',type=int,default=15)
    p.add_argument('--out',type=Path,default=ROOT/'lean/sl3_F_2/fresh_capacity18/verification.json')
    a=p.parse_args();t=time.monotonic()
    report={'status':'RUNNING','started_utc':utc(),'proof_storage':'existing certificate modules and new dump are tmpfs only'}
    a.out.write_text(json.dumps(report,indent=2)+'\n')
    try:
        bound=json.loads((ROOT/'lean/sl3_F_2/multiset_floor_chain/unconditional_verification.json').read_text())
        assert bound['status']=='UNCONDITIONAL_ORDINARY_BRACKET_RANK_GE_18_LEAN_VERIFIED'
        assert (a.ram/'Final.olean').is_file()
        dump=a.ram/'fresh-point-plane.cnf'
        source=f'''import Final
import sl3_F_2.fresh_capacity18.Main
namespace Sl3Rank.Sl3.RamFreshCapacity18
theorem model_unconditional
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval = tau) :
    ∃ σ : ℕ → Bool, (Sat.toCNF Sat.FreshCapacity.encode).eval σ = true :=
  Sat.FreshCapacity.encode_sat RamRank18.rank_tau_ge_18 D hD
#print axioms model_unconditional
#eval show IO Unit from do
  let s := Sat.FreshCapacity.encode
  let header := "p cnf " ++ toString s.defs.size ++ " " ++ toString s.clauses.size ++ "\\n"
  let lines : List String := s.clauses.toList.map fun (c : List ℤ) =>
    String.intercalate " " (c.map fun (l : ℤ) => toString l) ++ " 0\\n"
  IO.FS.writeFile "{dump}" (header ++ String.join lines)
  IO.println ("DUMP_COUNTS " ++ toString s.defs.size ++ " " ++ toString s.clauses.size)
end Sl3Rank.Sl3.RamFreshCapacity18
'''
        src=a.ram/'FreshCapacityFinal.lean';src.write_text(source)
        paths=[a.ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']+sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
        env=dict(os.environ,PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(a.ram))
        run=subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-R',str(a.ram),str(src)],cwd=ROOT,env=env,capture_output=True,text=True)
        report.update(lean_exit_code=run.returncode,lean_output=run.stdout+run.stderr,final_source_sha256=hashlib.sha256(source.encode()).hexdigest())
        assert run.returncode==0 and 'sorryAx' not in report['lean_output'],report['lean_output']
        import sys
        sys.path.insert(0,str(ROOT/'code/sat'));sys.path.insert(0,str(ROOT/'code/verification'))
        import check_centralizer as cc
        from sl3 import TAU
        import point_plane11_capacity18 as fresh
        cc.TERMS=18;enc=cc.encode(TAU)
        assert enc.n==225133 and len(enc.clauses)==667195
        manifest=json.loads((ROOT/'.work/sl3_F_2/admitted_tau18.json').read_text())[:3]
        assert [m['name'] for m in manifest]==['plane65_capacity18','minimal_factors18','pencil_capacity18']
        for m in manifest:
            packet_path=Path(m['clauses_file']);assert hashlib.sha256(packet_path.read_bytes()).hexdigest()==m['clauses_sha256']
            packet=json.loads(packet_path.read_text());assert packet['start_var']==enc.n
            enc.n=packet['variables'];enc.clauses.extend(packet['clauses'])
        assert enc.n==373837 and len(enc.clauses)==1226659
        tail,counts=fresh.build(18,enc.n)
        packet_path=ROOT/'.work/sl3_F_2/point_plane11_packet18.json'
        packet=json.loads(packet_path.read_text())
        assert packet['start_var']==enc.n and packet['variables']==tail.n and packet['clauses']==tail.clauses
        for rel,h in packet['source_sha256'].items():
            assert hashlib.sha256((ROOT/rel).read_bytes()).hexdigest()==h,rel
        report.update(packet_sha256=hashlib.sha256(packet_path.read_bytes()).hexdigest(),packet_exact_builder_equality=True)
        enc.n=tail.n;enc.clauses.extend(tail.clauses)
        expected=(f'p cnf {enc.n} {len(enc.clauses)}\n'+''.join(' '.join(map(str,c))+' 0\n' for c in enc.clauses)).encode()
        actual=dump.read_bytes()
        assert actual==expected,dict(actual_sha=hashlib.sha256(actual).hexdigest(),expected_sha=hashlib.sha256(expected).hexdigest())
        report.update(variables=enc.n,clauses=len(enc.clauses),added_variables=145872,added_clauses=361815,cnf_sha256=hashlib.sha256(actual).hexdigest(),lean_python_byte_identical=True)
        source_dirs=['fresh_capacity18','cross_mode_rank4_pairs19','cross_mode_rank4_18','centralizer_tight_clusters18','plane65_capacity11_19']
        report['formal_source_hashes']={str(f.relative_to(ROOT)):hashlib.sha256(f.read_bytes()).hexdigest() for d in source_dirs for f in sorted((ROOT/'lean/sl3_F_2'/d).glob('*.lean'))}
        report['status']='UNCONDITIONAL_POINT_PAIRS_PLANE11_MODEL_AND_EXACT_FULL_CNF_LEAN_VERIFIED'
    except BaseException as e:
        report.update(status='FAILED',error=str(e));raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-t,3));a.out.write_text(json.dumps(report,indent=2)+'\n')
    print(report['status'],report['elapsed_s'],flush=True)

if __name__=='__main__':main()
