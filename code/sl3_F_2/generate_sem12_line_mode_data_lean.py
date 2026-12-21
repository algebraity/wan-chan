"""Literal full-line-mode data and encoded full-domain factorization checks.

All finite mode assertions and actual semantic composition are separate gates.
"""
import argparse,hashlib,json
from pathlib import Path
from prepare_sem12_full_line_mode_bridge import ROOT,NAME,records

PREP=Path('.work/agent3/sem12_full_line_mode_bridge_preparation/preparation.json')
PREP_SHA='7a26bee2b7271650a8290004014a2bd1558b02ded7edf566e01614f133ce41a3'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def arr(v):return '!['+','.join(map(str,v))+']'
def array(v):return '#['+','.join(map(str,v))+']'

def export():
    assert sha(ROOT/PREP)==PREP_SHA
    d=json.loads((ROOT/PREP).read_text());cases=d['cases'];modes=d['modes'];facs=d['factorizations']
    base_tables,base_contexts,base_offsets,_=records()
    assert len(facs)==150 and len(modes)==5670
    s=f'''import sl3_F_2.{NAME}.ActualRemaining15
import sl3_F_2.{NAME}.LiteralLineConstraintRows
import sl3_F_2.{NAME}.LineModeCapacityFloors
import sl3_F_2.{NAME}.EncodedFullFactorization

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles
  Sem12SevenEightPointDomains Sem12SevenEightBaseDomains
  Sem12SevenEightFLAGLines Sem12SevenEightLineRows Sem12SevenEightLineCapacityFloors
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

'''
    s+='def packedEntry (width data i : ℕ) : ℕ := (data >>> (width*i))%2^width\n\n'
    def finrows(name,n,k,rows):
        nonlocal s
        if n<=15:
            s+=f'def {name} : Fin {n} → Fin {k} → ℕ := '+arr([arr(r)for r in rows])+'\n\n'
        else:
            values=[v for row in rows for v in row];assert len(values)==n*k and all(0<=v<256 for v in values)
            packed=sum(v<<(8*i)for i,v in enumerate(values))
            s+=f'def {name}Packed : ℕ := {hex(packed)}\n'
            s+=f'def {name} (d : Fin {n}) (j : Fin {k}) : ℕ := packedEntry 8 {name}Packed ({k}*d.val+j.val)\n\n'
    s+='def modeOffset : Fin 15 → ℕ := '+arr([c['offset']for c in cases])+'\n'
    s+='def modeCount : Fin 15 → ℕ := '+arr([c['mode_count']for c in cases])+'\n'
    finrows('triggerPointIndex',15,3,[[{1:0,4:1,69:2}[f['physical']]for f in c['flags']]+[0]*(3-len(c['flags']))for c in cases])
    finrows('triggerLocalPoint',15,3,[[f['local']for f in c['flags']]+[0]*(3-len(c['flags']))for c in cases])
    finrows('triggerWeight',15,3,[[f['weight']for f in c['flags']]+[0]*(3-len(c['flags']))for c in cases])
    s+='def caseBaseContextRows : Fin 15 → Fin 2 → Fin 12 → ℕ := '+arr([arr([arr(row)for row in base_contexts[base_offsets[c['profile']]+c['choice']]])for c in cases])+'\n\n'
    finrows('lineOriginalConstraintRows',150,8,[r['constraints']for r in base_tables])
    for name,values in [
        ('modeCaseSideData',[m['case']+16*m['side']for m in modes]),
        ('modeCodesData',[sum(v<<(3*j)for j,v in enumerate(m['lines']))for m in modes]),
        ('modeKindData',[m['kind']for m in modes]),
        ('modeWitnessData',[m.get('zero_slot',m.get('cut',0))for m in modes]),
        ('modeDeadMaskData',[m.get('dead_mask',0)for m in modes]),
        ('modeViableIdData',[m.get('viable_id',0)for m in modes])]:
        width=max(values).bit_length();assert all(v<2**width for v in values)
        s+=f'def {name} : ℕ := '+hex(sum(v<<(width*i)for i,v in enumerate(values)))+'\n\n'
    viable=sorted((m for m in modes if m['kind']==2),key=lambda m:m['viable_id'])
    finrows('viableDomainIdRows',174,12,[m['domain_ids']for m in viable])
    for name,k,field in [('lineBasisRows',7,'basis'),('lineBRowCodes',8,'brow'),
            ('lineLRowCodes',7,'left'),('lineRRowCodes',8,'right'),('lineCRowCodes',8,'constraints')]:
        finrows(name,150,k,[m[field]for m in facs])
    s+='''def modeCase (n : Fin 5670) : Fin 15 :=
  ⟨(packedEntry 5 modeCaseSideData n.val)%16%15,by omega⟩
def modeSide (n : Fin 5670) : Bool := decide (packedEntry 5 modeCaseSideData n.val/16=0)
def modeCode (n : Fin 5670) (j : Fin 3) : Fin 8 :=
  ⟨packedEntry 9 modeCodesData n.val/8^j.val%8,by omega⟩
def modeKind (n : Fin 5670) : ℕ := packedEntry 2 modeKindData n.val
def modeZeroSlot (n : Fin 5670) : Fin 12 := ⟨packedEntry 5 modeWitnessData n.val%12,by omega⟩
def modeCut (n : Fin 5670) : Fin 30 := ⟨packedEntry 5 modeWitnessData n.val%30,by omega⟩
def modeDeadSlots (n : Fin 5670) : Finset (Fin 12) :=
  univ.filter fun t=>bitF (packedEntry 12 modeDeadMaskData n.val) t.val=1
def modeDomainId (n : Fin 5670) (t : Fin 12) : Fin 150 :=
  ⟨viableDomainIdRows ⟨packedEntry 8 modeViableIdData n.val%174,by omega⟩ t%150,by omega⟩
def triggerPhysicalPoint (k : Fin 15) (j : Fin 3) : Fin 3 :=
  ⟨triggerPointIndex k j%3,by omega⟩
def triggerEnabled (k : Fin 15) (t : Fin 12) (j : Fin 3) : Bool :=
  decide (triggerWeight k j≠0 ∧
    vec 4 ((representativeProfiles14 (remainingProfile k) t).val+1) ⬝ᵥ
      vec 4 (triggerLocalPoint k j)=1)
def caseBaseContextId (k : Fin 15) (side : Bool) (t : Fin 12) : Fin 150 :=
  ⟨caseBaseContextRows k (if side then 0 else 1) t%150,by omega⟩
def modeRawRows (n : Fin 5670) (t : Fin 12) : List ℕ :=
  originalConstraintRows
    (lineOriginalConstraintRows (caseBaseContextId (modeCase n) (modeSide n) t))
    (triggerPhysicalPoint (modeCase n)) (modeCode n)
    (triggerEnabled (modeCase n) t)

def lineDomainB (d : Fin 150) : Matrix (Fin 8) (Fin 7) F2 :=
  ofRows 7 (lineBRowCodes d)
def lineDomainL (d : Fin 150) : Matrix (Fin 7) (Fin 8) F2 :=
  ofRows 8 (lineLRowCodes d)
def lineDomainR (d : Fin 150) : Matrix (Fin 8) (Fin 8) F2 :=
  ofRows 8 (lineRRowCodes d)
def lineDomainC (d : Fin 150) : Matrix (Fin 8) (Fin 8) F2 :=
  ofRows 8 (lineCRowCodes d)
def lineFullSpan (d : Fin 150) : Submodule F2 (Fin 8 → F2) :=
  Submodule.span F2 (Set.range fun a=>vec 8 (lineBasisRows d a))

abbrev ModeFiniteCheck (n : Fin 5670) : Prop :=
  (modeKind n=0 → ∀ j : Fin 8,
    reduce (echelon 8 (modeRawRows n (modeZeroSlot n))) (2^j.val)=0) ∧
  (modeKind n=1 → 18<lineCapacityLower (modeCut n)+(modeDeadSlots n).card ∧
    ∀ t∈modeDeadSlots n,∀ w∈lineCapacityRows (modeCut n),
      reduce (echelon 8 (modeRawRows n t)) w=0) ∧
  (modeKind n=2 → ∀ t : Fin 12,∀ j : Fin 8,
    reduce (echelon 8 (modeRawRows n t)) (lineCRowCodes (modeDomainId n t) j)=0)

end Sl3Rank.Sl3.Sem12SevenEightLineModes
'''
    check=f'''import sl3_F_2.{NAME}.LineModeData

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits Sem12EncodedFullFactorization
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem all150_line_original_constraint_rows : ∀ (d : Fin 150) (j : Fin 8),
    lineOriginalConstraintRows d j=Sem12SevenEightBaseDomains.constraintsRows d j := by
  decide +kernel

theorem all15_line_base_context_ids : ∀ (k : Fin 15) (side : Bool) (t : Fin 12),
    caseBaseContextId k side t=Sem12SevenEightBaseDomains.contextId
      (Sem12SevenEightBaseDomains.remainingProfile k)
      (Sem12SevenEightBaseDomains.remainingNearChoice k) side t := by
  decide +kernel

theorem all150_line_domain_basis_entries : ∀ (d : Fin 150) (a : Fin 7) (i : Fin 8),
    bitF (lineBRowCodes d i) a.val=bitF (lineBasisRows d a) i.val := by decide +kernel

theorem all150_line_domain_basis_columns (d : Fin 150) (a : Fin 7) :
    (lineDomainB d)ᵀ a=vec 8 (lineBasisRows d a) := by
  ext i
  exact all150_line_domain_basis_entries d a i

theorem all150_line_domain_packed_rows : ∀ (d : Fin 150) (i : Fin 8),
    xorSel (lineBRowCodes d i) (fun j=>lineLRowCodes d ⟨j%7,by omega⟩) 7 ^^^
      xorSel (lineRRowCodes d i) (fun j=>lineCRowCodes d ⟨j%8,by omega⟩) 8=2^i.val := by
  decide +kernel

theorem all150_line_domain_full_factorizations (d : Fin 150) :
    (1 : Matrix (Fin 8) (Fin 8) F2)=
      lineDomainB d*lineDomainL d+lineDomainR d*lineDomainC d := by
  have hh:=full_identity_of_eight_packed_rows
    (fun j=>lineBRowCodes d ⟨j%8,by omega⟩)
    (fun j=>lineLRowCodes d ⟨j%7,by omega⟩)
    (fun j=>lineRRowCodes d ⟨j%8,by omega⟩)
    (fun j=>lineCRowCodes d ⟨j%8,by omega⟩)
    (by intro i hi;simpa only [Nat.mod_eq_of_lt hi] using all150_line_domain_packed_rows d ⟨i,hi⟩)
  simpa [lineDomainB,lineDomainL,lineDomainR,lineDomainC,mat8,Nat.mod_eq_of_lt] using hh

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all150_line_original_constraint_rows
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all15_line_base_context_ids
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all150_line_domain_basis_entries
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all150_line_domain_basis_columns
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all150_line_domain_packed_rows
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all150_line_domain_full_factorizations
'''
    return {'LineModeData.lean':s,'LineModeFactorizations.lean':check}

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--output',type=Path,required=True);a=p.parse_args()
    a.output.mkdir(parents=True,exist_ok=True)
    result={}
    for name,s in export().items():
        path=a.output/name
        if path.exists():assert path.read_text()==s
        else:path.write_text(s)
        result[name]=hashlib.sha256(s.encode()).hexdigest()
    print(json.dumps(result))
