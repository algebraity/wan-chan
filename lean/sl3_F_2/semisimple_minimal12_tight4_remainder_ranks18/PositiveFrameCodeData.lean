import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.ActiveFrameUniqueness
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

def representativeFirst : Fin 59 → Fin 4 → ℕ := ![![2,8,16,32],![2,8,16,34],![2,8,16,40],![2,8,16,42],![2,8,16,48],![2,8,16,50],![2,8,16,56],![2,8,16,58],![2,8,18,40],![2,8,18,42],![2,8,18,48],![2,8,18,50],![2,8,18,56],![2,8,18,58],![2,8,24,34],![2,8,24,42],![2,8,24,50],![2,8,24,58],![2,8,26,42],![2,8,26,50],![2,8,26,58],![2,16,24,34],![2,16,24,40],![2,16,24,42],![2,16,24,50],![2,16,24,56],![2,16,24,58],![2,16,26,40],![2,16,26,42],![2,16,26,50],![2,16,26,56],![2,16,26,58],![2,18,24,40],![2,18,24,42],![2,18,24,56],![2,18,24,58],![2,18,26,40],![2,18,26,42],![2,18,32,40],![2,18,32,42],![2,18,32,56],![2,18,32,58],![2,18,34,56],![2,18,34,58],![2,18,40,50],![2,24,34,40],![2,24,34,42],![2,24,40,56],![2,24,40,58],![2,24,42,56],![2,26,34,40],![2,26,34,42],![2,26,40,56],![18,24,34,42],![18,24,40,42],![18,24,42,58],![18,24,50,58],![18,26,40,42],![18,26,40,56]]
def representativeThird : Fin 59 → Fin 4 → ℕ := ![![16,32,2,8],![24,32,2,8],![16,40,2,8],![24,40,2,8],![16,32,10,8],![24,32,10,8],![16,40,10,8],![24,40,10,8],![18,40,2,8],![26,40,2,8],![26,32,10,8],![18,32,10,8],![26,40,10,8],![18,40,10,8],![24,34,2,8],![24,42,2,8],![24,42,10,8],![24,34,10,8],![26,42,2,8],![18,42,10,8],![18,34,10,8],![24,34,32,8],![16,42,40,8],![24,42,40,8],![24,42,32,8],![16,34,40,8],![24,34,40,8],![56,42,40,8],![48,42,40,8],![56,42,32,8],![56,34,40,8],![48,34,40,8],![58,42,40,8],![50,42,40,8],![50,34,40,8],![58,34,40,8],![18,42,40,8],![26,42,40,8],![18,2,40,32],![50,2,40,32],![50,34,40,32],![18,34,40,32],![26,34,40,32],![58,34,40,32],![18,42,32,40],![58,2,42,34],![24,2,42,34],![16,40,34,42],![58,40,34,42],![50,40,34,42],![56,2,42,34],![26,2,42,34],![56,40,34,42],![24,26,50,58],![42,40,50,58],![24,40,58,50],![24,18,58,50],![42,40,26,18],![56,40,26,18]]
def sharedSlotCodes : Fin 24 → Fin 4 → Fin 4 := ![![0,1,2,3],![0,1,3,2],![0,2,1,3],![0,2,3,1],![0,3,1,2],![0,3,2,1],![1,0,2,3],![1,0,3,2],![1,2,0,3],![1,2,3,0],![1,3,0,2],![1,3,2,0],![2,0,1,3],![2,0,3,1],![2,1,0,3],![2,1,3,0],![2,3,0,1],![2,3,1,0],![3,0,1,2],![3,0,2,1],![3,1,0,2],![3,1,2,0],![3,2,0,1],![3,2,1,0]]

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
