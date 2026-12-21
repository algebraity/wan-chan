import sl3_F_2.flag_minimal_live13_middle_ten18.Frame
import sl3_F_2.centralizer_tight_clusters18.Kernel

namespace Sl3Rank.Sl3.FlagTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

structure Geom where
  x : ℕ
  y : ℕ
  z : ℕ
  rows : Fin 4 → ℕ

def Geom.R (p : Geom) : Matrix (Fin 4) (Fin 8) F2 := ofRows 8 p.rows

def Geom.good (p : Geom) : Prop :=
  p.x∈flagsL ∧ p.y<256 ∧ p.z<256 ∧ p.z=p.x ^^^ p.y ∧
  rankRows 8 (List.ofFn (contrRows p.y))=6 ∧ rankRows 8 (List.ofFn (contrRows p.z))=6 ∧
  kernel8 p.x p.y=true ∧ kernel8 p.x p.z=true ∧
  kernel8 p.y p.x=true ∧ kernel8 p.z p.x=true ∧
  (∀ i,kernel8 p.x (p.rows i)=true) ∧ rankRows 8 (List.ofFn p.rows)=4

instance (p : Geom) : Decidable p.good := by unfold Geom.good;infer_instance

def Geom.ready (p : Geom) : Bool := decide p.good

theorem Geom.good_of_ready (p : Geom) (hp : p.ready=true) : p.good := of_decide_eq_true hp

theorem Geom.R_rank (p : Geom) (hp : p.good) : p.R.rank=4 := by
  rw [Geom.R,rank_ofRows]
  exact hp.2.2.2.2.2.2.2.2.2.2.2

theorem Geom.rows_mem (p : Geom) (hp : p.good) (i : Fin 4) : p.R i∈radical tau (vec 8 p.x) :=
  kernel8_sound p.x (p.rows i) (hp.2.2.2.2.2.2.2.2.2.2.1 i)

theorem Geom.y_rank (p : Geom) (hp : p.good) : (tau.contract1 (vec 8 p.y)).rank=6 := by
  rw [rank_contract1_vec]
  exact hp.2.2.2.2.1

theorem Geom.z_rank (p : Geom) (hp : p.good) : (tau.contract1 (vec 8 p.z)).rank=6 := by
  rw [rank_contract1_vec]
  exact hp.2.2.2.2.2.1

theorem Geom.y_mem (p : Geom) (hp : p.good) : vec 8 p.y∈radical tau (vec 8 p.x) :=
  kernel8_sound p.x p.y hp.2.2.2.2.2.2.1

theorem Geom.z_mem (p : Geom) (hp : p.good) : vec 8 p.z∈radical tau (vec 8 p.x) :=
  kernel8_sound p.x p.z hp.2.2.2.2.2.2.2.1

theorem Geom.x_mem_y (p : Geom) (hp : p.good) : vec 8 p.x∈radical tau (vec 8 p.y) :=
  kernel8_sound p.y p.x hp.2.2.2.2.2.2.2.2.1

theorem Geom.x_mem_z (p : Geom) (hp : p.good) : vec 8 p.x∈radical tau (vec 8 p.z) :=
  kernel8_sound p.z p.x hp.2.2.2.2.2.2.2.2.2.1

theorem Geom.add_eq (p : Geom) (hp : p.good) : vec 8 p.x+vec 8 p.y=vec 8 p.z := by
  rw [hp.2.2.2.1,vec_xor]

def geometries : List Geom := [
  ⟨1,34,35,![1, 2, 32, 64]⟩,
  ⟨2,9,11,![1, 2, 8, 192]⟩,
  ⟨3,169,170,![1, 2, 72, 168]⟩,
  ⟨4,24,28,![4, 8, 16, 64]⟩,
  ⟨8,6,14,![2, 4, 8, 128]⟩,
  ⟨10,71,77,![2, 8, 69, 129]⟩,
  ⟨12,214,218,![4, 8, 66, 144]⟩,
  ⟨16,36,52,![4, 16, 32, 192]⟩,
  ⟨20,172,184,![4, 16, 96, 168]⟩,
  ⟨32,17,49,![1, 16, 32, 128]⟩,
  ⟨33,211,242,![1, 32, 80, 130]⟩,
  ⟨48,85,101,![16, 32, 69, 132]⟩,
  ⟨69,58,127,![5, 10, 48, 64]⟩,
  ⟨79,182,249,![7, 10, 66, 177]⟩,
  ⟨117,155,238,![21, 37, 69, 142]⟩,
  ⟨168,23,191,![3, 20, 40, 128]⟩,
  ⟨171,118,221,![3, 41, 92, 129]⟩,
  ⟨188,91,231,![20, 44, 79, 132]⟩,
  ⟨210,45,255,![12, 18, 33, 192]⟩,
  ⟨222,121,167,![12, 22, 99, 167]⟩,
  ⟨243,110,157,![19, 33, 79, 142]⟩
 ]

theorem geometries_ready : geometries.all Geom.ready=true := by decide +kernel

theorem geometries_keys : geometries.map Geom.x=flagsL := by decide +kernel

theorem geometries_cover (x : ℕ) (hx : x∈flagsL) : ∃ p∈geometries,p.x=x := by
  rw [← geometries_keys] at hx
  exact List.mem_map.1 hx

end Sl3Rank.Sl3.FlagTen
#print axioms Sl3Rank.Sl3.FlagTen.geometries_ready
