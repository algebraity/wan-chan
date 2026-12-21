import sl3_F_2.semisimple_minimal12_point6_family_cover_packed18.Main
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitCover

namespace Sl3Rank.Sl3.Sem12FamilyCover
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

abbrev CaseKey := Fin 40 × Fin 27 × Fin 27

/-- The full original decomposition and the same original twelve slots. -/
def ActualRawKeyObstruction (key : CaseKey) : Prop :=
  ∀ {r : ℕ},r≤18 → ∀ (D : Decomp (Fin 8) (Fin 8) (Fin 8) r),D.eval=tau →
    ∀ (e : Fin 12 ↪ Fin r),CanonicalOriginalRawCase D e key.1 key.2.1 key.2.2 → False

/-- An explicit remaining obligation for each entire named family. -/
def FamilyOriginalRawObstructions (family : Fin 7) : Prop :=
  ∀ (m : Fin (familySize family)) (i : Fin 40) (a c : Fin 27),
    (familyKeyCodes family).getD m.val 0=keyCode i a c → ActualRawKeyObstruction (i,a,c)

/-- Bounded chunks cover every original family index, with no domain truncation. -/
def familyChunkIndex (n : ℕ) (hn : 0<n) (block : ℕ) (j : Fin 64) : Fin n :=
  ⟨(64*block+j.val)%n,Nat.mod_lt _ hn⟩

theorem all_family_indices_of_checked_chunks {n blocks : ℕ} (hn : 0<n)
    (hcap : n≤64*blocks) (P : Fin n → Prop)
    (hblocks : ∀ block : Fin blocks,∀ j : Fin 64,P (familyChunkIndex n hn block.val j)) :
    ∀ m,P m := by
  intro m
  have hm:=m.isLt
  let block : Fin blocks := ⟨m.val/64,by omega⟩
  let j : Fin 64 := ⟨m.val%64,Nat.mod_lt _ (by decide)⟩
  have he : familyChunkIndex n hn block.val j=m := by
    apply Fin.ext
    change (64*(m.val/64)+m.val%64)%n=m.val
    have hh : 64*(m.val/64)+m.val%64=m.val := by omega
    rw [hh,Nat.mod_eq_of_lt hm]
  simpa only [he] using hblocks block j

/-- Exact encoded-key agreement transfers a completed actual family collection.
No new profile, domain, support, or positive-witness assumption is introduced. -/
theorem actual_family_obstructions_of_checked_key_map
    {n : ℕ} (family : Fin 7) (keys : Fin n → CaseKey)
    (hsize : familySize family=n)
    (hcodes : ∀ m,keyCode (keys m).1 (keys m).2.1 (keys m).2.2=
      (familyKeyCodes family).getD m.val 0)
    (hactual : ∀ m,ActualRawKeyObstruction (keys m)) :
    FamilyOriginalRawObstructions family := by
  intro m i a c hm
  let j : Fin n := ⟨m.val,by rw [← hsize];exact m.isLt⟩
  have hcode : keyCode (keys j).1 (keys j).2.1 (keys j).2.2=keyCode i a c :=
    (hcodes j).trans hm
  have he:=keyCode_injective hcode
  have heq : keys j=(i,a,c) := Prod.ext he.1 (Prod.ext he.2.1 he.2.2)
  intro r hr D hD e hc
  exact @hactual j r hr D hD e (by simpa only [heq] using hc)

theorem every_actual_representative_impossible_of_all_named_families
    (hfamilies : ∀ family,FamilyOriginalRawObstructions family)
    (i : Fin 40) (a c : Fin 27) (hrep : isRepresentativePair i a c=true) :
    ActualRawKeyObstruction (i,a,c) := by
  obtain ⟨family,m,hkey⟩:=every_representative_in_named_family_packed i a c hrep
  exact hfamilies family m i a c hkey

/-- Conditional point-six composition. The seven complete actual-family
obligations remain explicit until their separate collection bridges are proved. -/
theorem actual_sem_live12_point6_impossible_of_all_named_families
    (hfamilies : ∀ family,FamilyOriginalRawObstructions family)
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉PC.flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hk : D.wt2 (vec 8 x)=6) : False := by
  obtain ⟨E,e,i,a,c,hE,hrep,hcomplete⟩:=
    original_any_SEM_point6_complete_representative_pair_cover hr D hD x hx hs hl hk
  exact every_actual_representative_impossible_of_all_named_families
    hfamilies i a c hrep hr E hE e hcomplete.raw

end Sl3Rank.Sl3.Sem12FamilyCover
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_family_obstructions_of_checked_key_map
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.every_actual_representative_impossible_of_all_named_families
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.actual_sem_live12_point6_impossible_of_all_named_families
#print axioms Sl3Rank.Sl3.Sem12FamilyCover.all_family_indices_of_checked_chunks
