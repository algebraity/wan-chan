"""Compare the kernel-checked Lean plane packet with the prepared Python packet.

Build lean/sl3_F_2 first. No proof histories are written: this argument uses only
kernel finite checks and the inherited pencil certificates. Source and DIMACS
exports are placed in .work. Supply --lean-bin if Lean/lake is not on PATH.
"""
import argparse,hashlib,json,os,subprocess
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]

def main():
 p=argparse.ArgumentParser();p.add_argument('packet');p.add_argument('--lean-bin');a=p.parse_args()
 m=json.loads(Path(a.packet).read_text());assert m['rank']==18 and m['floor']==10 and m['start_var']==225133
 work=ROOT/'.work/sl3_F_2/plane65_lean_bytecheck';work.mkdir(parents=True,exist_ok=True)
 src=work/'Export.lean';out=work/'packet.cnf'
 src.write_text(f"""import sl3_F_2.plane65_capacity18.CNF
open Sl3Rank.Sat Sl3Rank.Sat.TC Sl3Rank.Sl3
#eval show IO Unit from do
  let base := TC.encode Plane65.shape tauTable
  let full := Plane65.encode
  let packet : St := ⟨full.defs,full.clauses.extract base.clauses.size full.clauses.size⟩
  IO.FS.writeFile \"{out}\" (Std.Sat.CNF.dimacs (toCNF packet))
""")
 env=dict(os.environ)
 if a.lean_bin:env['PATH']=str(Path(a.lean_bin).resolve())+':'+env['PATH']
 subprocess.run(['lake','env','lean',str(src)],cwd=ROOT/'lean',env=env,check=True)
 expected=('p cnf '+str(m['variables'])+' '+str(len(m['clauses']))+'\n'+''.join(' '.join(map(str,c))+' 0\n' for c in m['clauses'])).encode()
 actual=out.read_bytes();assert actual==expected
 print(json.dumps({'status':'BYTE_IDENTICAL_CHECKED_LEAN_PACKET','sha256':hashlib.sha256(actual).hexdigest(),'variables':m['variables'],'clauses':len(m['clauses'])}))
if __name__=='__main__':main()
