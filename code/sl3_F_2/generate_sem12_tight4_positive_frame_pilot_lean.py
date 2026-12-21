"""Export a positive-code semantic interface and64-case pilot; no full-cover claim."""
from pathlib import Path
import hashlib, json

ROOT = Path('/hdd/math/sl3_tensor_rank')
NAME = 'semisimple_minimal12_tight4_remainder_ranks18'
HERE = ROOT / 'lean/sl3_F_2' / NAME
PREP = ROOT / '.work/agent3/sem12_tight4_positive_frame_catalogue_preparation/preparation.json'
PREP_SHA = 'd0e21796a1fd11b7a99535d7ae1c767baf191b435023c88d72bbe6e7df7663ef'

def array(rows):
    if rows and isinstance(rows[0], (list, tuple)):
        return '![' + ','.join(array(row) for row in rows) + ']'
    return '![' + ','.join(map(str, rows)) + ']'

def render_pilot(chosen, records):
    text = "import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PositiveFrameCodeSemantics\n\nnamespace Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames\nopen Matrix Finset Bits\nset_option maxHeartbeats 100000000\nset_option maxRecDepth 100000\n\ndef pilotFrameCodes : Fin 64 → ℕ := " + array(chosen) + "\ndef pilotFrameWitnesses : Fin 64 → Fin 3 → ℕ := " + array([records[i] for i in chosen]) + "\n\n"
    for i, code in enumerate(chosen):
        kernel, partner, witness = records[code]
        text += f"private theorem pilotFrameCase_{i:03d} : FrameCodeControl {code} {kernel} {partner} {witness} := by\n  unfold FrameCodeControl PositiveFrameControl NormalizesPair\n  decide +kernel\n\n"
    text += "theorem pilot64_positive_frame_controls : ∀ i : Fin 64,\n    FrameCodeControl (pilotFrameCodes i) (pilotFrameWitnesses i 0)\n      (pilotFrameWitnesses i 1) (pilotFrameWitnesses i 2) := by\n  intro i\n  fin_cases i\n"
    text += ''.join(f"  · exact pilotFrameCase_{i:03d}\n" for i in range(64))
    text += "\nend Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames\n#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.pilot64_positive_frame_controls\n"
    return text

