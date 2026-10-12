import P_6_2.heavy_syndrome_shape_cover.Frame00StreamAccepted
import P_6_2.heavy_syndrome_shape_cover.Frame01StreamAccepted
import P_6_2.heavy_syndrome_shape_cover.Frame02StreamAccepted
import P_6_2.heavy_syndrome_shape_cover.Frame03StreamAccepted
import P_6_2.heavy_syndrome_shape_cover.Frame04StreamAccepted
import P_6_2.heavy_syndrome_shape_cover.Frame05StreamAccepted
import P_6_2.heavy_syndrome_shape_cover.Frame06StreamAccepted
import P_6_2.heavy_syndrome_shape_cover.Frame07StreamAccepted
import P_6_2.heavy_syndrome_shape_cover.Frame08StreamAccepted
import P_6_2.heavy_syndrome_shape_cover.Frame09StreamAccepted
import P_6_2.heavy_syndrome_shape_cover.GetterBinding
import P_6_2.heavy_syndrome_shape_cover.ActualShapes

namespace TanukiP62.HeavyShapeCover.CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem frame00_accepted_original : AcceptedFrame false 0 1 (fun i => getHeavyRecord 0 i.val) := by
  have hb : heavyBlock 0 = heavyFrame00Block := by
    funext b
    rfl
  simpa only [heavy_record_get_eq,hb] using frame00_accepted

theorem frame01_accepted_original : AcceptedFrame false 1 31 (fun i => getHeavyRecord 1 i.val) := by
  have hb : heavyBlock 1 = heavyFrame01Block := by
    funext b
    rfl
  simpa only [heavy_record_get_eq,hb] using frame01_accepted

theorem frame02_accepted_original : AcceptedFrame false 2 465 (fun i => getHeavyRecord 2 i.val) := by
  have hb : heavyBlock 2 = heavyFrame02Block := by
    funext b
    rfl
  simpa only [heavy_record_get_eq,hb] using frame02_accepted

theorem frame03_accepted_original : AcceptedFrame false 3 4495 (fun i => getHeavyRecord 3 i.val) := by
  have hb : heavyBlock 3 = heavyFrame03Block := by
    funext b
    rfl
  simpa only [heavy_record_get_eq,hb] using frame03_accepted

theorem frame04_accepted_original : AcceptedFrame false 4 31465 (fun i => getHeavyRecord 4 i.val) := by
  have hb : heavyBlock 4 = heavyFrame04Block := by
    funext b
    rfl
  simpa only [heavy_record_get_eq,hb] using frame04_accepted

theorem frame05_accepted_original : AcceptedFrame false 5 169911 (fun i => getHeavyRecord 5 i.val) := by
  have hb : heavyBlock 5 = heavyFrame05Block := by
    funext b
    rfl
  simpa only [heavy_record_get_eq,hb] using frame05_accepted

theorem frame06_accepted_original : AcceptedFrame true 1 31 (fun i => getHeavyRecord 6 i.val) := by
  have hb : heavyBlock 6 = heavyFrame06Block := by
    funext b
    rfl
  simpa only [heavy_record_get_eq,hb] using frame06_accepted

theorem frame07_accepted_original : AcceptedFrame true 2 930 (fun i => getHeavyRecord 7 i.val) := by
  have hb : heavyBlock 7 = heavyFrame07Block := by
    funext b
    rfl
  simpa only [heavy_record_get_eq,hb] using frame07_accepted

theorem frame08_accepted_original : AcceptedFrame true 3 13485 (fun i => getHeavyRecord 8 i.val) := by
  have hb : heavyBlock 8 = heavyFrame08Block := by
    funext b
    rfl
  simpa only [heavy_record_get_eq,hb] using frame08_accepted

theorem frame09_accepted_original : AcceptedFrame true 4 125860 (fun i => getHeavyRecord 9 i.val) := by
  have hb : heavyBlock 9 = heavyFrame09Block := by
    funext b
    rfl
  simpa only [heavy_record_get_eq,hb] using frame09_accepted

def unmarkedLength (k : Nat) : Nat := (#[1,31,465,4495,31465,169911] : Array Nat).getD k 0
def markedLength (k : Nat) : Nat := (#[0,31,930,13485,125860] : Array Nat).getD k 0
def unmarkedGet (k : Nat) (i : Fin (unmarkedLength k)) : RawHeavyShapeRecord := getHeavyRecord k i.val
def markedGet (k : Nat) (i : Fin (markedLength k)) : RawHeavyShapeRecord := getHeavyRecord (k+5) i.val

def acceptedShapes : HeavyShapeCover.AcceptedShapes where
  unmarkedLength := unmarkedLength
  unmarkedGet := unmarkedGet
  unmarked := by
    intro k hk
    by_cases h0 : k=0
    · subst k
      exact frame00_accepted_original
    by_cases h1 : k=1
    · subst k
      exact frame01_accepted_original
    by_cases h2 : k=2
    · subst k
      exact frame02_accepted_original
    by_cases h3 : k=3
    · subst k
      exact frame03_accepted_original
    by_cases h4 : k=4
    · subst k
      exact frame04_accepted_original
    have he : k=5 := by omega
    subst k
    exact frame05_accepted_original
  markedLength := markedLength
  markedGet := markedGet
  marked := by
    intro k hk
    by_cases h0 : k=0
    · subst k
      refine ⟨?_,?_,?_⟩
      · intro i
        exact Fin.elim0 i
      · intro i
        exact Fin.elim0 i
      · rfl
    by_cases h1 : k=1
    · subst k
      exact frame06_accepted_original
    by_cases h2 : k=2
    · subst k
      exact frame07_accepted_original
    by_cases h3 : k=3
    · subst k
      exact frame08_accepted_original
    have he : k=4 := by omega
    subst k
    exact frame09_accepted_original

#print axioms heavy_record_get_eq
#print axioms acceptedShapes

end TanukiP62.HeavyShapeCover.CertificateData
