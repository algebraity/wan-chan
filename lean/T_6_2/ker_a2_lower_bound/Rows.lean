import T_6_2.ker_a2_lower_bound.Transport

open scoped BigOperators
namespace TanukiT62.Transport48
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

structure Row where
  first : PackedMatrix
  second : PackedMatrix
  output : PackedMatrix
  parentIndex : Nat
  targetIndex : Nat
  extra : Nat
  parentBasis : List Nat
  targetBasis : List Nat

def rows : Fin 48 → Row := ![
  ⟨![1,2,4,8,16,32],![1,2,4,8,16,32],![1,2,4,8,16,32],69,53,32,[1,2,8,32],[1,2,8]⟩,
  ⟨![33,2,4,8,16,32],![1,2,4,8,16,32],![33,2,4,8,16,32],69,53,33,[1,2,8,32],[1,2,8]⟩,
  ⟨![1,34,4,8,16,32],![1,34,4,8,16,32],![1,34,4,8,16,32],69,53,34,[1,2,8,32],[1,2,8]⟩,
  ⟨![33,34,4,8,16,32],![1,34,4,8,16,32],![33,34,4,8,16,32],69,53,35,[1,2,8,32],[1,2,8]⟩,
  ⟨![1,42,4,40,16,32],![1,42,4,40,16,32],![1,10,4,40,16,32],69,53,40,[1,2,8,32],[1,2,8]⟩,
  ⟨![33,42,4,40,16,32],![1,42,4,40,16,32],![33,10,4,40,16,32],69,53,41,[1,2,8,32],[1,2,8]⟩,
  ⟨![11,34,28,40,48,32],![1,14,20,24,16,32],![11,34,28,40,48,32],69,53,42,[1,2,8,32],[1,2,8]⟩,
  ⟨![43,34,28,40,48,32],![1,14,20,24,16,32],![43,34,28,40,48,32],69,53,43,[1,2,8,32],[1,2,8]⟩,
  ⟨![1,2,4,8,16,32],![1,2,4,8,16,32],![1,2,4,8,16,32],70,54,32,[1,2,24,32],[1,2,24]⟩,
  ⟨![33,2,4,8,16,32],![1,2,4,8,16,32],![33,2,4,8,16,32],70,54,33,[1,2,24,32],[1,2,24]⟩,
  ⟨![25,34,36,8,16,32],![1,18,4,8,16,32],![25,34,36,8,16,32],70,54,34,[1,2,24,32],[1,2,24]⟩,
  ⟨![57,34,36,8,16,32],![1,18,4,8,16,32],![57,34,36,8,16,32],70,54,35,[1,2,24,32],[1,2,24]⟩,
  ⟨![3,58,60,8,48,32],![1,22,20,56,16,32],![27,26,28,8,48,32],70,54,40,[1,2,24,32],[1,2,24]⟩,
  ⟨![35,58,60,8,48,32],![1,22,20,56,16,32],![59,26,28,8,48,32],70,54,41,[1,2,24,32],[1,2,24]⟩,
  ⟨![57,26,36,40,16,32],![1,42,4,40,16,32],![25,58,36,40,16,32],70,54,42,[1,2,24,32],[1,2,24]⟩,
  ⟨![25,26,36,40,16,32],![1,42,4,40,16,32],![57,58,36,40,16,32],70,54,43,[1,2,24,32],[1,2,24]⟩,
  ⟨![1,2,4,8,16,32],![1,2,4,8,16,32],![1,2,4,8,16,32],71,53,16,[1,2,8,16],[1,2,8]⟩,
  ⟨![17,2,4,8,16,32],![1,34,4,8,16,32],![17,2,4,8,16,32],71,53,17,[1,2,8,16],[1,2,8]⟩,
  ⟨![9,18,36,8,16,32],![1,2,4,8,16,32],![9,18,36,8,16,32],71,53,18,[1,2,8,16],[1,2,8]⟩,
  ⟨![25,18,36,8,16,32],![1,34,4,8,16,32],![25,18,36,8,16,32],71,53,19,[1,2,8,16],[1,2,8]⟩,
  ⟨![1,2,4,8,16,32],![1,2,4,8,16,32],![1,2,4,8,16,32],71,54,24,[1,2,8,16],[1,2,24]⟩,
  ⟨![9,2,36,8,16,32],![1,18,4,8,16,32],![9,2,36,8,16,32],71,54,25,[1,2,8,16],[1,2,24]⟩,
  ⟨![1,18,4,8,16,32],![1,18,4,8,16,32],![1,18,4,8,16,32],71,54,26,[1,2,8,16],[1,2,24]⟩,
  ⟨![9,18,36,8,16,32],![1,2,4,8,16,32],![9,18,36,8,16,32],71,54,27,[1,2,8,16],[1,2,24]⟩,
  ⟨![33,2,4,8,16,32],![1,2,4,8,16,32],![33,2,4,8,16,32],79,69,16,[1,2,8,16,32],[1,2,8,32]⟩,
  ⟨![49,34,4,8,16,32],![1,2,4,8,16,32],![49,34,4,8,16,32],79,69,17,[1,2,8,16,32],[1,2,8,32]⟩,
  ⟨![41,18,36,8,16,32],![1,2,4,8,16,32],![41,18,36,8,16,32],79,69,18,[1,2,8,16,32],[1,2,8,32]⟩,
  ⟨![57,50,36,8,16,32],![1,2,4,8,16,32],![57,50,36,8,16,32],79,69,19,[1,2,8,16,32],[1,2,8,32]⟩,
  ⟨![33,2,4,8,16,32],![1,2,4,8,16,32],![33,2,4,8,16,32],79,70,24,[1,2,8,16,32],[1,2,24,32]⟩,
  ⟨![49,34,4,8,16,32],![1,2,4,8,16,32],![49,34,4,8,16,32],79,70,25,[1,2,8,16,32],[1,2,24,32]⟩,
  ⟨![57,50,36,8,16,32],![1,2,4,8,16,32],![57,50,36,8,16,32],79,70,26,[1,2,8,16,32],[1,2,24,32]⟩,
  ⟨![41,18,36,8,16,32],![1,2,4,8,16,32],![41,18,36,8,16,32],79,70,27,[1,2,8,16,32],[1,2,24,32]⟩,
  ⟨![9,18,36,8,16,32],![1,2,4,8,16,32],![9,18,36,8,16,32],79,71,32,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![41,18,36,8,16,32],![1,2,4,8,16,32],![41,18,36,8,16,32],79,71,33,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![25,50,36,8,16,32],![1,2,4,8,16,32],![25,50,36,8,16,32],79,71,34,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![57,50,36,8,16,32],![1,2,4,8,16,32],![57,50,36,8,16,32],79,71,35,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![41,58,36,40,16,32],![1,42,4,40,16,32],![9,26,36,40,16,32],79,71,40,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![9,58,36,40,16,32],![1,42,4,40,16,32],![41,26,36,40,16,32],79,71,41,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![57,26,36,40,16,32],![1,42,4,40,16,32],![25,58,36,40,16,32],79,71,42,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![25,26,36,40,16,32],![1,42,4,40,16,32],![57,58,36,40,16,32],79,71,43,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![11,10,28,8,48,32],![1,22,20,56,16,32],![3,10,60,8,48,32],79,71,48,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![35,58,60,8,48,32],![1,22,20,56,16,32],![59,26,28,8,48,32],79,71,49,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![27,42,28,8,48,32],![1,22,20,56,16,32],![19,42,60,8,48,32],79,71,50,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![51,26,60,8,48,32],![1,22,20,56,16,32],![43,58,28,8,48,32],79,71,51,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![51,50,60,40,48,32],![1,14,20,24,16,32],![3,18,60,40,48,32],79,71,56,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![59,2,28,40,48,32],![1,14,20,24,16,32],![59,2,28,40,48,32],79,71,57,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![35,18,60,40,48,32],![1,14,20,24,16,32],![19,50,60,40,48,32],79,71,58,[1,2,8,16,32],[1,2,8,16]⟩,
  ⟨![43,34,28,40,48,32],![1,14,20,24,16,32],![43,34,28,40,48,32],79,71,59,[1,2,8,16,32],[1,2,8,16]⟩
  ]

