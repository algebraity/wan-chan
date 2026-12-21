import Sl3RankComp.Bits
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Fin

namespace Sl3Rank.PackedPencilControls
open Sl3Rank.Bits
set_option maxRecDepth 100000
set_option maxHeartbeats 20000000

def frameProducts : Fin 59 → Fin 4 → ℕ := ![![4,128,256,8192],![6,128,256,8194],![4,160,256,8224],![6,160,256,8226],![4,128,768,8704],![6,128,768,8706],![4,160,768,8736],![6,160,768,8738],![5,160,257,8224],![7,160,257,8226],![7,128,771,8704],![5,128,771,8706],![7,160,771,8736],![5,160,771,8738],![6,144,272,8194],![6,176,272,8226],![6,176,816,8706],![6,144,816,8738],![7,176,273,8226],![5,176,819,8706],![5,144,819,8738],![6,2304,2176,8194],![4,2816,2720,8224],![6,2816,2720,8226],![6,2816,2176,8706],![4,2304,2720,8736],![6,2304,2720,8738],![14,2816,2730,8224],![12,2816,2730,8226],![14,2816,2184,8706],![14,2304,2730,8736],![12,2304,2730,8738],![15,2827,2720,8224],![13,2827,2720,8226],![13,2313,2720,8736],![15,2313,2720,8738],![5,2827,2730,8224],![7,2827,2730,8226],![5,257,40960,32896],![13,257,40960,32904],![13,2313,40960,34944],![5,2313,40960,34952],![7,2313,40970,34944],![15,2313,40970,34952],![5,2827,32896,43530],![15,272,45067,37008],![6,272,45067,37017],![4,2720,37008,48048],![15,2720,37008,48059],![13,2720,37017,48048],![14,273,45067,37008],![7,273,45067,37017],![14,2730,37008,48048],![1542,1904,53261,61695],![2827,2720,53456,61695],![1542,2720,61695,56797],![1542,1360,65295,56797],![2827,2730,28784,20565],![3598,2730,28784,21840]]
def targetSlices : Fin 3 → ℕ := ![576,4104,260]
def lowPencilCodes : Fin 39 → ℕ := ![1445,2645,6741,9637,10837,14933,17697,18973,23069,27165,31261,34213,35413,39509,43549,47645,51741,55837,59989,64085,68125,72221,76373,80413,83233,84509,103363,120227,128291,128451,140227,140323,156611,158771,164803,191539,193089,212019,232463]

def frameIndex (code : ℕ) : Fin 59 := ⟨(code/4096)%59, Nat.mod_lt _ (by decide)⟩
def evaluationWord (code : ℕ) (u : Fin 3) : ℕ :=
  (code / (![256,16,1] u))%16
def residualCode (code : ℕ) (u : Fin 3) : ℕ :=
  targetSlices u ^^^ xorSel (evaluationWord code u)
    (fun t=>frameProducts (frameIndex code) ⟨t%4,Nat.mod_lt _ (by decide)⟩) 4

def stackRow (code axis row : ℕ) : ℕ :=
  let n:=residualCode code ⟨(row/4)%3,Nat.mod_lt _ (by decide)⟩
  if axis=0 then (n >>> (4*(row%4)))%16
  else packBits 4 (fun i=>n.testBit (4*i+row%4))
def witnessAxis (tag : ℕ) : ℕ := tag/65536
def witnessRow (tag : ℕ) (i : Fin 4) : ℕ := (tag >>> (4*i.val))%16

def PencilControl (code tag : ℕ) : Prop :=
  if tag=0 then
    (∃ i : Fin 39, code=lowPencilCodes i) ∧
      rankRows 4 (List.ofFn (fun i : Fin 12=>stackRow code 0 i.val))=3 ∧
      rankRows 4 (List.ofFn (fun i : Fin 12=>stackRow code 1 i.val))=3
  else
    witnessAxis tag<2 ∧ (∀ i : Fin 4,witnessRow tag i<12) ∧
      rankRows 4 (List.ofFn (fun i : Fin 4=>stackRow code (witnessAxis tag) (witnessRow tag i)))=4

instance (code tag : ℕ) : Decidable (PencilControl code tag) := by
  unfold PencilControl
  infer_instance

theorem packed_pencil_literal_tables_bounded :
    (∀ f : Fin 59,∀ t : Fin 4,frameProducts f t<65536) ∧
    (∀ i : Fin 39,lowPencilCodes i<241664) := by
  decide +kernel

end Sl3Rank.PackedPencilControls
#print axioms Sl3Rank.PackedPencilControls.packed_pencil_literal_tables_bounded
