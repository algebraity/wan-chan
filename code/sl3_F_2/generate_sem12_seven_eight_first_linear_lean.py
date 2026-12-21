"""Export one original seven/eight linear certificate; no solver or coverage claim."""
from pathlib import Path
import hashlib, importlib.util, json

ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_point_seven_eight_obstruction18'
DATA=ROOT/'proofs/sl3_F_2'/NAME/'data.json'
INPUTS={
 str(DATA.relative_to(ROOT)):'148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c',
 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/verify.py':'11d69cf009b0e3a8d007707d9ac12673e6c865bf25cfc4a481ec0cc9b02215c9',
 'proofs/sl3_F_2/cross_mode_rank4_18/verify.py':'bef0c71578fcf30001665344697414c96fec49b80be1f3a2f84a91975d4deb91',
}

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def arr(xs):return '!['+','.join(map(str,xs))+']'
def span(bs):
 s={0}
 for b in bs:s|={x^b for x in tuple(s)}
 return s
def basis(vs):
 bs=[];s={0}
 for v in sorted(vs):
  if v not in s:bs.append(v);s|={x^v for x in tuple(s)}
 return bs
def fullbasis(mask):
 vs=[c for c in range(256)if mask>>c&1]
 assert all(not(c&64)for c in vs)
 bs=basis(vs);assert len(bs)<=7 and span(bs)==set(vs)
 return bs+[0]*(7-len(bs))

def export():
 for p,h in INPUTS.items():assert sha(ROOT/p)==h,(p,sha(ROOT/p))
 d=json.loads(DATA.read_text());ci,oi=5,0;c=d['cases'][ci];o=c['orientations'][oi]
 assert o['kind']=='LINEAR'
 first=c['first'];left,right=map(lambda ds:[fullbasis(m)for m in ds],o['base_domains'])
 qcoords=[0,1,2,3,4,5,7]
 refs=[64*(n//49)+8*qcoords[(n%49)//7]+qcoords[n%7]for n in range(196)if o['separator196']>>n&1]
 spec=importlib.util.spec_from_file_location('sem12_linear_actual',ROOT/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/verify.py')
 actual=importlib.util.module_from_spec(spec);spec.loader.exec_module(actual)
 target=sum(actual.tau(1<<i,w,1<<k)<<(64*h+8*i+k)for h,w in enumerate([1,4,64,128])for i in range(8)for k in range(8))
 rows=[sum(1<<(49*t+7*j+l)for t in range(12)for j in range(7)for l in range(7)if(first[t]>>h&1)and(left[t][j]>>i&1)and(right[t][l]>>k&1))for h in range(4)for i in range(8)for k in range(8)]
 xr=xb=0
 for r in refs:xr^=rows[r];xb^=target>>r&1
 assert xr==0 and xb==1
 text=f'''import sl3_F_2.{NAME}.LinearTargets
import sl3_F_2.{NAME}.ActualRestriction

namespace Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

def checkedTarget : OriginalLinearTarget where
  profiles := {arr(first)}
  left := {arr([arr(bs)for bs in left])}
  right := {arr([arr(bs)for bs in right])}
  target := {target}
  references := {str(refs)}

theorem checkedTarget_good : checkedTarget.good := by decide +kernel

def canonicalW : Fin 4 → Fin 8 → F2 := fun h => vec 8 ({arr([1,4,64,128])} h)

theorem checkedTarget_matches_actual : ∀ h i k,
    literalTarget256 checkedTarget.target h i k=restrictionTarget canonicalW h i k := by
  decide +kernel

theorem checkedTarget_ordinary_impossible (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (checkedTarget.profiles t) h*(af t i*cf t k)=
      literalTarget256 checkedTarget.target h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (checkedTarget.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (checkedTarget.right t j))) : False :=
  checkedTarget.ordinary_impossible checkedTarget_good af cf hT hA hC

theorem checkedTarget_actual_original_impossible {{r : ℕ}}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (J : Finset (Fin r)) (e : Fin 12 ≃ J)
    (hOutside : ∀ t,t∉J → ∀ h : Fin 4,D.b t ⬝ᵥ canonicalW h=0)
    (hProfiles : ∀ t h,vec 4 (checkedTarget.profiles t) h=D.b (e t) ⬝ᵥ canonicalW h)
    (hA : ∀ t,D.a (e t)∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (checkedTarget.left t j)))
    (hC : ∀ t,D.c (e t)∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (checkedTarget.right t j))) : False := by
  apply checkedTarget_ordinary_impossible (fun t => D.a (e t)) (fun t => D.c (e t)) ?_ hA hC
  intro h i k
  simp_rw [hProfiles]
  rw [original_selected_full_restriction_equations D hD canonicalW J e hOutside,
    checkedTarget_matches_actual]

end Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear.checkedTarget_good
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear.checkedTarget_matches_actual
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear.checkedTarget_ordinary_impossible
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear.checkedTarget_actual_original_impossible
'''
 return text,dict(case=ci,orientation=oi,profiles=first,left_full_bases=left,right_full_bases=right,original_domain_masks=o['base_domains'],separator196=o['separator196'],references256=refs,actual_target256=target,source_rows=rows)

if __name__=='__main__':
 text,metadata=export();p=ROOT/'lean/sl3_F_2'/NAME/'FirstLinear.lean'
 if p.exists():assert p.read_text()==text
 else:p.write_text(text)
 print(json.dumps(dict(source=str(p.relative_to(ROOT)),sha256=sha(p),case=metadata['case'],orientation=metadata['orientation'],references=metadata['references256'])))