def natMask (m : Nat) : Vec := fun i => (bitNat m i.val : F2)

def packedApply (p : PackedMatrix) (a : Nat) : Nat :=
  (List.ofFn (fun i : Fin 6 => if a.testBit i.val then p i else 0)).foldl Nat.xor 0

def dotNat (m a : Nat) : Nat := (∑ i : Fin 6, bitNat m i.val * bitNat a i.val) % 2

def activeOn (m : Nat) (b : List Nat) : Bool := b.any (fun a => dotNat m a != 0)

def imageBasis (d : Row) : List Nat := d.targetBasis.map (packedApply d.first)

def rowParity (d : Row) : Prop := ∀ i j k : Fin 6,
  coefficientNat d.first d.second d.output i j k % 2 = tensorNat i j k

def rowImages (d : Row) : Prop := d.targetBasis.all (fun a =>
  decide ((unpack d.first).mulVec (natMask a) = natMask (packedApply d.first a))) = true

def rowSupport (d : Row) : Prop := ∀ m : Fin 64,
  activeOn m.val (imageBasis d) = true → activeOn m.val d.parentBasis = true

def rowVanish (d : Row) : Prop := activeOn d.extra (imageBasis d) = false

def rowValid (d : Row) : Prop := rowParity d ∧ rowImages d ∧ rowSupport d ∧ rowVanish d

