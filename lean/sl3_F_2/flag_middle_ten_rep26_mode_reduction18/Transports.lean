import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.TransportCheck00
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.TransportCheck01
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.TransportCheck02
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.TransportCheck03
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.TransportCheck04
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.TransportCheck05
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.TransportCheck06
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.TransportCheck07
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.TransportCheck08
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.TransportCheck09
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink00
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink01
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink02
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink03
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink04
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink05
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink06
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink07
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink08
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink09
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink10
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink11
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.PositiveLink12
namespace Sl3Rank.BinaryMinor.Rep26
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem all_transport_good (k : Fin 40) : transportGood k := by
 by_cases h0 : k.val < 4
 · have hh := transport_good_00 ⟨k.val-0,by omega⟩
   have he : (⟨0+(k.val-0),by omega⟩ : Fin 40)=k := Fin.ext (by simp only [Fin.val_mk];omega)
   simpa only [he] using hh
 by_cases h1 : k.val < 8
 · have hh := transport_good_01 ⟨k.val-4,by omega⟩
   have he : (⟨4+(k.val-4),by omega⟩ : Fin 40)=k := Fin.ext (by simp only [Fin.val_mk];omega)
   simpa only [he] using hh
 by_cases h2 : k.val < 12
 · have hh := transport_good_02 ⟨k.val-8,by omega⟩
   have he : (⟨8+(k.val-8),by omega⟩ : Fin 40)=k := Fin.ext (by simp only [Fin.val_mk];omega)
   simpa only [he] using hh
 by_cases h3 : k.val < 16
 · have hh := transport_good_03 ⟨k.val-12,by omega⟩
   have he : (⟨12+(k.val-12),by omega⟩ : Fin 40)=k := Fin.ext (by simp only [Fin.val_mk];omega)
   simpa only [he] using hh
 by_cases h4 : k.val < 20
 · have hh := transport_good_04 ⟨k.val-16,by omega⟩
   have he : (⟨16+(k.val-16),by omega⟩ : Fin 40)=k := Fin.ext (by simp only [Fin.val_mk];omega)
   simpa only [he] using hh
 by_cases h5 : k.val < 24
 · have hh := transport_good_05 ⟨k.val-20,by omega⟩
   have he : (⟨20+(k.val-20),by omega⟩ : Fin 40)=k := Fin.ext (by simp only [Fin.val_mk];omega)
   simpa only [he] using hh
 by_cases h6 : k.val < 28
 · have hh := transport_good_06 ⟨k.val-24,by omega⟩
   have he : (⟨24+(k.val-24),by omega⟩ : Fin 40)=k := Fin.ext (by simp only [Fin.val_mk];omega)
   simpa only [he] using hh
 by_cases h7 : k.val < 32
 · have hh := transport_good_07 ⟨k.val-28,by omega⟩
   have he : (⟨28+(k.val-28),by omega⟩ : Fin 40)=k := Fin.ext (by simp only [Fin.val_mk];omega)
   simpa only [he] using hh
 by_cases h8 : k.val < 36
 · have hh := transport_good_08 ⟨k.val-32,by omega⟩
   have he : (⟨32+(k.val-32),by omega⟩ : Fin 40)=k := Fin.ext (by simp only [Fin.val_mk];omega)
   simpa only [he] using hh
 have hh := transport_good_09 ⟨k.val-36,by omega⟩
 have he : (⟨36+(k.val-36),by omega⟩ : Fin 40)=k := Fin.ext (by simp only [Fin.val_mk];omega)
 simpa only [he] using hh
def transportPerm (k : Fin 40) : Equiv.Perm (Fin 13) where
 toFun := (transports k).order
 invFun := (transports k).inverseOrder
 left_inv t := (all_transport_good k).1 t |>.1
 right_inv t := (all_transport_good k).1 t |>.2

