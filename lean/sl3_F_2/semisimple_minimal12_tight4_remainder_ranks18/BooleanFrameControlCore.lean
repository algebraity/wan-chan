import Mathlib.Data.Fin.VecNotation

namespace Sl3Rank.BooleanFrameControls
set_option maxRecDepth 100000
set_option maxHeartbeats 20000000

def dot4 (a b : Fin 4 → Bool) : Bool :=
  ((a 0 && b 0) ^^ (a 1 && b 1)) ^^ ((a 2 && b 2) ^^ (a 3 && b 3))

def zPositions : Fin 4 → ℕ := ![1,3,4,5]
def sliceRows : Fin 4 → ℕ := ![4,8,1,2]
def stabilizerRows : Fin 12 → Fin 8 → ℕ := ![![1,2,4,8,16,32,64,128],![1,2,69,10,48,32,64,129],![1,32,4,16,8,2,64,192],![1,32,69,48,10,2,64,193],![4,8,1,2,32,16,64,192],![4,8,69,10,48,16,64,196],![4,16,1,32,2,8,64,128],![4,16,69,48,10,8,64,132],![69,10,1,2,32,48,64,193],![69,10,4,8,16,48,64,132],![69,48,1,32,2,10,64,129],![69,48,4,16,8,10,64,196]]
def representativeFirst : Fin 59 → Fin 4 → ℕ := ![![2,8,16,32],![2,8,16,34],![2,8,16,40],![2,8,16,42],![2,8,16,48],![2,8,16,50],![2,8,16,56],![2,8,16,58],![2,8,18,40],![2,8,18,42],![2,8,18,48],![2,8,18,50],![2,8,18,56],![2,8,18,58],![2,8,24,34],![2,8,24,42],![2,8,24,50],![2,8,24,58],![2,8,26,42],![2,8,26,50],![2,8,26,58],![2,16,24,34],![2,16,24,40],![2,16,24,42],![2,16,24,50],![2,16,24,56],![2,16,24,58],![2,16,26,40],![2,16,26,42],![2,16,26,50],![2,16,26,56],![2,16,26,58],![2,18,24,40],![2,18,24,42],![2,18,24,56],![2,18,24,58],![2,18,26,40],![2,18,26,42],![2,18,32,40],![2,18,32,42],![2,18,32,56],![2,18,32,58],![2,18,34,56],![2,18,34,58],![2,18,40,50],![2,24,34,40],![2,24,34,42],![2,24,40,56],![2,24,40,58],![2,24,42,56],![2,26,34,40],![2,26,34,42],![2,26,40,56],![18,24,34,42],![18,24,40,42],![18,24,42,58],![18,24,50,58],![18,26,40,42],![18,26,40,56]]
def representativeThird : Fin 59 → Fin 4 → ℕ := ![![16,32,2,8],![24,32,2,8],![16,40,2,8],![24,40,2,8],![16,32,10,8],![24,32,10,8],![16,40,10,8],![24,40,10,8],![18,40,2,8],![26,40,2,8],![26,32,10,8],![18,32,10,8],![26,40,10,8],![18,40,10,8],![24,34,2,8],![24,42,2,8],![24,42,10,8],![24,34,10,8],![26,42,2,8],![18,42,10,8],![18,34,10,8],![24,34,32,8],![16,42,40,8],![24,42,40,8],![24,42,32,8],![16,34,40,8],![24,34,40,8],![56,42,40,8],![48,42,40,8],![56,42,32,8],![56,34,40,8],![48,34,40,8],![58,42,40,8],![50,42,40,8],![50,34,40,8],![58,34,40,8],![18,42,40,8],![26,42,40,8],![18,2,40,32],![50,2,40,32],![50,34,40,32],![18,34,40,32],![26,34,40,32],![58,34,40,32],![18,42,32,40],![58,2,42,34],![24,2,42,34],![16,40,34,42],![58,40,34,42],![50,40,34,42],![56,2,42,34],![26,2,42,34],![56,40,34,42],![24,26,50,58],![42,40,50,58],![24,40,58,50],![24,18,58,50],![42,40,26,18],![56,40,26,18]]
def slotCodes : Fin 24 → Fin 4 → Fin 4 := ![![0,1,2,3],![0,1,3,2],![0,2,1,3],![0,2,3,1],![0,3,1,2],![0,3,2,1],![1,0,2,3],![1,0,3,2],![1,2,0,3],![1,2,3,0],![1,3,0,2],![1,3,2,0],![2,0,1,3],![2,0,3,1],![2,1,0,3],![2,1,3,0],![2,3,0,1],![2,3,1,0],![3,0,1,2],![3,0,2,1],![3,1,0,2],![3,1,2,0],![3,2,0,1],![3,2,1,0]]

def representativeIndex (w : ℕ) : Fin 59 := ⟨((w-1)/576)%59, Nat.mod_lt _ (by decide)⟩
def symmetryIndex (w : ℕ) : Fin 12 := ⟨((w-1)/48)%12, Nat.mod_lt _ (by decide)⟩
def swapFlag (w : ℕ) : Bool := decide (((w-1)/24)%2=1)
def permutationIndex (w : ℕ) : Fin 24 := ⟨(w-1)%24, Nat.mod_lt _ (by decide)⟩
def frameBit (code : ℕ) (t i : Fin 4) : Bool := code.testBit (i.val+4*t.val)

def PairCheck (code partner : ℕ) : Prop := ∀ i j : Fin 4,
  dot4 (fun t => frameBit code t i) (fun t => frameBit partner t j)=
    (sliceRows i).testBit j.val

def NormalizationCheck (code partner w : ℕ) : Prop := ∀ t : Fin 4, ∀ k : Fin 8,
  dot4 (fun i => (stabilizerRows (symmetryIndex w) k).testBit (zPositions i))
    (fun i => frameBit (if swapFlag w then partner else code)
      (slotCodes (permutationIndex w) t) i)=
      (representativeFirst (representativeIndex w) t).testBit k.val ∧
  dot4 (fun i => (stabilizerRows (symmetryIndex w) k).testBit (zPositions i))
    (fun i => frameBit (if swapFlag w then code else partner)
      (slotCodes (permutationIndex w) t) i)=
      (representativeThird (representativeIndex w) t).testBit k.val

def WitnessCheck (code kernel partner w : ℕ) : Prop :=
  if kernel=0 then
    0<w ∧ w≤33984 ∧ partner<65536 ∧ PairCheck code partner ∧ NormalizationCheck code partner w
  else
    0<kernel ∧ kernel<16 ∧ ∀ i : Fin 4,
      dot4 (fun t => frameBit code t i) (fun t => kernel.testBit t.val)=false

instance (code kernel partner w : ℕ) : Decidable (WitnessCheck code kernel partner w) := by
  unfold WitnessCheck PairCheck NormalizationCheck
  infer_instance

theorem literal_boolean_tables_bounded :
    (∀ s : Fin 12, ∀ k : Fin 8, stabilizerRows s k<256) ∧
    (∀ r : Fin 59, ∀ t : Fin 4,
      representativeFirst r t<256 ∧ representativeThird r t<256) := by
  decide +kernel

end Sl3Rank.BooleanFrameControls
#print axioms Sl3Rank.BooleanFrameControls.literal_boolean_tables_bounded
