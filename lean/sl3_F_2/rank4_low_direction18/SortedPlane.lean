import sl3_F_2.rank4_low_direction18.Floors

namespace Sl3Rank.Sl3.Rank4LowDirection
open Bits
set_option maxHeartbeats 100000000
set_option maxRecDepth 1000000

def sortedPlane (x y : ℕ) : ℕ × ℕ × ℕ :=
  let z := x ^^^ y
  (min x (min y z),max (min x y) (min (max x y) z),max x (max y z))

def sortedReady (x y : ℕ) : Bool :=
  let p := sortedPlane x y
  decide (0<p.1 ∧ p.1<p.2.1 ∧ p.2.1<p.2.2 ∧ p.2.2<256 ∧ p.1 ^^^ p.2.1=p.2.2 ∧
    p.1∈[x,y,x ^^^ y] ∧ p.2.1∈[x,y,x ^^^ y] ∧ p.2.2∈[x,y,x ^^^ y])

theorem sorted_facts (x y : ℕ) (hx : x<256) (hy : y<256) (hx0 : x≠0) (hy0 : y≠0) (hne : x≠y) :
    let p := sortedPlane x y
    0<p.1 ∧ p.1<p.2.1 ∧ p.2.1<p.2.2 ∧ p.2.2<256 ∧ p.1 ^^^ p.2.1=p.2.2 ∧
      p.1∈[x,y,x ^^^ y] ∧ p.2.1∈[x,y,x ^^^ y] ∧ p.2.2∈[x,y,x ^^^ y] := by
  let z := x ^^^ y
  have hz : z<256 := Nat.xor_lt_two_pow (n := 8) hx hy
  have hxxz : x ^^^ z=y := by simp [z,← Nat.xor_assoc,Nat.xor_self]
  have hyxz : y ^^^ z=x := by rw [Nat.xor_comm y z];simp [z,Nat.xor_assoc,Nat.xor_self]
  have hz0 : z≠0 := by
    intro he
    have hh := congrArg (fun t => x ^^^ t) he
    rw [hxxz,Nat.xor_zero] at hh
    exact hne hh.symm
  have hxz : x≠z := by
    intro he
    have hh := congrArg (fun t => x ^^^ t) he
    rw [Nat.xor_self,hxxz] at hh
    exact hy0 hh.symm
  have hyz : y≠z := by
    intro he
    have hh := congrArg (fun t => y ^^^ t) he
    rw [Nat.xor_self,hyxz] at hh
    exact hx0 hh.symm
  have hzxy : x ^^^ y=z := rfl
  clear_value z
  have hzxx : z ^^^ x=y := (Nat.xor_comm z x).trans hxxz
  have hzyy : z ^^^ y=x := (Nat.xor_comm z y).trans hyxz
  have hyxx : y ^^^ x=z := (Nat.xor_comm y x).trans hzxy
  dsimp only [sortedPlane]
  rw [hzxy]
  change 0<min x (min y z) ∧ min x (min y z)<max (min x y) (min (max x y) z) ∧
    max (min x y) (min (max x y) z)<max x (max y z) ∧ max x (max y z)<256 ∧
    min x (min y z) ^^^ max (min x y) (min (max x y) z)=max x (max y z) ∧
    min x (min y z)∈[x,y,z] ∧ max (min x y) (min (max x y) z)∈[x,y,z] ∧ max x (max y z)∈[x,y,z]
  by_cases hxy : x≤y <;> by_cases hyz' : y≤z <;> by_cases hxz' : x≤z
  all_goals try omega
  all_goals have hyx : y≤x ↔ ¬x≤y := by omega
  all_goals have hzy : z≤y ↔ ¬y≤z := by omega
  all_goals have hzx : z≤x ↔ ¬x≤z := by omega
  all_goals simp only [min_def,max_def,hxy,hyz',hxz',hyx,hzy,hzx,ite_true,ite_false,not_true_eq_false,not_false_eq_true]
  all_goals simp only [List.mem_cons,List.not_mem_nil,or_false,eq_self_iff_true,true_or,or_true]
  all_goals simp only [hxxz,hyxz,hzxx,hzyy,hyxx,hzxy]
  all_goals clear hxxz hyxz hzxy hzxx hzyy hyxx
  all_goals simp only [and_true]
  all_goals repeat' apply And.intro
  all_goals omega

end Sl3Rank.Sl3.Rank4LowDirection
#print axioms Sl3Rank.Sl3.Rank4LowDirection.sorted_facts