theorem row_checked_00 : rowValid (rows 0) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_01 : rowValid (rows 1) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_02 : rowValid (rows 2) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_03 : rowValid (rows 3) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_04 : rowValid (rows 4) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_05 : rowValid (rows 5) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_06 : rowValid (rows 6) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_07 : rowValid (rows 7) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_08 : rowValid (rows 8) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_09 : rowValid (rows 9) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_10 : rowValid (rows 10) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_11 : rowValid (rows 11) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_12 : rowValid (rows 12) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_13 : rowValid (rows 13) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_14 : rowValid (rows 14) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_15 : rowValid (rows 15) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_16 : rowValid (rows 16) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_17 : rowValid (rows 17) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_18 : rowValid (rows 18) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_19 : rowValid (rows 19) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_20 : rowValid (rows 20) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_21 : rowValid (rows 21) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_22 : rowValid (rows 22) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_23 : rowValid (rows 23) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_24 : rowValid (rows 24) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_25 : rowValid (rows 25) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_26 : rowValid (rows 26) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_27 : rowValid (rows 27) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_28 : rowValid (rows 28) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_29 : rowValid (rows 29) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_30 : rowValid (rows 30) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_31 : rowValid (rows 31) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_32 : rowValid (rows 32) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_33 : rowValid (rows 33) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_34 : rowValid (rows 34) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_35 : rowValid (rows 35) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_36 : rowValid (rows 36) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_37 : rowValid (rows 37) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_38 : rowValid (rows 38) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_39 : rowValid (rows 39) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_40 : rowValid (rows 40) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_41 : rowValid (rows 41) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_42 : rowValid (rows 42) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_43 : rowValid (rows 43) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_44 : rowValid (rows 44) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_45 : rowValid (rows 45) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_46 : rowValid (rows 46) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel
theorem row_checked_47 : rowValid (rows 47) := by
  unfold rowValid rowParity rowImages rowSupport rowVanish
  decide +kernel

theorem rows_checked (c : Fin 48) : rowValid (rows c) := by
  fin_cases c
  · exact row_checked_00
  · exact row_checked_01
  · exact row_checked_02
  · exact row_checked_03
  · exact row_checked_04
  · exact row_checked_05
  · exact row_checked_06
  · exact row_checked_07
  · exact row_checked_08
  · exact row_checked_09
  · exact row_checked_10
  · exact row_checked_11
  · exact row_checked_12
  · exact row_checked_13
  · exact row_checked_14
  · exact row_checked_15
  · exact row_checked_16
  · exact row_checked_17
  · exact row_checked_18
  · exact row_checked_19
  · exact row_checked_20
  · exact row_checked_21
  · exact row_checked_22
  · exact row_checked_23
  · exact row_checked_24
  · exact row_checked_25
  · exact row_checked_26
  · exact row_checked_27
  · exact row_checked_28
  · exact row_checked_29
  · exact row_checked_30
  · exact row_checked_31
  · exact row_checked_32
  · exact row_checked_33
  · exact row_checked_34
  · exact row_checked_35
  · exact row_checked_36
  · exact row_checked_37
  · exact row_checked_38
  · exact row_checked_39
  · exact row_checked_40
  · exact row_checked_41
  · exact row_checked_42
  · exact row_checked_43
  · exact row_checked_44
  · exact row_checked_45
  · exact row_checked_46
  · exact row_checked_47

theorem rows_tensor_identity (c : Fin 48) : ∀ i j k : Fin 6,
    (∑ a : Fin 6, ∑ b : Fin 6, ∑ o : Fin 6,
      unpack (rows c).first a i * unpack (rows c).second b j *
        unpack (rows c).output k o * tensor a b o) = tensor i j k :=
  parity_coefficient_identity _ _ _ (rows_checked c).1

def parentIndices : Fin 4 → Nat := ![69,70,71,79]
def distinguishedBit : Fin 4 → Nat := ![5,5,4,4]

def highActive (p : Fin 4) (m : Fin 64) : Bool :=
  if p.val = 3 then m.val.testBit 4 || m.val.testBit 5
  else m.val.testBit (distinguishedBit p)

