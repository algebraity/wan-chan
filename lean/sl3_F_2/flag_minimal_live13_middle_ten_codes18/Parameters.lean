import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Histogram

namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

abbrev Quad := ℕ × ℕ × ℕ × ℕ

def evenCounts : List Quad := [(3,0,0,0),(2,1,0,0),(2,0,1,0),(2,0,0,1),(1,2,0,0),(1,1,1,0),(1,1,0,1),(1,0,2,0),(1,0,1,1),(1,0,0,2),(0,3,0,0),(0,2,1,0),(0,2,0,1),(0,1,2,0),(0,1,1,1),(0,1,0,2),(0,0,3,0),(0,0,2,1),(0,0,1,2),(0,0,0,3)]
def totalPatterns : List Quad := [(2,2,3,3),(2,3,2,3),(3,2,3,2),(3,3,2,2)]

theorem evenCounts_complete (a b c d : ℕ) (h : a+b+c+d=3) : (a,b,c,d)∈evenCounts := by
  have check : ∀ a b c d : Fin 4,a.val+b.val+c.val+d.val=3 → (a.val,b.val,c.val,d.val)∈evenCounts := by
    decide +kernel
  exact check ⟨a,by omega⟩ ⟨b,by omega⟩ ⟨c,by omega⟩ ⟨d,by omega⟩ h

structure Parameters where
  totals : Quad
  split : Quad
  even : Quad
deriving DecidableEq

def parameters : List Parameters := totalPatterns.flatMap fun t =>
  (List.range (t.1+1)).flatMap fun a =>
  (List.range (t.2.1+1)).flatMap fun b =>
  (List.range (t.2.2.1+1)).flatMap fun c =>
  (List.range (t.2.2.2+1)).flatMap fun d =>
  evenCounts.map fun e => ⟨t,(a,b,c,d),e⟩

def makeCount (p : Parameters) : Fin 16 → ℕ :=
  ![0,p.split.1,p.even.1,p.split.2.1,p.even.2.1,p.split.2.2.1,0,
    p.totals.1-p.split.1,0,p.split.2.2.2,p.even.2.2.1,
    p.totals.2.2.1-p.split.2.2.1,p.even.2.2.2,
    p.totals.2.1-p.split.2.1,0,p.totals.2.2.2-p.split.2.2.2]

theorem parameters_length : parameters.length=11520 := by
  norm_num [parameters,totalPatterns,evenCounts,List.length_flatMap]

/-- Exhaustive first-code normalization from natural multiplicities. The
11520-source cover is derived algebraically, rather than assumed as a list. -/
theorem parameters_complete (c : Fin 16 → ℕ) (hz : c 0=0) (ht : ∑ q,c q=13)
    (h1 : incidence c 1=10) (h6 : incidence c 6=8) (h7 : incidence c 7=8)
    (hcap1 : c 1+c 7≤3) (hcap2 : c 3+c 13≤3)
    (hcap3 : c 5+c 11≤3) (hcap4 : c 9+c 15≤3) :
    ∃ p∈parameters,makeCount p=c := by
  have he := even_columns c hz ht h1 h6 h7
  have ho := odd_pair_patterns c hz ht h1 h6 h7 hcap1 hcap2 hcap3 hcap4
  let t : Quad := (c 1+c 7,c 3+c 13,c 5+c 11,c 9+c 15)
  let e : Quad := (c 2,c 4,c 10,c 12)
  let p : Parameters := ⟨t,(c 1,c 3,c 5,c 9),e⟩
  have htm : t∈totalPatterns := by
    dsimp only [t]
    simp only [totalPatterns,List.mem_cons,List.not_mem_nil,or_false,Prod.mk.injEq]
    omega
  have hem : e∈evenCounts := evenCounts_complete _ _ _ _ he.2.2.2.1
  refine ⟨p,?_,?_⟩
  · unfold parameters
    refine List.mem_flatMap.2 ⟨t,htm,?_⟩
    refine List.mem_flatMap.2 ⟨c 1,List.mem_range.2 (by dsimp [t];omega),?_⟩
    refine List.mem_flatMap.2 ⟨c 3,List.mem_range.2 (by dsimp [t];omega),?_⟩
    refine List.mem_flatMap.2 ⟨c 5,List.mem_range.2 (by dsimp [t];omega),?_⟩
    refine List.mem_flatMap.2 ⟨c 9,List.mem_range.2 (by dsimp [t];omega),?_⟩
    exact List.mem_map.2 ⟨e,hem,rfl⟩
  · funext q
    fin_cases q <;> simp [makeCount,p,t,e] <;> omega

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.parameters_complete
