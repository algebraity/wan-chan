import sl3_F_2.flag_near5_double_ten_residual18.Canonical

namespace Sl3Rank.Sl3.FlagDoubleTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 30000000
set_option maxRecDepth 100000

structure PairRec where
  x : ℕ
  y : ℕ
  autIndex : ℕ
deriving DecidableEq

def PairRec.imgs (p : PairRec) : List ℕ := PC.autImgs.getD p.autIndex []
def PairRec.good (p : PairRec) : Prop := p.autIndex<PC.autImgs.length ∧
  vec 8 1 ᵥ* autMat p.imgs=vec 8 p.x ∧ vec 8 2 ᵥ* autMat p.imgs=vec 8 p.y
instance (p : PairRec) : Decidable p.good := by unfold PairRec.good;infer_instance

def pairs : List PairRec := [
 ⟨1,2,0⟩,
 ⟨1,3,4⟩,
 ⟨1,32,8⟩,
 ⟨1,33,12⟩,
 ⟨2,1,16⟩,
 ⟨2,3,20⟩,
 ⟨2,8,24⟩,
 ⟨2,10,28⟩,
 ⟨3,1,32⟩,
 ⟨3,2,36⟩,
 ⟨3,168,40⟩,
 ⟨3,171,44⟩,
 ⟨4,8,48⟩,
 ⟨4,12,52⟩,
 ⟨4,16,56⟩,
 ⟨4,20,60⟩,
 ⟨8,2,64⟩,
 ⟨8,4,68⟩,
 ⟨8,10,72⟩,
 ⟨8,12,76⟩,
 ⟨10,2,80⟩,
 ⟨10,8,84⟩,
 ⟨10,69,88⟩,
 ⟨10,79,92⟩,
 ⟨12,4,96⟩,
 ⟨12,8,100⟩,
 ⟨12,210,104⟩,
 ⟨12,222,108⟩,
 ⟨16,4,112⟩,
 ⟨16,20,116⟩,
 ⟨16,32,120⟩,
 ⟨16,48,124⟩,
 ⟨20,4,128⟩,
 ⟨20,16,132⟩,
 ⟨20,168,136⟩,
 ⟨20,188,140⟩,
 ⟨32,1,144⟩,
 ⟨32,16,148⟩,
 ⟨32,33,152⟩,
 ⟨32,48,156⟩,
 ⟨33,1,160⟩,
 ⟨33,32,164⟩,
 ⟨33,210,168⟩,
 ⟨33,243,172⟩,
 ⟨48,16,176⟩,
 ⟨48,32,180⟩,
 ⟨48,69,184⟩,
 ⟨48,117,188⟩,
 ⟨69,10,192⟩,
 ⟨69,48,196⟩,
 ⟨69,79,200⟩,
 ⟨69,117,204⟩,
 ⟨79,10,208⟩,
 ⟨79,69,212⟩,
 ⟨79,188,216⟩,
 ⟨79,243,220⟩,
 ⟨117,48,224⟩,
 ⟨117,69,228⟩,
 ⟨117,171,232⟩,
 ⟨117,222,236⟩,
 ⟨168,3,240⟩,
 ⟨168,20,244⟩,
 ⟨168,171,248⟩,
 ⟨168,188,252⟩,
 ⟨171,3,256⟩,
 ⟨171,117,260⟩,
 ⟨171,168,264⟩,
 ⟨171,222,268⟩,
 ⟨188,20,272⟩,
 ⟨188,79,276⟩,
 ⟨188,168,280⟩,
 ⟨188,243,284⟩,
 ⟨210,12,288⟩,
 ⟨210,33,292⟩,
 ⟨210,222,296⟩,
 ⟨210,243,300⟩,
 ⟨222,12,304⟩,
 ⟨222,117,308⟩,
 ⟨222,171,312⟩,
 ⟨222,210,316⟩,
 ⟨243,33,320⟩,
 ⟨243,79,324⟩,
 ⟨243,188,328⟩,
 ⟨243,210,332⟩
]

theorem pairs_ready : pairs.all (fun p => decide p.good)=true := by decide +kernel

theorem pairs_cover_checked : ∀ x∈flagsL,∀ y∈flagsL,x≠y →
    tau.contract1 (vec 8 x)*ᵥ vec 8 y=0 →
    ∃ p∈pairs,p.x=x ∧ p.y=y := by decide +kernel

theorem PairRec.facts (p : PairRec) (hp : p∈pairs) : p.good :=
  of_decide_eq_true (List.all_eq_true.1 pairs_ready p hp)

theorem PairRec.imgs_mem (p : PairRec) (hp : p∈pairs) : p.imgs∈PC.autImgs := by
  have h := (p.facts hp).1
  unfold PairRec.imgs
  rw [List.getD_eq_getElem?_getD,List.getElem?_eq_getElem h,Option.getD_some]
  exact List.getElem_mem h

end Sl3Rank.Sl3.FlagDoubleTen
#print axioms Sl3Rank.Sl3.FlagDoubleTen.pairs_cover_checked
