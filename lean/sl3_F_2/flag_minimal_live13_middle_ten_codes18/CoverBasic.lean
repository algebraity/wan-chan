import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CoverData

namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 80000000
set_option maxRecDepth 300000

def fastIncidence (c : Fin 16 → ℕ) (u : Fin 16) : ℕ :=
  ∑ q : Fin 16,if incidenceFlags u q=true then c q else 0

theorem fastIncidence_eq (c : Fin 16 → ℕ) (u : Fin 16) : fastIncidence c u=incidence c u := by
  simp only [fastIncidence,incidence,incidenceFlags_checked]

def zeroCount (c : Fin 16 → ℕ) (p : CoverPencil) : ℕ := (p.zeros.map c).sum

def CoverValid (c : Fin 16 → ℕ) : Prop :=
  (∀ p∈coverPoints,p.floor≤fastIncidence c p.input) ∧
  (∀ p∈coverPencils,zeroCount c p≤13-p.bound) ∧
  (∀ q∈([2,3,4,5] : List (Fin 16)),fastIncidence c q≠5)

def CertificateOK (c : Fin 16 → ℕ) (z : ℕ × ℕ) : Prop :=
  if z.1=0 then z.2<coverPoints.length ∧
    fastIncidence c (coverPoints.getD z.2 default).input<(coverPoints.getD z.2 default).floor
  else if z.1=1 then z.2<coverPencils.length ∧
    13-(coverPencils.getD z.2 default).bound<zeroCount c (coverPencils.getD z.2 default)
  else if z.1=2 then z.2<16 ∧ (Fin.ofNat 16 z.2)∈([2,3,4,5] : List (Fin 16)) ∧
    fastIncidence c (Fin.ofNat 16 z.2)=5
  else z.1=3 ∧ z.2<survivors.length ∧ c=survivors.getD z.2 (fun _ => 0)

instance (c : Fin 16 → ℕ) (z : ℕ × ℕ) : Decidable (CertificateOK c z) := by
  unfold CertificateOK
  infer_instance

theorem survivors_length : survivors.length=64 := by decide +kernel

theorem forall2_witness {α β : Type*} {P : α → β → Prop} {xs : List α} {ys : List β}
    (h : List.Forall₂ P xs ys) : ∀ x∈xs,∃ y∈ys,P x y := by
  induction h with
  | nil => simp
  | @cons x y xs ys hxy htail ih =>
    intro a ha
    rcases List.mem_cons.1 ha with rfl | ha
    · exact ⟨y,List.mem_cons_self,hxy⟩
    · obtain ⟨b,hb,hab⟩ := ih a ha
      exact ⟨b,List.mem_cons_of_mem _ hb,hab⟩

theorem getD_member {α : Type*} (xs : List α) (i : ℕ) (hi : i<xs.length) (d : α) : xs.getD i d∈xs := by
  rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem hi,Option.getD_some]
  exact List.getElem_mem hi

theorem certificate_sound (c : Fin 16 → ℕ) (hv : CoverValid c) (z : ℕ × ℕ) (hz : CertificateOK c z) :
    ∃ i : Fin 64,c=survivors.getD i (fun _ => 0) := by
  unfold CertificateOK at hz
  split_ifs at hz with h0 h1 h2
  · have hb := hv.1 _ (getD_member coverPoints z.2 hz.1 default)
    omega
  · have hb := hv.2.1 _ (getD_member coverPencils z.2 hz.1 default)
    omega
  · exact False.elim (hv.2.2 _ hz.2.1 hz.2.2)
  · refine ⟨⟨z.2,?_⟩,hz.2.2⟩
    rw [survivors_length] at hz
    exact hz.2.1

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.certificate_sound
