import P_6_3.four_evaluation_product_normalization.Prefix
import P_6_3.four_evaluation_product_normalization.Sorting

open scoped BigOperators
namespace TanukiP63.FourEvaluation
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
open ProjectiveNormalization

/-- Full field shape supported by the constructive four-evaluation exchange. -/
def Shape (u v : Rows) (w : Outputs) : Prop :=
  (∀ a : Fin 4, u (slot a)=selected a ∧ v (slot a)=selected a) ∧
  (∀ s, normalized (u s) ∧ normalized (v s) ∧ u s≠0 ∧ v s≠0) ∧
  (∀ a : Fin 4, ∀ s, evaluation a (w s)=if s=slot a then 1 else 0)

theorem selected_scale : ∀ a : Fin 4, scale (selected a)=1 := by
  unfold scale selected
  decide +kernel

theorem selected_nonzero : ∀ a : Fin 4, selected a≠0 := by
  unfold selected
  decide +kernel

theorem selected_normalize (a : Fin 4) : ProjectiveNormalization.normalize (selected a)=selected a := by
  funext i
  simp only [ProjectiveNormalization.normalize,selected_scale,one_mul]

theorem scale_nonzero (u : VecIn) : scale u≠0 := by
  intro hz
  have hh := scale_square u
  rw [hz,zero_mul] at hh
  exact zero_ne_one hh

theorem normalize_nonzero (u : VecIn) (hu : u≠0) : ProjectiveNormalization.normalize u≠0 := by
  intro hz
  apply hu
  funext i
  have hi := congrFun hz i
  change scale u*u i=0 at hi
  exact (mul_eq_zero.mp hi).resolve_left (scale_nonzero u)

def ZeroInputs (u v : Rows) (s : Fin 14) : Prop := u s=0 ∨ v s=0

def cleanInput (u v : Rows) : Rows := by
  classical
  exact fun s => if ZeroInputs u v s then selected 1 else u s

def cleanOutput (u v : Rows) (w : Outputs) : Outputs := by
  classical
  exact fun s => if ZeroInputs u v s then 0 else w s

theorem clean_contribution (u v : Rows) (w : Outputs) (s : Fin 14)
    (i j : Fin 6) (k : Fin 11) :
    cleanInput u v s i*cleanInput v u s j*cleanOutput u v w s k=u s i*v s j*w s k := by
  by_cases hs : ZeroInputs u v s
  · have hsym : ZeroInputs v u s := Or.symm hs
    simp only [cleanInput,cleanOutput,ite_eq_left hs,ite_eq_left hsym,Pi.zero_apply,mul_zero]
    rcases hs with hu | hv
    · rw [hu,Pi.zero_apply,zero_mul,zero_mul]
    · rw [hv,Pi.zero_apply,mul_zero,zero_mul]
  · have hsym : ¬ZeroInputs v u s := fun h => hs (Or.symm h)
    simp only [cleanInput,cleanOutput,ite_eq_right hs,ite_eq_right hsym]

theorem clean_exact (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    coefficientExact (cleanInput u v) (cleanInput v u) (cleanOutput u v w) := by
  intro i j k
  simp only [clean_contribution]
  exact he i j k

theorem clean_nonzero (u v : Rows) : ∀ s, cleanInput u v s≠0 := by
  intro s
  by_cases hs : ZeroInputs u v s
  · simpa only [cleanInput,ite_eq_left hs] using selected_nonzero 1
  · simp only [cleanInput,ite_eq_right hs]
    exact fun hz => hs (Or.inl hz)

theorem clean_four (u v : Rows) (w : Outputs)
    (hh : ∀ a : Fin 4, u (slot a)=selected a ∧ v (slot a)=selected a ∧
      ∀ s,evaluation a (w s)=if s=slot a then 1 else 0) :
    ∀ a : Fin 4, cleanInput u v (slot a)=selected a ∧ cleanInput v u (slot a)=selected a ∧
      ∀ s,evaluation a (cleanOutput u v w s)=if s=slot a then 1 else 0 := by
  intro a
  have hs : ¬ZeroInputs u v (slot a) := by
    intro hz
    rcases hz with hu | hv
    · exact selected_nonzero a ((hh a).1.symm.trans hu)
    · exact selected_nonzero a ((hh a).2.1.symm.trans hv)
  have hsym : ¬ZeroInputs v u (slot a) := fun hz => hs (Or.symm hz)
  refine ⟨?_,?_,?_⟩
  · simpa only [cleanInput,ite_eq_right hs] using (hh a).1
  · simpa only [cleanInput,ite_eq_right hsym] using (hh a).2.1
  · intro s
    by_cases hz : ZeroInputs u v s
    · have hne : s≠slot a := by intro heq;subst s;exact hs hz
      simp only [cleanOutput,ite_eq_left hz,ite_eq_right hne,evaluation,outputEval,Pi.zero_apply,mul_zero,Finset.sum_const_zero]
    · simpa only [cleanOutput,ite_eq_right hz] using (hh a).2.2 s

theorem shape_exists (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    ∃ u' v' : Rows, ∃ w' : Outputs, coefficientExact u' v' w' ∧ Shape u' v' w' := by
  obtain ⟨ua,va,wa,hea,hfa⟩ := four_fixed_exists u v w he
  let uc := cleanInput ua va
  let vc := cleanInput va ua
  let wc := cleanOutput ua va wa
  have hec := clean_exact ua va wa hea
  have hfc := clean_four ua va wa hfa
  let un := normalizedFirst uc
  let vn := normalizedFirst vc
  let wn := normalizedOutput uc vc wc
  refine ⟨un,vn,wn,normalized_exact uc vc wc hec,?_,?_,?_⟩
  · intro a
    constructor
    · change ProjectiveNormalization.normalize (cleanInput ua va (slot a))=selected a
      rw [(hfc a).1]
      exact selected_normalize a
    · change ProjectiveNormalization.normalize (cleanInput va ua (slot a))=selected a
      rw [(hfc a).2.1]
      exact selected_normalize a
  · intro s
    exact ⟨normalize_normalized _,normalize_normalized _,
      normalize_nonzero _ (clean_nonzero ua va s),normalize_nonzero _ (clean_nonzero va ua s)⟩
  · intro a s
    change evaluation a (fun k => (scale (uc s)*scale (vc s))*wc s k)=_
    rw [evaluation_scale,(hfc a).2.2]
    by_cases hs : s=slot a
    · subst s
      change (scale (cleanInput ua va (slot a))*scale (cleanInput va ua (slot a))*(if slot a=slot a then 1 else 0))=_
      rw [(hfc a).1,(hfc a).2.1,selected_scale]
      simp only [ite_true,one_mul]
    · simp only [ite_eq_right hs,mul_zero]

#print axioms selected_scale
#print axioms clean_contribution
#print axioms clean_four
#print axioms shape_exists
end
end TanukiP63.FourEvaluation
