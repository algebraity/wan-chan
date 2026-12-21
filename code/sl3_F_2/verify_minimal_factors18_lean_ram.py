"""Instantiate minimal-factor semantics from the retained RAM rank18 theorem.

No certificate or certificate-bearing module is written outside tmpfs. The
persistent report contains exact packet/source hashes, outcome and axiom audit.
"""
import argparse,hashlib,json,os,subprocess,time
from pathlib import Path
from verify_rank18_lean_ram import ROOT,DEFAULT_LEAN,DEFAULT_MATHLIB,source_final
from verify_subspace3_lean_ram import sha_stream,utc

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--ram',type=Path,required=True)
    p.add_argument('--cpu',type=int,default=26)
    p.add_argument('--packet',type=Path,default=ROOT/'.work/sl3_F_2/nonzero_packet18.json')
    p.add_argument('--out',type=Path,default=ROOT/'lean/sl3_F_2/minimal_factors18/verification.json')
    a=p.parse_args()
    report={'started_utc':utc(),'status':'RUNNING','proof_storage':'existing live anonymous memfds and transient tmpfs source/OLeans/native compiler files only'}
    a.out.write_text(json.dumps(report,indent=2)+'\n')
    t0=time.monotonic()
    try:
        bound=json.loads((ROOT/'lean/sl3_F_2/multiset_floor_chain/unconditional_verification.json').read_text())
        assert bound['status']=='UNCONDITIONAL_ORDINARY_BRACKET_RANK_GE_18_LEAN_VERIFIED'
        assert bound['final_exit_code']==0 and 'sorryAx' not in bound['final_lean_output']
        for f,h in bound['formal_source_hashes'].items():assert hashlib.sha256((ROOT/f).read_bytes()).hexdigest()==h
        records=[]
        for x in bound['instances']:
            kind,i=x['kind'],x['record'];directory='subspace3_ram' if kind=='C3' else 'points_ram'
            m=json.loads((ROOT/f'.work/sl3_F_2/{directory}/record{i:02}.json').read_text())
            assert sha_stream(m['proof_path'])==(m['proof_bytes'],m['proof_sha256'])
            f=a.ram/'Sl3RankTransient'/f'{kind}{i:02}.lean'
            assert f.with_suffix('.olean').exists()
            assert hashlib.sha256(f.read_bytes()).hexdigest()==x['source_sha256']
            records.append((kind,i,m))
        paths=[a.ram,ROOT/'lean/.lake/build/lib/lean',DEFAULT_MATHLIB/'.lake/build/lib/lean']+sorted((DEFAULT_MATHLIB/'.lake/packages').glob('*/.lake/build/lib/lean'))
        env=dict(os.environ,PATH=str(DEFAULT_LEAN)+':'+os.environ['PATH'],LEAN_PATH=':'.join(map(str,paths)),TMPDIR=str(a.ram))
        final=a.ram/'Final.lean'
        assert hashlib.sha256(final.read_bytes()).hexdigest()==bound['final_source_sha256']
        run=subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-R',str(a.ram),'-o',str(final.with_suffix('.olean')),str(final)],cwd=ROOT,env=env,capture_output=True,text=True)
        report['bound_recompile_exit_code']=run.returncode
        assert run.returncode==0 and 'sorryAx' not in run.stdout+run.stderr,run.stdout+run.stderr
        source='''import Final
import sl3_F_2.minimal_factors18.Main
namespace Sl3Rank.Sl3.RamMinimal18
theorem tau_cnf_sat_nonzero18_unconditional
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval = tau) :
    ∃ σ : ℕ → Bool,
      (Sat.toCNF (Sat.TC.encode (tauShape 18) tauTable)).eval σ = true ∧
      rawNonzeroCNF18.eval σ = true :=
  tau_cnf_sat_nonzero18 RamRank18.rank_tau_ge_18 D hD
theorem actual_cnf_sat_nonzero18_unconditional
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval = T) :
    ∃ σ : ℕ → Bool,
      (Sat.toCNF (Sat.TC.encode (tauShape 18) tauTable)).eval σ = true ∧
      rawNonzeroCNF18.eval σ = true :=
  actual_cnf_sat_nonzero18 RamRank18.rank_T_ge_18 D hD
#print axioms tau_cnf_sat_nonzero18_unconditional
#print axioms actual_cnf_sat_nonzero18_unconditional
def packetDimacs : List (List ℕ) :=
  List.map (fun (c : List (Std.Sat.Literal ℕ)) =>
    List.map (fun (l : Std.Sat.Literal ℕ) => l.1+1) c) rawNonzeroClauses18
#eval do
  IO.println ("RAW_PACKET_JSON " ++ Lean.Json.compress (Lean.toJson
    packetDimacs))
end Sl3Rank.Sl3.RamMinimal18
'''
        f=a.ram/'MinimalFinal.lean';f.write_text(source)
        run=subprocess.run(['taskset','-c',str(a.cpu),str(DEFAULT_LEAN/'lean'),'-R',str(a.ram),str(f)],cwd=ROOT,env=env,capture_output=True,text=True)
        report.update(final_exit_code=run.returncode,final_lean_output=run.stdout+run.stderr,final_source_sha256=hashlib.sha256(source.encode()).hexdigest())
        assert run.returncode==0 and 'sorryAx' not in report['final_lean_output'],report['final_lean_output']
        lines=[l.removeprefix('RAW_PACKET_JSON ') for l in run.stdout.splitlines() if l.startswith('RAW_PACKET_JSON ')]
        assert len(lines)==1
        lean_clauses=json.loads(lines[0]);packet=json.loads(a.packet.read_text())
        expected=[[24*t+8*m+i+1 for i in range(8)] for t in range(18) for m in range(3)]
        assert lean_clauses==packet['clauses']==expected
        assert packet['rank']==18 and packet['start_var']==packet['variables']==231829
        assert len(lean_clauses)==54 and len({v for c in lean_clauses for v in c})==432
        report.update(packet_sha256=hashlib.sha256(a.packet.read_bytes()).hexdigest(),clause_count=54,new_variables=0,raw_dimacs_variables=[1,432],start_var=231829,end_var=231829,clauses_match_exactly=True)
        report['formal_source_hashes']={str(f.relative_to(ROOT)):hashlib.sha256(f.read_bytes()).hexdigest() for f in sorted((ROOT/'lean/sl3_F_2/minimal_factors18').glob('*.lean'))}
        for _,_,m in records:assert sha_stream(m['proof_path'])==(m['proof_bytes'],m['proof_sha256'])
        report['status']='UNCONDITIONAL_MINIMAL18_EXACT54_PACKET_SEMANTICS_LEAN_VERIFIED'
    except BaseException as e:
        report.update(status='FAILED',error=str(e));raise
    finally:
        report.update(stopped_utc=utc(),elapsed_s=round(time.monotonic()-t0,3));a.out.write_text(json.dumps(report,indent=2)+'\n')
    print(report['status'],flush=True)
    print(report['final_lean_output'],flush=True)

if __name__=='__main__':main()
