import sl3_F_2.triangle_free_min6_residual18.MissingCheck00
import sl3_F_2.triangle_free_min6_residual18.MissingCheck01
import sl3_F_2.triangle_free_min6_residual18.MissingCheck02
import sl3_F_2.triangle_free_min6_residual18.MissingCheck03
import sl3_F_2.triangle_free_min6_residual18.MissingCheck04
import sl3_F_2.triangle_free_min6_residual18.MissingCheck05
import sl3_F_2.triangle_free_min6_residual18.MissingCheck06
import sl3_F_2.triangle_free_min6_residual18.MissingCheck07
import sl3_F_2.triangle_free_min6_residual18.MissingCheck08
import sl3_F_2.triangle_free_min6_residual18.MissingCheck09
import sl3_F_2.triangle_free_min6_residual18.MissingCheck10
import sl3_F_2.triangle_free_min6_residual18.MissingCheck11
import sl3_F_2.triangle_free_min6_residual18.MissingCheck12
import sl3_F_2.triangle_free_min6_residual18.MissingCheck13
import sl3_F_2.triangle_free_min6_residual18.MissingCheck14
import sl3_F_2.triangle_free_min6_residual18.MissingCheck15
import sl3_F_2.triangle_free_min6_residual18.MissingCheck16
import sl3_F_2.triangle_free_min6_residual18.MissingCheck17
import sl3_F_2.triangle_free_min6_residual18.MissingCheck18

namespace Sl3Rank.TriangleFreeResidual.MissingTransport
open Finset Matrix Bits
set_option maxHeartbeats 2400000
attribute [local irreducible] group0 group1 group2 group3 group4 group5 group6 group7 group8 group9 group10 group11 group12 group13 group14 group15 group16 group17 group18
 theorem records_ready : ∀ r∈records,Ready r := by
  have h0 := group0_ready
  have h1 : ∀ r∈(group0)++group1,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0) (l₂ := group1)).2 ⟨h0,group1_ready⟩
  have h2 : ∀ r∈(group0++group1)++group2,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1) (l₂ := group2)).2 ⟨h1,group2_ready⟩
  have h3 : ∀ r∈(group0++group1++group2)++group3,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2) (l₂ := group3)).2 ⟨h2,group3_ready⟩
  have h4 : ∀ r∈(group0++group1++group2++group3)++group4,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3) (l₂ := group4)).2 ⟨h3,group4_ready⟩
  have h5 : ∀ r∈(group0++group1++group2++group3++group4)++group5,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4) (l₂ := group5)).2 ⟨h4,group5_ready⟩
  have h6 : ∀ r∈(group0++group1++group2++group3++group4++group5)++group6,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5) (l₂ := group6)).2 ⟨h5,group6_ready⟩
  have h7 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6)++group7,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6) (l₂ := group7)).2 ⟨h6,group7_ready⟩
  have h8 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7)++group8,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7) (l₂ := group8)).2 ⟨h7,group8_ready⟩
  have h9 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7++group8)++group9,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7++group8) (l₂ := group9)).2 ⟨h8,group9_ready⟩
  have h10 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7++group8++group9)++group10,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7++group8++group9) (l₂ := group10)).2 ⟨h9,group10_ready⟩
  have h11 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10)++group11,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10) (l₂ := group11)).2 ⟨h10,group11_ready⟩
  have h12 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11)++group12,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11) (l₂ := group12)).2 ⟨h11,group12_ready⟩
  have h13 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12)++group13,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12) (l₂ := group13)).2 ⟨h12,group13_ready⟩
  have h14 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12++group13)++group14,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12++group13) (l₂ := group14)).2 ⟨h13,group14_ready⟩
  have h15 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12++group13++group14)++group15,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12++group13++group14) (l₂ := group15)).2 ⟨h14,group15_ready⟩
  have h16 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12++group13++group14++group15)++group16,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12++group13++group14++group15) (l₂ := group16)).2 ⟨h15,group16_ready⟩
  have h17 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12++group13++group14++group15++group16)++group17,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12++group13++group14++group15++group16) (l₂ := group17)).2 ⟨h16,group17_ready⟩
  have h18 : ∀ r∈(group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12++group13++group14++group15++group16++group17)++group18,Ready r :=
    (List.forall_mem_append (p := Ready) (l₁ := group0++group1++group2++group3++group4++group5++group6++group7++group8++group9++group10++group11++group12++group13++group14++group15++group16++group17) (l₂ := group18)).2 ⟨h17,group18_ready⟩
  exact h18

theorem affineNat_vec (r : Rec) (x : ℕ) :
    vec 4 (affineNat r x)=matrix r*ᵥvec 4 x+vec 4 r.translation := by
  funext i
  change bitF (xorSel x (fun j => r.columns.getD j 0) 4 ^^^ r.translation) i.val=
    (∑ j : Fin 4,bitF (r.columns.getD j.val 0) i.val*bitF x j.val)+bitF r.translation i.val
  rw [bitF_xor,bitF_xorSel]
  congr 1
  apply sum_congr rfl
  intro j _
  exact mul_comm _ _

end Sl3Rank.TriangleFreeResidual.MissingTransport
#print axioms Sl3Rank.TriangleFreeResidual.MissingTransport.records_ready
