"""Original-slot zero-full-domain witnesses for 220 base orientations."""
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_point_seven_eight_obstruction18'

DATA=Path('proofs/sl3_F_2')/NAME/'data.json'
DATA_SHA='148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c'

def export():
 assert hashlib.sha256((ROOT/DATA).read_bytes()).hexdigest()==DATA_SHA
 data=json.loads((ROOT/DATA).read_text());codes=[];witnesses=[]
 for i,c in enumerate(data['cases']):
  for ch,o in enumerate(c['orientations']):
   code=24
   if o['kind']=='CAPACITY'and o['certificate']['kind']=='ZERO_FACTOR':
    t=o['certificate']['slot'];side=o['mode'];assert o['base_domains'][side][t]==1
    code=12*side+t;witnesses.append([i,ch,side,t])
   codes.append(code)
 assert len(codes)==276 and len(witnesses)==220
 text=f'''import sl3_F_2.{NAME}.ActualBaseDomains
import sl3_F_2.{NAME}.DomainLiveBounds

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

def baseZeroCode : Fin 276 → ℕ := ![{','.join(map(str,codes))}]

def baseChoiceZeroCode (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) : ℕ :=
  baseZeroCode ⟨(contextOffset i+ch.val)%276,by omega⟩

def zeroCodeSide (code : ℕ) : Bool := decide (code<12)
def zeroCodeSlot (code : ℕ) : Fin 12:=⟨code%12,Nat.mod_lt _ (by decide)⟩

theorem all_base_zero_codes_bounded : ∀ n,baseZeroCode n≤24 := by decide +kernel

'''
 for i in range(14):
  text+=f'''theorem base_zero_basis_profile{i:02d} : ∀ (ch : Fin (2^(nearPoints14 {i}).length)),
    baseChoiceZeroCode {i} ch<24 → ∀ j : Fin 7,
      basisRows (contextId {i} ch (zeroCodeSide (baseChoiceZeroCode {i} ch))
        (zeroCodeSlot (baseChoiceZeroCode {i} ch))) j=0 := by decide +kernel

'''
 text+='''theorem base_zero_basis (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (h : baseChoiceZeroCode i ch<24) : ∀ j : Fin 7,
    basisRows (contextId i ch (zeroCodeSide (baseChoiceZeroCode i ch))
      (zeroCodeSlot (baseChoiceZeroCode i ch))) j=0 := by
  fin_cases i
'''
 for i in range(14):text+=f'  · exact base_zero_basis_profile{i:02d} ch h\n'
 text+='''
theorem original_zero_base_choice_impossible (i : Fin 14)
    (ch : Fin (2^(nearPoints14 i).length))
    (af cf : Fin 12 → Fin 8 → F2)
    (hn : ∀ t,af t≠0 ∧ cf t≠0)
    (hm : ∀ t,af t∈fullBaseSpan i ch true t ∧ cf t∈fullBaseSpan i ch false t)
    (hz : baseChoiceZeroCode i ch<24) : False := by
  let k:=baseChoiceZeroCode i ch
  let t:=zeroCodeSlot k
  let side:=zeroCodeSide k
  let v:=if side then af t else cf t
  have hB : ∀ j : Fin 7,vec 8 (basisRows (contextId i ch side t) j)=0 := by
    intro j
    rw [base_zero_basis i ch hz j,vec_zero]
  have hv : v∈fullBaseSpan i ch side t := by
    cases hs : side
    · simpa only [v,hs,Bool.false_eq_true,ite_false] using (hm t).2
    · simpa only [v,hs,ite_true] using (hm t).1
  have hzero : v=0:=Sl3Rank.Sem12DomainLiveBounds.zero_of_mem_zero_full_span
    (fun j : Fin 7=>vec 8 (basisRows (contextId i ch side t) j)) hB v hv
  cases hs : side
  · exact (hn t).2 (by simpa only [v,hs,Bool.false_eq_true,ite_false] using hzero)
  · exact (hn t).1 (by simpa only [v,hs,ite_true] using hzero)

theorem actual_original_profile14_nonzero_base_domains {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 14)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0) :
    ∃ ch : Fin (2^(nearPoints14 i).length),
      (∀ t,D.a (e t)∈fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t) ∧
      baseChoiceZeroCode i ch=24 := by
  obtain ⟨ch,hm⟩:=actual_original_profile14_full_base_domains D hD e i hq hout
  have hn:=(original_selected_base_conditions D hD e (representativeProfiles14 i) hq hout).full_nonzero
  have hbound : baseChoiceZeroCode i ch≤24:=all_base_zero_codes_bounded _
  have he : baseChoiceZeroCode i ch=24 := by
    by_contra hne
    have hz : baseChoiceZeroCode i ch<24:=by omega
    exact original_zero_base_choice_impossible i ch _ _ hn hm hz
  exact ⟨ch,hm,he⟩

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
'''
 names=['all_base_zero_codes_bounded']+[f'base_zero_basis_profile{i:02d}'for i in range(14)]+['base_zero_basis','original_zero_base_choice_impossible','actual_original_profile14_nonzero_base_domains']
 for n in names:text+='#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'+n+'\n'
 return text,dict(zero_domain_witnesses=witnesses,all276_codes=codes)