theorem selected_row_cover : ∀ p : Fin 4, ∀ m : Fin 64,
    highActive p m = true → ∃ c : Fin 48,
      (rows c).parentIndex = parentIndices p ∧ activeOn m.val (imageBasis (rows c)) = false := by
  intro p
  fin_cases p <;> decide +kernel

#print axioms rows_checked
#print axioms rows_tensor_identity
#print axioms selected_row_cover


theorem natMask_eq_mask (m : Fin 64) : natMask m.val = UnitFirstForm.mask m := by
  ext i
  simp [natMask, bitNat, UnitFirstForm.mask]

theorem dotNat_cast (m a : Nat) :
    (dotNat m a : F2) = linearEval (natMask m) (natMask a) := by
  unfold dotNat
  rw [ZMod.natCast_mod]
  simp [linearEval, natMask, Nat.cast_sum, Nat.cast_mul]

theorem small_cast_nonzero (n : Nat) (hn : n < 2) : (n : F2) ≠ 0 ↔ n ≠ 0 := by
  have hc : n = 0 ∨ n = 1 := by omega
  rcases hc with rfl | rfl <;> norm_num

theorem dotNat_nonzero (m a : Nat) :
    dotNat m a ≠ 0 ↔ linearEval (natMask m) (natMask a) ≠ 0 := by
  rw [← dotNat_cast]
  exact (small_cast_nonzero _ (Nat.mod_lt _ (by decide))).symm

theorem activeOn_iff (m : Nat) (b : List Nat) :
    activeOn m b = true ↔ ∃ a ∈ b, linearEval (natMask m) (natMask a) ≠ 0 := by
  simp [activeOn, List.any_eq_true, dotNat_nonzero]

theorem rowImages_spec (c : Fin 48) (a : Nat) (ha : a ∈ (rows c).targetBasis) :
    (unpack (rows c).first).mulVec (natMask a) =
      natMask (packedApply (rows c).first a) := by
  have hh := (List.all_eq_true.mp (rows_checked c).2.1) a ha
  simpa [rowImages] using hh

theorem field_support (c : Fin 48) (u : Vec)
    (ha : ∃ a ∈ (rows c).targetBasis,
      linearEval u ((unpack (rows c).first).mulVec (natMask a)) ≠ 0) :
    ∃ a ∈ (rows c).parentBasis, linearEval u (natMask a) ≠ 0 := by
  obtain ⟨m,hm⟩ := UnitFirstForm.masks_surjective u
  have hmn : natMask m.val = u := (natMask_eq_mask m).trans hm
  rcases ha with ⟨a,ha,hua⟩
  have hi : activeOn m.val (imageBasis (rows c)) = true := by
    apply (activeOn_iff _ _).mpr
    refine ⟨packedApply (rows c).first a, List.mem_map.mpr ⟨a,ha,rfl⟩,?_⟩
    rw [hmn, ← rowImages_spec c a ha]
    exact hua
  have hp := (rows_checked c).2.2.1 m hi
  rw [activeOn_iff, hmn] at hp
  exact hp

theorem field_selected_cover (p : Fin 4) (m : Fin 64) (hm : highActive p m = true) :
    ∃ c : Fin 48, (rows c).parentIndex = parentIndices p ∧
      ∀ a ∈ (rows c).targetBasis,
        linearEval (UnitFirstForm.mask m)
          ((unpack (rows c).first).mulVec (natMask a)) = 0 := by
  obtain ⟨c,hp,hv⟩ := selected_row_cover p m hm
  refine ⟨c,hp,?_⟩
  intro a ha
  by_contra hn
  have hi : activeOn m.val (imageBasis (rows c)) = true := by
    apply (activeOn_iff _ _).mpr
    refine ⟨packedApply (rows c).first a,List.mem_map.mpr ⟨a,ha,rfl⟩,?_⟩
    rw [natMask_eq_mask, ← rowImages_spec c a ha]
    exact hn
  rw [hv] at hi
  cases hi

theorem transpose_eval (D : Matrix (Fin 6) (Fin 6) F2) (u a : Vec) :
    linearEval (D.transpose.mulVec u) a = linearEval u (D.mulVec a) := by
  unfold linearEval
  change (∑ i : Fin 6, (∑ p : Fin 6, D p i * u p) * a i) =
    ∑ p : Fin 6, u p * (∑ i : Fin 6, D p i * a i)
  simp_rw [Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  apply Finset.sum_congr rfl
  intro i _
  ac_rfl

#print axioms transpose_eval
#print axioms dotNat_cast
#print axioms field_support
#print axioms field_selected_cover
end
end TanukiT62.Transport48
