"""Export exactly the32 full-original-family base live-capacity exclusions."""
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
DATA=Path('proofs/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/data.json')
DATA_SHA='148d846a802b7c785e683ab09d4653ff95b34b6b1bcf02d49ca4c015696f321c'
IDS=[31,505,531,532,6698,10780,10782,10793,10796,10805,10806]

def export():
 raw=(ROOT/DATA).read_bytes();assert hashlib.sha256(raw).hexdigest()==DATA_SHA
 data=json.loads(raw);codes=[];sides=[];masks=[];records=[]
 for i,case in enumerate(data['cases']):
  for rec in case['orientations']:
   code=11;side=False;mask=0
   if rec['kind']=='CAPACITY'and rec['certificate']['kind']=='GLOBAL_LIVE':
    c=rec['certificate'];index=c['cut_index'];code=IDS.index(index)
    cut=data['cut_sources'][index];side=rec['mode']==0
    for t,domain in enumerate(rec['base_domains'][rec['mode']]):
     members=[v for v in range(256)if domain>>v&1]
     if all(not((v&w).bit_count()%2)for v in members for w in cut['basis']):mask|=1<<t
    assert 12-mask.bit_count()==c['maximum_inside']
    assert cut['lower']+mask.bit_count()>18
    records.append(dict(profile=i,near_choice=rec['near_choice'],mode=rec['mode'],cut_index=index,code=code,dead_mask=mask,dead_count=mask.bit_count(),lower=cut['lower']))
   codes.append(code);sides.append('true'if side else'false');masks.append(mask)
 assert len(codes)==276 and len(records)==32
 arr=lambda xs:'!['+','.join(map(str,xs))+']'
 body='''import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseZeroExclusions
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualCapacityFloors

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains Sem12SevenEightCapacityFloors
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

'''
 body+='def baseLiveCode : Fin 276 → ℕ := '+arr(codes)+'\n\n'
 body+='def baseLiveSide : Fin 276 → Bool := '+arr(sides)+'\n\n'
 body+='def baseDeadMask : Fin 276 → ℕ := '+arr(masks)+'\n\n'
 body+='''def baseLiveAddress (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) : Fin 276 :=
  ⟨(contextOffset i+ch.val)%276,by omega⟩

def baseLiveCut (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) : Fin 11 :=
  ⟨baseLiveCode (baseLiveAddress i ch)%11,Nat.mod_lt _ (by decide)⟩

def baseDeadSlots (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) : Finset (Fin 12) :=
  univ.filter fun t=>bitF (baseDeadMask (baseLiveAddress i ch)) t.val=1

abbrev BaseLiveChecks (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) : Prop :=
  baseLiveCode (baseLiveAddress i ch)<11 →
    18<capacityLower (baseLiveCut i ch)+(baseDeadSlots i ch).card ∧
    ∀ t∈baseDeadSlots i ch,∀ j : Fin 7,∀ w∈capacityRows (baseLiveCut i ch),
      vec 8 (basisRows (contextId i ch (baseLiveSide (baseLiveAddress i ch)) t) j) ⬝ᵥvec 8 w=0

'''
 for i in range(14):
  body+=f'''theorem base_live_checks_profile{i:02d} :
    ∀ ch : Fin (2^(nearPoints14 {i}).length),BaseLiveChecks {i} ch := by
  decide +kernel

'''
 body+='''theorem all_base_live_codes_bounded : ∀ n,baseLiveCode n≤11 := by decide +kernel

theorem all_base_live_checks (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length)) :
    BaseLiveChecks i ch := by
  fin_cases i
'''
 for i in range(14):body+=f'  · exact base_live_checks_profile{i:02d} ch\n'
 body+='''
/-- Each cut acts on unchanged full original factors and the entire original
live count. No outside factor is discarded or assumed nonzero. -/
theorem actual_original_base_live_choice_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12)
    (e : Fin 12 ↪ Fin r) (i : Fin 14) (ch : Fin (2^(nearPoints14 i).length))
    (hm : ∀ t,D.a (e t)∈fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t)
    (hc : baseLiveCode (baseLiveAddress i ch)<11) : False := by
  let side:=baseLiveSide (baseLiveAddress i ch)
  let f:=if side then D.a else D.c
  let Z:=baseDeadSlots i ch
  let W:=capacitySpace (baseLiveCut i ch)
  have hcheck:=all_base_live_checks i ch hc
  have hZ : ∀ t∈Z,∀ w∈W,f (e t) ⬝ᵥ w=0 := by
    intro t ht w hw
    have hv : f (e t)∈fullBaseSpan i ch side t := by
      cases hs : side
      · simpa only [f,hs,Bool.false_eq_true,ite_false] using (hm t).2
      · simpa only [f,hs,ite_true] using (hm t).1
    have hB : ∀ j : Fin 7,
        vec 8 (basisRows (contextId i ch side t) j) ⬝ᵥ w=0 := by
      intro j
      exact (MinimalLive.vanish_spanL_iff _ _).2 (hcheck.2 t ht j) w hw
    apply Sl3Rank.Sem12DomainLiveBounds.pairing_zero_of_mem_full_span
      (fun j : Fin 7=>vec 8 (basisRows (contextId i ch side t) j)) w (f (e t)) hB hv
  have hlo : capacityLower (baseLiveCut i ch)≤subspaceLive f W := by
    have hh:=all11_capacity_cut_outer_lives hr D hD hl (baseLiveCut i ch)
    cases hs : side
    · simpa only [f,hs,Bool.false_eq_true,ite_false] using hh.2
    · simpa only [f,hs,ite_true] using hh.1
  have hroom : r<capacityLower (baseLiveCut i ch)+Z.card := by
    change r<capacityLower (baseLiveCut i ch)+(baseDeadSlots i ch).card
    omega
  exact Sl3Rank.Sem12DomainLiveBounds.impossible_of_many_dead_selected f e Z W hZ hlo hroom

/-- All220 zero choices and32 additional live-capacity choices are excluded
using the same actual original embedding, full factors and global near choice. -/
theorem actual_original_profile14_base_capacity_survivor {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 14)
    (hq : ∀ t h,D.b (e t) ⬝ᵥSem12SlotMinors.canonicalW h=
      bitF ((representativeProfiles14 i t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥSem12SlotMinors.canonicalW h=0) :
    ∃ ch : Fin (2^(nearPoints14 i).length),
      (∀ t,D.a (e t)∈fullBaseSpan i ch true t ∧ D.c (e t)∈fullBaseSpan i ch false t) ∧
      baseChoiceZeroCode i ch=24 ∧ baseLiveCode (baseLiveAddress i ch)=11 := by
  obtain ⟨ch,hm,hz⟩:=actual_original_profile14_nonzero_base_domains D hD e i hq hout
  have hl:=Sem12ProfileCounts.canonical_profiles_live12 D e (representativeProfiles14 i) hq hout
  have hb:=all_base_live_codes_bounded (baseLiveAddress i ch)
  have he : baseLiveCode (baseLiveAddress i ch)=11 := by
    by_contra hn
    exact actual_original_base_live_choice_impossible hr D hD hl e i ch hm (by omega)
  exact ⟨ch,hm,hz,he⟩

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
'''
 for n in ['all_base_live_codes_bounded']+[f'base_live_checks_profile{i:02d}'for i in range(14)]+['all_base_live_checks','actual_original_base_live_choice_impossible','actual_original_profile14_base_capacity_survivor']:
  body+='#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.'+n+'\n'
 return body,dict(records=records,physical_cut_indices=IDS)

if __name__=='__main__':
 body,metadata=export();p=ROOT/'lean/sl3_F_2/semisimple_minimal12_point_seven_eight_obstruction18/BaseLiveCapacity.lean'
 assert not p.exists();p.write_text(body);print(hashlib.sha256(p.read_bytes()).hexdigest())
