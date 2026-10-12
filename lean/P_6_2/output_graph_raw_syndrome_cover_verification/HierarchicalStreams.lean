import P_6_2.output_graph_raw_syndrome_cover_verification.StreamAssembly

namespace TanukiP62.RawSyndromeCover.Hierarchical
open FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def joinedBlocks (parts : Nat → Nat → Array RawChoiceRecord) (b : Nat) : Array RawChoiceRecord :=
  parts (b/32) (b%32)

structure CheckedParts (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (N : Nat) (parts : Nat → Nat → Array RawChoiceRecord)
    (previous : Nat → Array RawChoiceRecord) : Prop where
  checked : ∀ p i, blockCheck f targetCount target (parts p i)=true
  size : ∀ p i, i<32 → (parts p i).size=min 256 (N-256*(32*p+i))
  boundary : ∀ p i, i<32 → 0<32*p+i → 256*(32*p+i)<N →
    ((if i=0 then previous p else parts p (i-1))[255]!).singletonWord <
      ((parts p i)[0]!).singletonWord
  previous_eq : ∀ p, 0<p → 256*(32*p)<N → parts (p-1) 31=previous p

theorem joined_index (parts : Nat → Nat → Array RawChoiceRecord) (p i : Nat)
    (hi : i<32) : joinedBlocks parts (32*p+i)=parts p i := by
  have hd : (32*p+i)/32=p := by omega
  have hm : (32*p+i)%32=i := by omega
  simp only [joinedBlocks,hd,hm]

theorem checked_stream_of_parts (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (N : Nat) (parts : Nat → Nat → Array RawChoiceRecord)
    (previous : Nat → Array RawChoiceRecord)
    (h : CheckedParts f targetCount target N parts previous) :
    CheckedStream N (joinedBlocks parts) (recordCheck f targetCount target)
      (fun r => r.singletonWord) where
  size b hb := by
    have hm : b%32<32 := Nat.mod_lt _ (by decide)
    have he : 32*(b/32)+b%32=b := by omega
    have hs := h.size (b/32) (b%32) hm
    simpa only [joinedBlocks,he] using hs
  records b i hi :=
    block_record_checked f targetCount target (joinedBlocks parts b)
      (h.checked (b/32) (b%32)) i hi
  adjacent b i hi :=
    block_adjacent_checked f targetCount target (joinedBlocks parts b)
      (h.checked (b/32) (b%32)) i hi
  boundary b hb := by
    let p := (b+1)/32
    let i := (b+1)%32
    have hm : i<32 := Nat.mod_lt _ (by decide)
    have he : 32*p+i=b+1 := by dsimp [p,i];omega
    have hpos : 0<32*p+i := by omega
    have hactive : 256*(32*p+i)<N := by omega
    have hh := h.boundary p i hm hpos hactive
    have hcur : joinedBlocks parts (b+1)=parts p i := rfl
    change ((joinedBlocks parts b)[255]!).singletonWord <
      ((joinedBlocks parts (b+1))[0]!).singletonWord
    rw [hcur]
    by_cases hi : i=0
    · rw [if_pos hi] at hh
      have hp : 0<p := by omega
      have hbindex : b=32*(p-1)+31 := by omega
      have hpactive : 256*(32*p)<N := by omega
      rw [hbindex,joined_index parts (p-1) 31 (by decide),h.previous_eq p hp hpactive]
      exact hh
    · rw [if_neg hi] at hh
      have hbindex : b=32*p+(i-1) := by omega
      have hprev : i-1<32 := by omega
      rw [hbindex,joined_index parts p (i-1) hprev]
      exact hh

#print axioms joined_index
#print axioms checked_stream_of_parts
end TanukiP62.RawSyndromeCover.Hierarchical