def export():
    raw = PREP.read_bytes()
    assert hashlib.sha256(raw).hexdigest() == PREP_SHA
    data = json.loads(raw)
    target = HERE / 'PositiveFrameCodeData.lean'
    assert not target.exists()
    text = r'''import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.ActiveFrameUniqueness
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PhysicalProfileNormalization

namespace Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
open Matrix Finset Bits Sem12ProfileCounts
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

def frameMatrix (code : ℕ) : Matrix (Fin 4) (Fin 4) F2 :=
  fun i t => bitF code (i.val+4*t.val)

def frameLift : Matrix (Fin 8) (Fin 4) F2 :=
  fun k i => if k=activeFrameZIndex i then 1 else 0

def frameRightFactor : Matrix (Fin 8) (Fin 4) F2 :=
  fun k i => vec 8 (![16,32,2,8] i) k

def fullFrame (code : ℕ) (t : Fin 4) : Fin 8 → F2 :=
  frameLift *ᵥ fun i => frameMatrix code i t

def representativeFirst : Fin 59 → Fin 4 → ℕ := __FIRST__
def representativeThird : Fin 59 → Fin 4 → ℕ := __THIRD__
def sharedSlotCodes : Fin 24 → Fin 4 → Fin 4 := __PERMS__

theorem shared_slot_codes_bijective : ∀ p, Function.Bijective (sharedSlotCodes p) := by
  decide +kernel

noncomputable def sharedSlotPermutation (p : Fin 24) : Equiv.Perm (Fin 4) :=
  Equiv.ofBijective (sharedSlotCodes p) (shared_slot_codes_bijective p)

def normalizerRepresentative (w : ℕ) : Fin 59 := ⟨((w-1)/576)%59, Nat.mod_lt _ (by decide)⟩
def normalizerSymmetry (w : ℕ) : Fin 12 := ⟨((w-1)/48)%12, Nat.mod_lt _ (by decide)⟩
def normalizerSwap (w : ℕ) : Bool := decide (((w-1)/24)%2=1)
def normalizerPermutation (w : ℕ) : Fin 24 := ⟨(w-1)%24, Nat.mod_lt _ (by decide)⟩

def NormalizesPair (A C : Fin 4 → Fin 8 → F2) (w : ℕ) : Prop :=
  ∀ t,
    stabilizerMatrix (normalizerSymmetry w) *ᵥ
        (if normalizerSwap w then C else A)
          (sharedSlotPermutation (normalizerPermutation w) t) =
      vec 8 (representativeFirst (normalizerRepresentative w) t) ∧
    stabilizerMatrix (normalizerSymmetry w) *ᵥ
        (if normalizerSwap w then A else C)
          (sharedSlotPermutation (normalizerPermutation w) t) =
      vec 8 (representativeThird (normalizerRepresentative w) t)

def PositiveFrameControl (code partner w : ℕ) : Prop :=
  0<w ∧ w≤33984 ∧ partner<65536 ∧
    frameMatrix code * (frameMatrix partner)ᵀ=activeFrameSlice ∧
    NormalizesPair (fullFrame code) (fullFrame partner) w

def FrameCodeControl (code kernel partner w : ℕ) : Prop :=
  if kernel=0 then PositiveFrameControl code partner w else
    kernel<16 ∧ vec 4 kernel≠0 ∧ frameMatrix code *ᵥ vec 4 kernel=0

theorem frame_lift_projection : ∀ v : Fin 4 → F2, ∀ i,
    (frameLift *ᵥ v) (activeFrameZIndex i)=v i := by
  decide +kernel

theorem frame_lift_annihilates_entire_actual_radical (v : Fin 4 → F2) :
    ∀ u∈radical tau (vec 8 64), (frameLift *ᵥ v) ⬝ᵥ u=0 := by
  have hM : tau.contract1 (vec 8 64)*frameRightFactor=frameLift := by
    decide +kernel
  intro u hu
  rw [← hM, ← Matrix.mulVec_mulVec, dotProduct_comm, Matrix.dotProduct_mulVec,
    ← Matrix.mulVec_transpose, tau_isSymm.contract1_symm, mem_radical.1 hu, zero_dotProduct]

theorem frame_stabilizers_fix_actual_center : ∀ s : Fin 12,
    vec 8 64 ᵥ* stabilizerMatrix s=vec 8 64 := by
  decide +kernel

end Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.shared_slot_codes_bijective
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.frame_lift_projection
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.frame_lift_annihilates_entire_actual_radical
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.frame_stabilizers_fix_actual_center
'''
    text = text.replace('__FIRST__', array([r['B'] for r in data['representative_full_pairs']]))
    text = text.replace('__THIRD__', array([r['C'] for r in data['representative_full_pairs']]))
    text = text.replace('__PERMS__', array(data['shared_permutations']))
    target.write_text(text)
    semantics = HERE / 'PositiveFrameCodeSemantics.lean'
    assert not semantics.exists()
    semantics.write_text(r'''import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.PositiveFrameCodeData

namespace Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
open Matrix Finset Bits
set_option maxHeartbeats 10000000

theorem every_binary_square_frame_has_code (A : Matrix (Fin 4) (Fin 4) F2) :
    ∃ code : Fin 65536, frameMatrix code.val=A := by
  let equiv : Fin 4 × Fin 4 ≃ Fin 16 := finProdFinEquiv
  let f : Fin 16 → F2 := fun j => A (equiv.symm j).2 (equiv.symm j).1
  obtain ⟨code,hcode,hv⟩ := exists_vec 16 f
  refine ⟨⟨code,hcode⟩,?_⟩
  funext i t
  have hh : vec 16 code (equiv (t,i))=A i t := by
    rw [hv]
    simp only [f, Equiv.symm_apply_apply]
  change vec 16 code (equiv (t,i))=A i t
  exact hh

#print axioms every_binary_square_frame_has_code

theorem positive_control_of_nonsingular_code (code kernel partner w : ℕ)
    (hdet : (frameMatrix code).det≠0)
    (hcontrol : FrameCodeControl code kernel partner w) :
    PositiveFrameControl code partner w := by
  by_cases hk : kernel=0
  · unfold FrameCodeControl at hcontrol
    rw [if_pos hk] at hcontrol
    exact hcontrol
  · have hb : kernel<16 ∧ vec 4 kernel≠0 ∧ frameMatrix code *ᵥ vec 4 kernel=0 := by
      unfold FrameCodeControl at hcontrol
      rw [if_neg hk] at hcontrol
      exact hcontrol
    have hz : vec 4 kernel=0 := by
      calc
        _ = (frameMatrix code)⁻¹ *ᵥ (frameMatrix code *ᵥ vec 4 kernel) := by
          rw [Matrix.mulVec_mulVec, Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.2 hdet),
            Matrix.one_mulVec]
        _ = 0 := by rw [hb.2.2, Matrix.mulVec_zero]
    exact (hb.2.1 hz).elim

#print axioms positive_control_of_nonsingular_code

theorem full_original_pair_normalizes_of_checked_code
    (A C : Fin 4 → Fin 8 → F2) (code kernel partner w : ℕ)
    (hA : ∀ t u, u∈radical tau (vec 8 64) → A t ⬝ᵥ u=0)
    (hC : ∀ t u, u∈radical tau (vec 8 64) → C t ⬝ᵥ u=0)
    (hcode : (fun i t => A t (activeFrameZIndex i))=frameMatrix code)
    (hdet : (frameMatrix code).det≠0)
    (hpair : frameMatrix code * (fun i t => C t (activeFrameZIndex i))ᵀ=activeFrameSlice)
    (hcontrol : FrameCodeControl code kernel partner w) :
    NormalizesPair A C w := by
  obtain ⟨_hw,_hwb,_hpartner,hpaired,hnormal⟩ :=
    positive_control_of_nonsingular_code code kernel partner w hdet hcontrol
  have ha : A=fullFrame code := by
    funext t
    apply canonical_full_annihilator_vector_determined (A t) (fullFrame code t)
      (hA t) (frame_lift_annihilates_entire_actual_radical _)
    intro i
    exact (congrFun (congrFun hcode i) t).trans (frame_lift_projection (fun j => frameMatrix code j t) i).symm
  have hc : C=fullFrame partner := by
    apply actual_full_annihilating_paired_frame_unique (frameMatrix code) C (fullFrame partner)
      hdet hC (fun t => frame_lift_annihilates_entire_actual_radical _) hpair
    have hp : (fun i t => fullFrame partner t (activeFrameZIndex i))=frameMatrix partner := by
      funext i t
      exact frame_lift_projection (fun j => frameMatrix partner j t) i
    rw [hp]
    exact hpaired
  rw [ha,hc]
  exact hnormal

#print axioms full_original_pair_normalizes_of_checked_code

/-- Only the universal positive-code cover remains explicit. The original
slot equivalence and both full paired column families are otherwise derived. -/
theorem actual_canonical_tight4_frame_cover_of_positive_code_cover {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hw : D.wt2 (vec 8 64)=4)
    (hcover : ∀ code : Fin 65536, ∃ kernel partner w,
      FrameCodeControl code.val kernel partner w) :
    ∃ e : Fin 4 ≃ tightActive D, ∃ w : ℕ,
      NormalizesPair (fun t => D.a (e t)) (fun t => D.c (e t)) w := by
  obtain ⟨e,hpair,ha,_hc,hann⟩ := actual_canonical_tight4_same_original_paired_frame D hD hw
  obtain ⟨code,hcode⟩ := every_binary_square_frame_has_code
    (fun i t => D.a (e t) (activeFrameZIndex i))
  obtain ⟨kernel,partner,w,hcontrol⟩ := hcover code
  have hdetcode : (frameMatrix code.val).det≠0 := by
    rw [hcode]
    exact ha
  have hpaircode : frameMatrix code.val *
      (fun i t => D.c (e t) (activeFrameZIndex i))ᵀ=activeFrameSlice := by
    rw [hcode]
    exact hpair
  exact ⟨e,w,full_original_pair_normalizes_of_checked_code
    (fun t => D.a (e t)) (fun t => D.c (e t)) code.val kernel partner w
    (fun t u hu => (hann t u hu).1) (fun t u hu => (hann t u hu).2)
    hcode.symm hdetcode hpaircode hcontrol⟩

#print axioms actual_canonical_tight4_frame_cover_of_positive_code_cover

end Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
''')
    records = data['code_witness_records']
    chosen = []
    for representative in range(59):
        chosen.append(next(i for i, (k, c, w) in enumerate(records)
                           if k == 0 and ((w-1)//576) == representative))
    chosen += [0, 1]
    for predicate in [lambda k,c,w: k == 0 and ((w-1)//48)%12 != 0,
                      lambda k,c,w: k == 0 and ((w-1)//24)%2 == 1,
                      lambda k,c,w: k == 0 and (w-1)%24 != 0]:
        chosen.append(next(i for i, record in enumerate(records) if i not in chosen and predicate(*record)))
    assert len(chosen) == 64 and len(set(chosen)) == 64
    pilot = HERE / 'PositiveFrameCodePilot.lean'
    assert not pilot.exists()
    pilot.write_text(render_pilot(chosen, records))
    return [target, semantics, pilot]

if __name__ == '__main__':
    print(json.dumps({str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in export()}, indent=2))
