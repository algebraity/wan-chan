import P_6_2.heavy_syndrome_shape_cover.Checks

namespace TanukiP62.FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

variable {α : Type} [Inhabited α]

def get (blocks : Nat → Array α) (i : Nat) : α := (blocks (i/256))[i%256]!

structure CheckedStream (N : Nat) (blocks : Nat → Array α) (check : α → Bool) (key : α → Nat) : Prop where
  size : ∀ b,256*b<N → (blocks b).size=min 256 (N-256*b)
  records : ∀ b i,i<(blocks b).size → check (blocks b)[i]! =true
  adjacent : ∀ b i,i+1<(blocks b).size → key (blocks b)[i]!<key (blocks b)[i+1]!
  boundary : ∀ b,256*(b+1)<N → key (blocks b)[255]!<key (blocks (b+1))[0]!

theorem index_bounded (N : Nat) (blocks : Nat → Array α) (check : α → Bool) (key : α → Nat)
    (h : CheckedStream N blocks check key) (i : Nat) (hi : i<N) : i%256<(blocks (i/256)).size := by
  have hb : 256*(i/256)<N := by omega
  rw [h.size _ hb]
  omega

theorem get_checked (N : Nat) (blocks : Nat → Array α) (check : α → Bool) (key : α → Nat)
    (h : CheckedStream N blocks check key) (i : Nat) (hi : i<N) : check (get blocks i)=true :=
  h.records _ _ (index_bounded N blocks check key h i hi)

theorem get_adjacent (N : Nat) (blocks : Nat → Array α) (check : α → Bool) (key : α → Nat)
    (h : CheckedStream N blocks check key) (i : Nat) (hi : i+1<N) :
    key (get blocks i)<key (get blocks (i+1)) := by
  have hb : 256*(i/256)<N := by omega
  have hs := h.size (i/256) hb
  by_cases hr : i%256<255
  · have hd : (i+1)/256=i/256 := by omega
    have hm : (i+1)%256=i%256+1 := by omega
    have hx : i%256+1<(blocks (i/256)).size := by rw [hs];omega
    change key (blocks (i/256))[i%256]!<key (blocks ((i+1)/256))[(i+1)%256]!
    rw [hd,hm]
    exact h.adjacent _ _ hx
  · have hm : i%256=255 := by omega
    have hd : (i+1)/256=i/256+1 := by omega
    have hn : (i+1)%256=0 := by omega
    have hx : 256*(i/256+1)<N := by omega
    change key (blocks (i/256))[i%256]!<key (blocks ((i+1)/256))[(i+1)%256]!
    rw [hm,hd,hn]
    exact h.boundary _ hx

theorem get_strict (N : Nat) (blocks : Nat → Array α) (check : α → Bool) (key : α → Nat)
    (h : CheckedStream N blocks check key) : StrictMono (fun i : Fin N => key (get blocks i.val)) := by
  cases N with
  | zero => intro i;exact Fin.elim0 i
  | succ n =>
    apply Fin.strictMono_iff_lt_succ.mpr
    intro i
    exact get_adjacent (n+1) blocks check key h i.val (by have := i.isLt;omega)

#print axioms get_checked
#print axioms get_strict
end TanukiP62.FiniteCertificateBlocks
