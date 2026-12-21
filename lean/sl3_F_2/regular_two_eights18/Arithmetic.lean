import sl3_F_2.plane65_capacity13_18.Main

namespace Sl3Rank.RegularTwoEights
set_option maxHeartbeats 1000000

/-- E/F joint zero-or-line multiplicities and the sixteen unrestricted O
color multiplicities. The color names are internal, not a tensor symmetry. -/
structure Counts where
  e00 : ℕ
  e01 : ℕ
  e10 : ℕ
  e11 : ℕ
  f00 : ℕ
  f01 : ℕ
  f10 : ℕ
  f11 : ℕ
  o00 : ℕ
  o01 : ℕ
  o02 : ℕ
  o03 : ℕ
  o10 : ℕ
  o11 : ℕ
  o12 : ℕ
  o13 : ℕ
  o20 : ℕ
  o21 : ℕ
  o22 : ℕ
  o23 : ℕ
  o30 : ℕ
  o31 : ℕ
  o32 : ℕ
  o33 : ℕ

def Counts.eTotal (n : Counts) := n.e00+n.e01+n.e10+n.e11
def Counts.fTotal (n : Counts) := n.f00+n.f01+n.f10+n.f11
def Counts.eB (n : Counts) := n.e10+n.e11
def Counts.fB (n : Counts) := n.f10+n.f11
def Counts.eC (n : Counts) := n.e01+n.e11
def Counts.fC (n : Counts) := n.f01+n.f11
def Counts.oB0 (n : Counts) := n.o00+n.o01+n.o02+n.o03
def Counts.oB1 (n : Counts) := n.o10+n.o11+n.o12+n.o13
def Counts.oB2 (n : Counts) := n.o20+n.o21+n.o22+n.o23
def Counts.oB3 (n : Counts) := n.o30+n.o31+n.o32+n.o33
def Counts.oC0 (n : Counts) := n.o00+n.o10+n.o20+n.o30
def Counts.oC1 (n : Counts) := n.o01+n.o11+n.o21+n.o31
def Counts.oC2 (n : Counts) := n.o02+n.o12+n.o22+n.o32
def Counts.oC3 (n : Counts) := n.o03+n.o13+n.o23+n.o33
def Counts.oTotal (n : Counts) := n.oB0+n.oB1+n.oB2+n.oB3
def Counts.liveB (n : Counts) := n.eB+n.fB+n.oB1+n.oB2+n.oB3
def Counts.liveC (n : Counts) := n.eC+n.fC+n.oC1+n.oC2+n.oC3
def Counts.bX (n : Counts) := n.eB+n.oB1+n.oB3
def Counts.bY (n : Counts) := n.fB+n.oB2+n.oB3
def Counts.bZ (n : Counts) := n.eB+n.fB+n.oB1+n.oB2
def Counts.cX (n : Counts) := n.eC+n.oC1+n.oC3
def Counts.cY (n : Counts) := n.fC+n.oC2+n.oC3
def Counts.cZ (n : Counts) := n.eC+n.fC+n.oC1+n.oC2

structure Conditions (n : Counts) : Prop where
  sizeE : n.eTotal=5
  sizeF : n.fTotal=5
  sizeO : n.oTotal=5
  evenE : n.e11%2=0
  evenF : n.f11%2=0
  liveB : 13≤n.liveB
  liveC : 13≤n.liveC
  floorBX : 8≤n.bX
  floorBY : 8≤n.bY
  floorBZ : 10≤n.bZ
  floorCX : 8≤n.cX
  floorCY : 8≤n.cY
  floorCZ : 10≤n.cZ
  lineBX : n.bX=8 → n.o12+n.o13+n.o32+n.o33=0
  lineBY : n.bY=8 → n.o21+n.o23+n.o31+n.o33=0
  lineCX : n.cX=8 → n.o21+n.o31+n.o23+n.o33=0
  lineCY : n.cY=8 → n.o12+n.o32+n.o13+n.o33=0

theorem Counts.weight_sumB (n : Counts) : n.bX+n.bY+n.bZ=2*n.liveB := by
  simp only [Counts.bX,Counts.bY,Counts.bZ,Counts.liveB]
  omega

theorem Counts.weight_sumC (n : Counts) : n.cX+n.cY+n.cZ=2*n.liveC := by
  simp only [Counts.cX,Counts.cY,Counts.cZ,Counts.liveC]
  omega

