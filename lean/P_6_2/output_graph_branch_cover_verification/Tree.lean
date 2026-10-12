import P_6_2.output_graph_branch_cover_verification.Local

namespace TanukiP62.OutputGraphBranchCover
open DistinctOutputProfile OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0

def LocalCover {N : Nat} (nodes : Fin N → Node) (R : Packed → Nat) (w : Fin 256 → Nat) : Prop :=
  ∀ (i : Fin N) (v : Packed),Survives R w (nodes i) v →
    ∃ j : Fin N,j.val < i.val ∧ ChildBinding (nodes i) (nodes j) v

/-- Strong induction excludes every stored prefix. There are no depth-eight
nodes, and no assumption about reachability or unique parent edges. -/
theorem every_node_fails {N : Nat} (nodes : Fin N → Node) (R : Packed → Nat) (w : Fin 256 → Nat)
    (hc : LocalCover nodes R w) (i : Fin N) :
    ¬ ∃ F : Coeff →ₗ[F2] Packed,Embedding R w F ∧
      Normalized (fun d => F (unit d)) ∧ Matches (nodes i) F := by
  have hall : ∀ k : Nat,∀ hk : k<N,
      ¬ ∃ F : Coeff →ₗ[F2] Packed,Embedding R w F ∧
        Normalized (fun d => F (unit d)) ∧ Matches (nodes ⟨k,hk⟩) F := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro hk
      rintro ⟨F,hF,hn,hm⟩
      have hs := next_survives R w (nodes ⟨k,hk⟩) F hF hn hm
      obtain ⟨j,hj,hbind⟩ := hc ⟨k,hk⟩ (F (unit (nodes ⟨k,hk⟩).depth)) hs
      exact ih j.val hj j.isLt ⟨F,hF,hn,child_matches _ _ _ hbind F hm rfl⟩
  exact hall i.val i.isLt

/-- A checked explicit depth-zero root refutes every normalized embedding. -/
theorem root_fails {N : Nat} (nodes : Fin N → Node) (R : Packed → Nat) (w : Fin 256 → Nat)
    (hc : LocalCover nodes R w) (root : Fin N) (hr : (nodes root).depth.val=0) :
    ¬ ∃ F : Coeff →ₗ[F2] Packed,Embedding R w F ∧ Normalized (fun d => F (unit d)) := by
  rintro ⟨F,hF,hn⟩
  apply every_node_fails nodes R w hc root
  refine ⟨F,hF,hn,?_⟩
  intro i hi
  rw [hr] at hi
  omega

/-- The caller supplies the proved finite-group normalization endpoint;
it cannot be replaced by a raw native success flag. -/
theorem no_embedding_of_normalization {N : Nat} (nodes : Fin N → Node)
    (R : Packed → Nat) (w : Fin 256 → Nat) (hc : LocalCover nodes R w)
    (root : Fin N) (hr : (nodes root).depth.val=0)
    (normalize : ∀ F : Coeff →ₗ[F2] Packed,Embedding R w F →
      ∃ F' : Coeff →ₗ[F2] Packed,Embedding R w F' ∧ Normalized (fun d => F' (unit d))) :
    ¬ ∃ F : Coeff →ₗ[F2] Packed,Embedding R w F := by
  rintro ⟨F,hF⟩
  exact root_fails nodes R w hc root hr (normalize F hF)

/-- Expensive span/stabilizer meanings may be carried as an invariant along
an actual root path. No parent table or reachability fact is required. -/
def ConditionalLocalCover {N : Nat} (nodes : Fin N → Node)
    (R : Packed → Nat) (w : Fin 256 → Nat) (Valid : Fin N → Prop) : Prop :=
  ∀ (i : Fin N),Valid i → ∀ v : Packed,Survives R w (nodes i) v →
    ∃ j : Fin N,j.val < i.val ∧ ChildBinding (nodes i) (nodes j) v ∧ Valid j

theorem every_valid_node_fails {N : Nat} (nodes : Fin N → Node)
    (R : Packed → Nat) (w : Fin 256 → Nat) (Valid : Fin N → Prop)
    (hc : ConditionalLocalCover nodes R w Valid) (i : Fin N) (hi : Valid i) :
    ¬ ∃ F : Coeff →ₗ[F2] Packed,Embedding R w F ∧
      Normalized (fun d => F (unit d)) ∧ Matches (nodes i) F := by
  have hall : ∀ k : Nat,∀ hk : k<N,Valid ⟨k,hk⟩ →
      ¬ ∃ F : Coeff →ₗ[F2] Packed,Embedding R w F ∧
        Normalized (fun d => F (unit d)) ∧ Matches (nodes ⟨k,hk⟩) F := by
    intro k
    induction k using Nat.strong_induction_on with
    | h k ih =>
      intro hk hvalid
      rintro ⟨F,hF,hn,hm⟩
      have hs := next_survives R w (nodes ⟨k,hk⟩) F hF hn hm
      obtain ⟨j,hj,hbind,hvalidj⟩ := hc ⟨k,hk⟩ hvalid (F (unit (nodes ⟨k,hk⟩).depth)) hs
      exact ih j.val hj j.isLt hvalidj ⟨F,hF,hn,child_matches _ _ _ hbind F hm rfl⟩
  exact hall i.val i.isLt hi

theorem valid_root_fails {N : Nat} (nodes : Fin N → Node)
    (R : Packed → Nat) (w : Fin 256 → Nat) (Valid : Fin N → Prop)
    (hc : ConditionalLocalCover nodes R w Valid) (root : Fin N)
    (hv : Valid root) (hr : (nodes root).depth.val=0) :
    ¬ ∃ F : Coeff →ₗ[F2] Packed,Embedding R w F ∧ Normalized (fun d => F (unit d)) := by
  rintro ⟨F,hF,hn⟩
  apply every_valid_node_fails nodes R w Valid hc root hv
  refine ⟨F,hF,hn,?_⟩
  intro i hi
  rw [hr] at hi
  omega

#print axioms every_valid_node_fails
#print axioms valid_root_fails

#print axioms every_node_fails
#print axioms root_fails
#print axioms no_embedding_of_normalization
end
end TanukiP62.OutputGraphBranchCover
