#!/usr/bin/env python3
"""Export the frozen 11520-source histogram exclusions and 64 survivors to Lean.
The exported propositions are proved by kernel decide; this script is not trusted.
"""
import argparse, hashlib, itertools, json, pathlib
ROOT=pathlib.Path(__file__).resolve().parents[2]
DATA=ROOT/'proofs/sl3_F_2/flag_minimal_live13_middle_ten_codes18/data.json'
DATA_SHA='08bd58af9e92bd8232427b3621e82750dbe8d099d2a2ebddbda04ed76cab5861'
REL=pathlib.Path('lean/sl3_F_2/flag_minimal_live13_middle_ten_codes18')
def exports():
    assert hashlib.sha256(DATA.read_bytes()).hexdigest()==DATA_SHA
    d=json.loads(DATA.read_text())
    totals=[(2,2,3,3),(2,3,2,3),(3,2,3,2),(3,3,2,2)]
    expected=[]
    for t in totals:
      for s in itertools.product(*(range(x+1) for x in t)):
       for ev in itertools.combinations_with_replacement([2,4,10,12],3):
        c=[0]*16
        for pair,ss,tt in zip(d['matching_pairs'],s,t):c[pair[0]]=ss;c[pair[1]]=tt-ss
        for q in ev:c[q]+=1
        expected.append(c[1:])
    assert expected==[r['multiplicities'] for r in d['all11520_records']]
    survivors={tuple(r['multiplicities']):r['index'] for r in d['survivors']}
    certificates=[]
    for r in d['all11520_records']:
      e=r.get('exclusion')
      if not e:z=(3,survivors[tuple(r['multiplicities'])])
      elif e['kind']=='POINT':z=(0,e['record'])
      elif e['kind']=='PENCIL':z=(1,e['record'])
      elif e['kind']=='COMMUTING_FLAG5':z=(2,e['local_point'])
      else:raise AssertionError(e)
      certificates.append(z)
    s='import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Parameters\n\nnamespace Sl3Rank.Sl3.FlagTenCodes\nopen Matrix Finset Bits\nset_option maxHeartbeats 80000000\nset_option maxRecDepth 300000\n\nstructure CoverPoint where\n  input : Fin 16\n  physical : ℕ\n  floor : ℕ\nderiving DecidableEq, Inhabited\n\nstructure CoverPencil where\n  x : Fin 16\n  y : Fin 16\n  z : Fin 16\n  a : ℕ\n  b : ℕ\n  c : ℕ\n  bound : ℕ\n  witness : ℕ\n  zeros : List (Fin 16)\nderiving DecidableEq, Inhabited\n\n'
    s+='def coverPoints : List CoverPoint := ['+','.join('⟨'+','.join(map(str,[p['local'],p['physical'],p['floor']]))+'⟩' for p in d['points'])+']\n'
    s+='def coverPencils : List CoverPencil := ['+','.join('⟨'+','.join(map(str,p['local_points']+p['physical_points']+[p['floor'],p['witness']]))+','+str(p['zero_covectors'])+'⟩' for p in d['planes'])+']\n\n'
    s+='def survivors : List (Fin 16 → ℕ) := ['+','.join('!['+','.join(map(str,[0]+r['multiplicities']))+']' for r in d['survivors'])+']\n\n'
    s+='def exclusionCertificates : List (ℕ × ℕ) := ['+','.join(f'({a},{b})' for a,b in certificates)+']\n\nend Sl3Rank.Sl3.FlagTenCodes\n'
    out={'CoverData.lean':s}
    for i in range(30):
      out[f'CoverCheck{i:02d}.lean']=f'import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverBasic\nnamespace Sl3Rank.Sl3.FlagTenCodes\nset_option maxHeartbeats 24000000\nset_option maxRecDepth 100000\n\ntheorem cover_checked_{i:02d} : List.Forall₂ (fun p z => CertificateOK (makeCount p) z)\n    ((parameters.drop {384*i}).take 384) ((exclusionCertificates.drop {384*i}).take 384) := by\n  decide +kernel\nend Sl3Rank.Sl3.FlagTenCodes\n#print axioms Sl3Rank.Sl3.FlagTenCodes.cover_checked_{i:02d}\n'
    return out
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--output',type=pathlib.Path,default=ROOT/REL);a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
    for name,src in exports().items():(a.output/name).write_text(src)