theorem Counts.col_total (n : Counts) : n.oTotal=n.oC0+n.oC1+n.oC2+n.oC3 := by
  simp only [Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3,
    Counts.oC0,Counts.oC1,Counts.oC2,Counts.oC3]
  omega

theorem block_upper_bounds (n : Counts) (h : Conditions n) :
    n.eB≤5 ∧ n.fB≤5 ∧ n.eC≤5 ∧ n.fC≤5 ∧
    n.oB1+n.oB2+n.oB3≤5 ∧ n.oC1+n.oC2+n.oC3≤5 := by
  have hE := h.sizeE
  have hF := h.sizeF
  have hO := h.sizeO
  have hc := n.col_total
  have he : n.eB≤5 ∧ n.eC≤5 := by
    simp only [Counts.eTotal] at hE
    simp only [Counts.eB,Counts.eC]
    omega
  have hf : n.fB≤5 ∧ n.fC≤5 := by
    simp only [Counts.fTotal] at hF
    simp only [Counts.fB,Counts.fC]
    omega
  have hoB : n.oB1+n.oB2+n.oB3≤5 := by
    change n.oB0+n.oB1+n.oB2+n.oB3=5 at hO
    omega
  have hoC : n.oC1+n.oC2+n.oC3≤5 := by omega
  exact ⟨he.1,hf.1,he.2,hf.2,hoB,hoC⟩

theorem opposite_live_fourteen (n : Counts) (h : Conditions n) :
    14≤n.liveB ∧ 14≤n.liveC := by
  obtain ⟨heB,hfB,heC,hfC,hoB,hoC⟩ := block_upper_bounds n h
  have hB13 : n.liveB≠13 := by
    intro h13
    have hs := n.weight_sumB
    have hBX := h.floorBX;have hBY := h.floorBY;have hBZ := h.floorBZ
    have hx : n.bX=8 := by omega
    have hy : n.bY=8 := by omega
    have hz : n.bZ=10 := by omega
    have hx0 := h.lineBX hx
    have hy0 := h.lineBY hy
    have ht := h.sizeO
    have ho : n.oB3+n.oC1+n.oC2+n.oC3≤5 := by
      simp only [Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3] at ht
      simp only [Counts.oB3,Counts.oC1,Counts.oC2,Counts.oC3]
      omega
    have hb3 : n.oB3=3 := by
      simp only [Counts.liveB] at h13
      simp only [Counts.bZ] at hz
      omega
    have hl := h.liveC
    simp only [Counts.liveC] at hl
    omega
  have hC13 : n.liveC≠13 := by
    intro h13
    have hs := n.weight_sumC
    have hCX := h.floorCX;have hCY := h.floorCY;have hCZ := h.floorCZ
    have hx : n.cX=8 := by omega
    have hy : n.cY=8 := by omega
    have hz : n.cZ=10 := by omega
    have hx0 := h.lineCX hx
    have hy0 := h.lineCY hy
    have ht := h.sizeO
    have ho : n.oC3+n.oB1+n.oB2+n.oB3≤5 := by
      simp only [Counts.oTotal,Counts.oB0,Counts.oB1,Counts.oB2,Counts.oB3] at ht
      simp only [Counts.oC3,Counts.oB1,Counts.oB2,Counts.oB3]
      omega
    have hc3 : n.oC3=3 := by
      simp only [Counts.liveC] at h13
      simp only [Counts.cZ] at hz
      omega
    have hl := h.liveB
    simp only [Counts.liveB] at hl
    omega
  have hLB := h.liveB;have hLC := h.liveC
  omega

/-- A full opposite block of five leaves an even joint count at most four. -/
theorem five_even_full_bound (a b c d : ℕ) (hs : a+b+c+d=5) (he : d%2=0)
    (hfull : c+d=5) : b+d≤4 := by omega

