import sl3_F_2.plane65_capacity13_18.Main

namespace Sl3Rank.RegularTwoEights
set_option maxHeartbeats 800000
set_option synthInstance.maxSize 4096
set_option maxRecDepth 10000

abbrev Color := Fin 2 → F2

def kernelIndex (u : Color) : Fin 3 := if u 0=0 then 0 else if u 1=0 then 1 else 2

def sharedIndex (u v : Color) : Fin 3 :=
  if binaryPointEval u 0=1 ∧ binaryPointEval v 0=1 then 0
  else if binaryPointEval u 1=1 ∧ binaryPointEval v 1=1 then 1 else 2

/-- Name the two distinct nonzero line colors1 and2 and their third color3;
this is a label map, without changing any decomposition or actual tensor. -/
def colorCode (u v w : Color) : Fin 4 :=
  if binaryPointEval w (kernelIndex v)=0 then
    if binaryPointEval w (kernelIndex u)=0 then 0 else 2
  else if binaryPointEval w (kernelIndex u)=0 then 1 else 3

theorem color_label_facts (u v : Color) (hu : u≠0) (hv : v≠0) (hne : u≠v) :
    binaryPointEval u (kernelIndex u)=0 ∧ binaryPointEval v (kernelIndex v)=0 ∧
    binaryPointEval u (sharedIndex u v)=1 ∧ binaryPointEval v (sharedIndex u v)=1 ∧
    colorCode u v u=1 ∧ colorCode u v v=2 ∧
    (∀ w,colorCode u v w=0 ↔ w=0) ∧
    (∀ w,binaryPointEval w (kernelIndex v)=1 ↔ colorCode u v w=1 ∨ colorCode u v w=3) ∧
    (∀ w,binaryPointEval w (kernelIndex u)=1 ↔ colorCode u v w=2 ∨ colorCode u v w=3) ∧
    (∀ w,binaryPointEval w (sharedIndex u v)=1 ↔ colorCode u v w=1 ∨ colorCode u v w=2) ∧
    (∀ w z,colorCode u v w=colorCode u v z ↔ w=z) ∧
    (∀ i : Fin 3,i=kernelIndex v ∨ i=kernelIndex u ∨ i=sharedIndex u v) := by
  revert hu hv hne
  exact (by decide +kernel : ∀ (u v : Color),u≠0 → v≠0 → u≠v →
    binaryPointEval u (kernelIndex u)=0 ∧ binaryPointEval v (kernelIndex v)=0 ∧
    binaryPointEval u (sharedIndex u v)=1 ∧ binaryPointEval v (sharedIndex u v)=1 ∧
    colorCode u v u=1 ∧ colorCode u v v=2 ∧
    (∀ w,colorCode u v w=0 ↔ w=0) ∧
    (∀ w,binaryPointEval w (kernelIndex v)=1 ↔ colorCode u v w=1 ∨ colorCode u v w=3) ∧
    (∀ w,binaryPointEval w (kernelIndex u)=1 ↔ colorCode u v w=2 ∨ colorCode u v w=3) ∧
    (∀ w,binaryPointEval w (sharedIndex u v)=1 ↔ colorCode u v w=1 ∨ colorCode u v w=2) ∧
    (∀ w z,colorCode u v w=colorCode u v z ↔ w=z) ∧
    (∀ i : Fin 3,i=kernelIndex v ∨ i=kernelIndex u ∨ i=sharedIndex u v)) u v

theorem binary_distinct_columns_rank_two {t : Type*} [Fintype t]
    (B : Matrix (Fin 2) t F2) (s q : t) (hs : (fun i => B i s)≠0)
    (hq : (fun i => B i q)≠0) (hne : (fun i => B i s)≠(fun i => B i q)) :
    2≤B.rank := by
  by_contra hn
  exact hne (binary_rank_one_columns_equal B (by omega) s q hs hq)

end Sl3Rank.RegularTwoEights
#print axioms Sl3Rank.RegularTwoEights.color_label_facts
