import sl3_F_2.flag_near5_line_block18.PlaneCompression

namespace Sl3Rank.AltThree.FlagLine
open Matrix Finset Bits
set_option maxHeartbeats 1400000
set_option maxRecDepth 100000

theorem append_span_three {n m : ℕ} (b : Fin n → V3) (d : Fin m → V3)
    (hb : Module.finrank F2 (Submodule.span F2 (Set.range b))=3) :
    Module.finrank F2 (Submodule.span F2 (Set.range (Fin.append b d)))=3 := by
  have hs : Submodule.span F2 (Set.range b)≤Submodule.span F2 (Set.range (Fin.append b d)) := by
    apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    exact Submodule.subset_span ⟨t.castAdd m,Fin.append_left b d t⟩
  have hl := Submodule.finrank_mono hs
  rw [hb] at hl
  have hu := Submodule.finrank_mono (show Submodule.span F2 (Set.range (Fin.append b d))≤⊤ from le_top)
  simp only [finrank_top,Module.finrank_pi,Fintype.card_fin] at hu
  omega

theorem zero_pair {n : ℕ} (E : Decomp (Fin 3) (Fin 3) (Fin 3) n) (hE : E.eval=0)
    (i : Fin 9) (j : Fin 3) : ∑ t : Fin n,productVector (E.b t) (E.c t) i*E.a t j=0 := by
  have hh := congrArg (fun T => T j (Fin.ofNat 3 (i.val/3)) (Fin.ofNat 3 (i.val%3))) hE
  change (∑ t : Fin n,E.a t j*E.b t (Fin.ofNat 3 (i.val/3))*E.c t (Fin.ofNat 3 (i.val%3)))=0 at hh
  calc
    _ = ∑ t : Fin n,E.a t j*E.b t (Fin.ofNat 3 (i.val/3))*E.c t (Fin.ofNat 3 (i.val%3)) := by
      apply sum_congr rfl
      intro t _
      change (_ * _)*_=_*_*_
      ring
    _ = 0 := hh

theorem two_extra_impossible {n : ℕ} (hn : n≤6) (a b c : Fin n → V3) (d : Fin 2 → V3)
    (α : V3) (r : Fin 7) (hα : α≠0)
    (hAlt : altSpace≤productSpan (Fin.append a ![α,α]) (Fin.append c ![planeA r,planeC r]))
    (hB : Module.finrank F2 (Submodule.span F2 (Set.range b))=3)
    (hzero : (Decomp.mk (Fin.append b d) (Fin.append a ![α,α])
      (Fin.append c ![planeA r,planeC r])).eval=0) : False := by
  let A := Fin.append a ![α,α]
  let B := Fin.append b d
  let C := Fin.append c ![planeA r,planeC r]
  let E : Decomp (Fin 3) (Fin 3) (Fin 3) (n+2) := ⟨B,A,C⟩
  let u : Fin (n+2) := Fin.natAdd n (0 : Fin 2)
  let v : Fin (n+2) := Fin.natAdd n (1 : Fin 2)
  have huA : A u=α := by simp only [A,u,Fin.append_right,Matrix.cons_val_zero]
  have hvA : A v=α := by simp only [A,v,Fin.append_right,Matrix.cons_val_one,Matrix.cons_val_zero]
  have huC : C u=planeA r := by simp only [C,u,Fin.append_right,Matrix.cons_val_zero]
  have hvC : C v=planeC r := by simp only [C,v,Fin.append_right,Matrix.cons_val_one,Matrix.cons_val_zero]
  exact compressed_impossible hn A B C hAlt (append_span_three b d hB)
    (zero_pair E hzero) u v (by rwa [huA]) (by rw [huC];exact (plane_facts r).1)
    (by rw [hvC];exact (plane_facts r).2.1) (huA.trans hvA.symm)
    (by rw [huC,hvC];exact (plane_facts r).2.2)

end Sl3Rank.AltThree.FlagLine
#print axioms Sl3Rank.AltThree.FlagLine.two_extra_impossible
