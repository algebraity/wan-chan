import P_6_3.encoding_semantics.LinearForms

open scoped BigOperators
namespace TanukiP63.ProjectiveNormalization
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

/-- The highest nonzero coefficient, or one for the zero vector. In F3 its
inverse equals itself, so it is the normalization multiplier. -/
def scale (h : VecIn) : F3 :=
  if h 5 ≠ 0 then h 5 else
  if h 4 ≠ 0 then h 4 else
  if h 3 ≠ 0 then h 3 else
  if h 2 ≠ 0 then h 2 else
  if h 1 ≠ 0 then h 1 else
  if h 0 ≠ 0 then h 0 else 1

def normalized (h : VecIn) : Prop :=
  ∀ i : Fin 6, h i=2 → ∃ j : Fin 6, i.val<j.val ∧ h j≠0

def normalize (h : VecIn) : VecIn := fun i => scale h*h i

theorem nonzero_square : ∀ x : F3, x≠0 → x*x=1 := by decide +kernel

theorem scale_square (h : VecIn) : scale h*scale h=1 := by
  unfold scale
  split_ifs <;> first | apply nonzero_square; assumption | norm_num

theorem normalize_normalized : ∀ h : VecIn, normalized (normalize h) := by
  unfold normalized normalize scale
  decide +kernel

def normalizedFirst {r : Nat} (u : Fin r → VecIn) : Fin r → VecIn :=
  fun s => normalize (u s)

def normalizedOutput {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut) : Fin r → VecOut :=
  fun s k => (scale (u s)*scale (v s))*w s k

theorem contribution_preserved (u v : VecIn) (w : VecOut) (i j : Fin 6) (k : Fin 11) :
    normalize u i*normalize v j*((scale u*scale v)*w k)=u i*v j*w k := by
  unfold normalize
  calc
    _ = (scale u*scale u)*(scale v*scale v)*(u i*v j*w k) := by ring
    _ = _ := by rw [scale_square,scale_square]; ring

theorem normalized_exact {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (h : coefficientExact u v w) :
    coefficientExact (normalizedFirst u) (normalizedFirst v) (normalizedOutput u v w) := by
  intro i j k
  simpa only [normalizedFirst,normalizedOutput,contribution_preserved] using h i j k

theorem normalize_exists {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (h : coefficientExact u v w) :
    ∃ (u' v' : Fin r → VecIn) (w' : Fin r → VecOut),
      coefficientExact u' v' w' ∧ (∀ s,normalized (u' s)) ∧ (∀ s,normalized (v' s)) := by
  exact ⟨normalizedFirst u,normalizedFirst v,normalizedOutput u v w,
    normalized_exact u v w h,fun s => normalize_normalized (u s),fun s => normalize_normalized (v s)⟩

#print axioms scale_square
#print axioms normalize_normalized
#print axioms contribution_preserved
#print axioms normalized_exact
#print axioms normalize_exists
end
end TanukiP63.ProjectiveNormalization