theorem exact_opposite_profiles (n : Counts) (h : Conditions n) :
    n.liveB=14 ∧ n.liveC=14 ∧ n.bX=9 ∧ n.bY=9 ∧ n.bZ=10 ∧
      n.cX=9 ∧ n.cY=9 ∧ n.cZ=10 := by
  obtain ⟨hB14,hC14⟩ := opposite_live_fourteen n h
  obtain ⟨heB,hfB,heC,hfC,hoB,hoC⟩ := block_upper_bounds n h
  have hBC : 9≤n.eB+n.fB := by
    simp only [Counts.liveB] at hB14
    omega
  have hCC : 9≤n.eC+n.fC := by
    simp only [Counts.liveC] at hC14
    omega
  have hB9 : n.eB+n.fB≤9 := by
    by_contra hn
    have he5 : n.eB=5 := by omega
    have hf5 : n.fB=5 := by omega
    have he4 : n.eC≤4 := five_even_full_bound n.e00 n.e01 n.e10 n.e11 h.sizeE h.evenE he5
    have hf4 : n.fC≤4 := five_even_full_bound n.f00 n.f01 n.f10 n.f11 h.sizeF h.evenF hf5
    omega
  have hC9 : n.eC+n.fC≤9 := by
    by_contra hn
    have he5 : n.eC=5 := by omega
    have hf5 : n.fC=5 := by omega
    have he4 : n.eB≤4 := five_even_full_bound n.e00 n.e10 n.e01 n.e11 (by
      have hh := h.sizeE;change n.e00+n.e01+n.e10+n.e11=5 at hh;omega) h.evenE he5
    have hf4 : n.fB≤4 := five_even_full_bound n.f00 n.f10 n.f01 n.f11 (by
      have hh := h.sizeF;change n.f00+n.f01+n.f10+n.f11=5 at hh;omega) h.evenF hf5
    omega
  have hB : n.liveB=14 := by
    have hh := hB14
    simp only [Counts.liveB] at hh ⊢
    omega
  have hC : n.liveC=14 := by
    have hh := hC14
    simp only [Counts.liveC] at hh ⊢
    omega
  have hbO : n.oB1+n.oB2+n.oB3=5 := by
    have hh := hB;simp only [Counts.liveB] at hh;omega
  have hcO : n.oC1+n.oC2+n.oC3=5 := by
    have hh := hC;simp only [Counts.liveC] at hh;omega
  have hb0 : n.oB0=0 := by
    have hh := h.sizeO;change n.oB0+n.oB1+n.oB2+n.oB3=5 at hh;omega
  have hc0 : n.oC0=0 := by
    have hh := h.sizeO;have ht := n.col_total;omega
  have hB8x : n.bX≠8 := by
    intro hx
    have hline := h.lineBX hx
    have hcap : n.eC+n.oC1≤6 := by
      have hl := hC;have hw := h.floorCY
      simp only [Counts.liveC] at hl
      simp only [Counts.cY] at hw
      omega
    have hline' : n.oB1+n.oB3≤n.oC1 := by
      simp only [Counts.oC0] at hc0
      simp only [Counts.oB1,Counts.oB3,Counts.oC1]
      omega
    simp only [Counts.bX] at hx
    omega
  have hB8y : n.bY≠8 := by
    intro hy
    have hline := h.lineBY hy
    have hcap : n.fC+n.oC2≤6 := by
      have hl := hC;have hw := h.floorCX
      simp only [Counts.liveC] at hl
      simp only [Counts.cX] at hw
      omega
    have hline' : n.oB2+n.oB3≤n.oC2 := by
      simp only [Counts.oC0] at hc0
      simp only [Counts.oB2,Counts.oB3,Counts.oC2]
      omega
    simp only [Counts.bY] at hy
    omega
  have hC8x : n.cX≠8 := by
    intro hx
    have hline := h.lineCX hx
    have hcap : n.eB+n.oB1≤6 := by
      have hl := hB;have hw := h.floorBY
      simp only [Counts.liveB] at hl
      simp only [Counts.bY] at hw
      omega
    have hline' : n.oC1+n.oC3≤n.oB1 := by
      simp only [Counts.oB0] at hb0
      simp only [Counts.oC1,Counts.oC3,Counts.oB1]
      omega
    simp only [Counts.cX] at hx
    omega
  have hC8y : n.cY≠8 := by
    intro hy
    have hline := h.lineCY hy
    have hcap : n.fB+n.oB2≤6 := by
      have hl := hB;have hw := h.floorBX
      simp only [Counts.liveB] at hl
      simp only [Counts.bX] at hw
      omega
    have hline' : n.oC2+n.oC3≤n.oB2 := by
      simp only [Counts.oB0] at hb0
      simp only [Counts.oC2,Counts.oC3,Counts.oB2]
      omega
    simp only [Counts.cY] at hy
    omega
  have hsB := n.weight_sumB;have hsC := n.weight_sumC
  have hBX := h.floorBX;have hBY := h.floorBY;have hBZ := h.floorBZ
  have hCX := h.floorCX;have hCY := h.floorCY;have hCZ := h.floorCZ
  omega

end Sl3Rank.RegularTwoEights
#print axioms Sl3Rank.RegularTwoEights.exact_opposite_profiles