theorem all_positive_links (i j : Fin 104) (h : (pairMask i j).val=260) :
 (transports (transportRef i j)).sourceU=i ∧ (transports (transportRef i j)).sourceV=j := by
 by_cases h0 : i.val < 8
 · have hh := positive_link_00 ⟨i.val-0,by omega⟩ j
   have he : (⟨0+(i.val-0),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h1 : i.val < 16
 · have hh := positive_link_01 ⟨i.val-8,by omega⟩ j
   have he : (⟨8+(i.val-8),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h2 : i.val < 24
 · have hh := positive_link_02 ⟨i.val-16,by omega⟩ j
   have he : (⟨16+(i.val-16),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h3 : i.val < 32
 · have hh := positive_link_03 ⟨i.val-24,by omega⟩ j
   have he : (⟨24+(i.val-24),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h4 : i.val < 40
 · have hh := positive_link_04 ⟨i.val-32,by omega⟩ j
   have he : (⟨32+(i.val-32),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h5 : i.val < 48
 · have hh := positive_link_05 ⟨i.val-40,by omega⟩ j
   have he : (⟨40+(i.val-40),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h6 : i.val < 56
 · have hh := positive_link_06 ⟨i.val-48,by omega⟩ j
   have he : (⟨48+(i.val-48),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h7 : i.val < 64
 · have hh := positive_link_07 ⟨i.val-56,by omega⟩ j
   have he : (⟨56+(i.val-56),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h8 : i.val < 72
 · have hh := positive_link_08 ⟨i.val-64,by omega⟩ j
   have he : (⟨64+(i.val-64),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h9 : i.val < 80
 · have hh := positive_link_09 ⟨i.val-72,by omega⟩ j
   have he : (⟨72+(i.val-72),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h10 : i.val < 88
 · have hh := positive_link_10 ⟨i.val-80,by omega⟩ j
   have he : (⟨80+(i.val-80),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 by_cases h11 : i.val < 96
 · have hh := positive_link_11 ⟨i.val-88,by omega⟩ j
   have he : (⟨88+(i.val-88),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
   rw [he] at hh
   exact hh h
 have hh := positive_link_12 ⟨i.val-96,by omega⟩ j
 have he : (⟨96+(i.val-96),by omega⟩ : Fin 104)=i := Fin.ext (by simp only [Fin.val_mk];omega)
 rw [he] at hh
 exact hh h
theorem transport_basis_image (k : Fin 40) (side : Bool) (t : Fin 13)
 (u : ℕ) (hu : u∈transportBasis k side t) :
 (stabilizerMaps (transports k).aut).B*ᵥ vec 7 u∈spanL 7 (transportTarget k side t) := by
 have hh := of_decide_eq_true (List.all_eq_true.1 ((all_transport_good k).2.2 side t) u hu)
 unfold StabilizerMap.B
 rw [← mulVecCode7_vec]
 exact vec_mem_span_of_reduce_zero 7 _ _ hh

/-- The same original thirteen terms are mapped simultaneously, reindexed,
and optionally exchanged in the two opposite modes. -/
theorem ordinary_positive_pullback
 (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (he : E.eval=smallTarget) (hq : ∀ t,E.a t=vec 4 (firstCodes 26 t).val)
 (i j : Fin 104) (hu : ∀ t,E.b t∈spanL 7 (bases (retainedBasis i t)))
 (hv : ∀ t,E.c t∈spanL 7 (bases (retainedBasis j t)))
 (h : (pairMask i j).val=260) :
 ∃ k : Fin 10,∃ F : Decomp (Fin 4) (Fin 7) (Fin 7) 13,
 F.eval=smallTarget ∧ (∀ t,F.a t=vec 4 (firstCodes 26 t).val) ∧
 (∀ t,F.b t∈spanL 7 (canonicalU k t)) ∧
 (∀ t,F.c t∈spanL 7 (canonicalV k t)) := by
 let r := transportRef i j
 have hh := all_positive_links i j h
 change (transports r).sourceU=i ∧ (transports r).sourceV=j at hh
 let F := ordinaryTransform E (transports r).aut (transportPerm r) (transports r).swap
 refine ⟨(transports r).leaf,F,ordinaryTransform_target E he _ _ _,?_,?_⟩
 · have hf := ordinaryTransform_first E (fun t => vec 4 (firstCodes 26 t).val)
     (funext hq) (transports r).aut (transportPerm r) (transports r).swap
     (all_transport_good r).2.1
   exact congrFun hf
 · apply ordinaryTransform_memberships E (transports r).aut (transportPerm r) (transports r).swap
     (fun t => bases (retainedBasis i t)) (fun t => bases (retainedBasis j t))
     (canonicalU (transports r).leaf) (canonicalV (transports r).leaf) hu hv
   · intro t u hut
     apply transport_basis_image r true t u
     cases hs : (transports r).swap <;>
       simpa [transportBasis,hs,hh.1,hh.2,transportPerm] using hut
   · intro t u hut
     apply transport_basis_image r false t u
     cases hs : (transports r).swap <;>
       simpa [transportBasis,hs,hh.1,hh.2,transportPerm] using hut
end Sl3Rank.BinaryMinor.Rep26
#print axioms Sl3Rank.BinaryMinor.Rep26.ordinary_positive_pullback
