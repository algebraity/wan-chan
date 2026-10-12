import P_6_2.output_profile_distinct_rows.Words
import P_6_2.output_profile_row_sorting.Sorting

open scoped BigOperators
namespace TanukiP62.OutputParityLines
open BooleanField ThreeEvaluation Binary OutputQuotientSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Mask := Fin 255

def word (a : Mask) : Nat := a.val+1
def liftCoefficients (c : DistinctOutputProfile.Coeff) : VecOut := fun k =>
  if hk : 1 ≤ k.val ∧ k.val ≤ 8 then c ⟨k.val-1,by omega⟩ else 0

theorem representative_lift : ∀ a : Mask, representative a =
    liftCoefficients (DistinctOutputProfile.decodeWord (DistinctOutputProfile.positiveWord a)) := by
  unfold representative bitNat liftCoefficients DistinctOutputProfile.decodeWord
    DistinctOutputProfile.positiveWord value
  decide +kernel

theorem lift_add (c d : DistinctOutputProfile.Coeff) :
    liftCoefficients (c+d)=liftCoefficients c+liftCoefficients d := by
  funext k
  simp only [liftCoefficients,Pi.add_apply]
  split <;> simp

theorem representative_line (a b c : Mask) (h : word a ^^^ word b = word c) :
    representative c = representative a+representative b := by
  have hw : DistinctOutputProfile.positiveWord c =
      DistinctOutputProfile.xorWord (DistinctOutputProfile.positiveWord a) (DistinctOutputProfile.positiveWord b) := by
    apply Fin.ext
    exact h.symm
  rw [representative_lift c,representative_lift a,representative_lift b,hw,
    DistinctOutputProfile.decode_xor,lift_add]

/-- Every binary line holds for the existing actual evaluation atoms. -/
theorem line_clause (w : OutputBits) (states : States) (hd : DAG w states)
    (a b c : Mask) (h : word a ^^^ word b = word c) : ∀ s : Fin 13,
    XorCNF (atom w states s a) (atom w states s b) (atom w states s c)=true := by
  intro s
  apply (xor_cnf_exact _ _ _).mpr
  apply value_injective
  rw [xor_is_addition,dag_sound w states hd,dag_sound w states hd,dag_sound w states hd]
  unfold outputEvaluation
  rw [representative_line a b c h,eval_add]

/-- Six native packet anchors, selecting lines but imposing no weight premise. -/
def anchor (q : Nat) : Prop := q=1 ∨ q=73 ∨ q=146 ∨ q=170 ∨ q=219 ∨ q=255
instance (q : Nat) : Decidable (anchor q) := by unfold anchor;infer_instance

def third (a b : Mask) : Mask := ⟨((word a ^^^ word b)-1)%255,Nat.mod_lt _ (by decide)⟩
def selected (a b : Mask) : Prop :=
  a < b ∧ b < third a b ∧ (anchor (word a) ∨ anchor (word b) ∨ anchor (word (third a b)))
instance (a b : Mask) : Decidable (selected a b) := by unfold selected;infer_instance

def linePairs : Fin 748 → Mask × Mask := ![(0,1),(0,3),(0,5),(0,7),(0,9),(0,11),(0,13),(0,15),(0,17),(0,19),(0,21),(0,23),(0,25),(0,27),(0,29),(0,31),(0,33),(0,35),(0,37),(0,39),(0,41),(0,43),(0,45),(0,47),(0,49),(0,51),(0,53),(0,55),(0,57),(0,59),(0,61),(0,63),(0,65),(0,67),(0,69),(0,71),(0,73),(0,75),(0,77),(0,79),(0,81),(0,83),(0,85),(0,87),(0,89),(0,91),(0,93),(0,95),(0,97),(0,99),(0,101),(0,103),(0,105),(0,107),(0,109),(0,111),(0,113),(0,115),(0,117),(0,119),(0,121),(0,123),(0,125),(0,127),(0,129),(0,131),(0,133),(0,135),(0,137),(0,139),(0,141),(0,143),(0,145),(0,147),(0,149),(0,151),(0,153),(0,155),(0,157),(0,159),(0,161),(0,163),(0,165),(0,167),(0,169),(0,171),(0,173),(0,175),(0,177),(0,179),(0,181),(0,183),(0,185),(0,187),(0,189),(0,191),(0,193),(0,195),(0,197),(0,199),(0,201),(0,203),(0,205),(0,207),(0,209),(0,211),(0,213),(0,215),(0,217),(0,219),(0,221),(0,223),(0,225),(0,227),(0,229),(0,231),(0,233),(0,235),(0,237),(0,239),(0,241),(0,243),(0,245),(0,247),(0,249),(0,251),(0,253),(1,72),(1,143),(1,167),(1,216),(1,252),(2,72),(2,144),(2,168),(2,215),(2,251),(3,72),(3,145),(3,169),(3,218),(3,250),(4,72),(4,145),(4,169),(4,218),(4,249),(5,72),(5,145),(5,169),(5,218),(5,248),(6,72),(6,145),(6,169),(6,218),(6,247),(7,64),(7,145),(7,161),(7,210),(7,246),(8,63),(8,145),(8,162),(8,209),(8,245),(9,66),(9,145),(9,159),(9,208),(9,244),(10,65),(10,145),(10,160),(10,207),(10,243),(11,68),(11,145),(11,165),(11,214),(11,242),(12,67),(12,145),(12,166),(12,213),(12,241),(13,70),(13,145),(13,163),(13,212),(13,240),(14,69),(14,145),(14,164),(14,211),(14,239),(15,72),(15,129),(15,169),(15,202),(15,238),(16,72),(16,130),(16,169),(16,201),(16,237),(17,72),(17,127),(17,169),(17,200),(17,236),(18,72),(18,128),(18,169),(18,199),(18,235),(19,72),(19,133),(19,169),(19,206),(19,234),(20,72),(20,134),(20,169),(20,205),(20,233),(21,72),(21,131),(21,169),(21,204),(21,232),(22,72),(22,132),(22,169),(22,203),(22,231),(23,72),(23,137),(23,169),(23,194),(23,230),(24,72),(24,138),(24,169),(24,193),(24,229),(25,72),(25,135),(25,169),(25,192),(25,228),(26,72),(26,136),(26,169),(26,191),(26,227),(27,72),(27,141),(27,169),(27,198),(27,226),(28,72),(28,142),(28,169),(28,197),(28,225),(29,72),(29,139),(29,169),(29,196),(29,224),(30,72),(30,140),(30,169),(30,195),(30,223),(31,72),(31,137),(31,145),(31,218),(31,222),(32,72),(32,138),(32,145),(32,218),(32,221),(33,72),(33,135),(33,145),(33,218),(33,220),(34,72),(34,136),(34,145),(34,218),(34,219),(35,72),(35,141),(35,145),(35,218),(36,72),(36,142),(36,145),(36,217),(36,218),(37,72),(37,139),(37,145),(37,216),(37,218),(38,72),(38,140),(38,145),(38,215),(38,218),(39,72),(39,129),(39,145),(39,214),(39,218),(40,72),(40,130),(40,145),(40,213),(40,218),(41,72),(41,127),(41,145),(41,212),(41,218),(42,72),(42,128),(42,145),(42,211),(42,218),(43,72),(43,133),(43,145),(43,210),(43,218),(44,72),(44,134),(44,145),(44,209),(44,218),(45,72),(45,131),(45,145),(45,208),(45,218),(46,72),(46,132),(46,145),(46,207),(46,218),(47,72),(47,145),(47,153),(47,206),(47,218),(48,72),(48,145),(48,154),(48,205),(48,218),(49,72),(49,145),(49,151),(49,204),(49,218),(50,72),(50,145),(50,152),(50,203),(50,218),(51,72),(51,145),(51,157),(51,202),(51,218),(52,72),(52,145),(52,158),(52,201),(52,218),(53,72),(53,145),(53,155),(53,200),(53,218),(54,72),(54,145),(54,156),(54,199),(54,218),(55,72),(55,145),(55,198),(55,218),(56,72),(56,145),(56,146),(56,197),(56,218),(57,72),(57,143),(57,145),(57,196),(57,218),(58,72),(58,144),(58,145),(58,195),(58,218),(59,72),(59,145),(59,149),(59,194),(59,218),(60,72),(60,145),(60,150),(60,193),(60,218),(61,72),(61,145),(61,147),(61,192),(61,218),(62,72),(62,145),(62,148),(62,191),(62,218),(63,145),(63,154),(63,169),(63,190),(64,145),(64,153),(64,169),(64,189),(65,145),(65,152),(65,169),(65,188),(66,145),(66,151),(66,169),(66,187),(67,145),(67,158),(67,169),(67,186),(68,145),(68,157),(68,169),(68,185),(69,145),(69,156),(69,169),(69,184),(70,145),(70,155),(70,169),(70,183),(71,145),(71,146),(71,169),(71,182),(72,127),(72,128),(72,129),(72,130),(72,131),(72,132),(72,133),(72,134),(72,135),(72,136),(72,137),(72,138),(72,139),(72,140),(72,141),(72,142),(72,143),(72,144),(72,145),(72,146),(72,147),(72,148),(72,149),(72,150),(72,151),(72,152),(72,153),(72,154),(72,155),(72,156),(72,157),(72,158),(72,159),(72,160),(72,161),(72,162),(72,163),(72,164),(72,165),(72,166),(72,167),(72,168),(72,169),(72,170),(72,171),(72,172),(72,173),(72,174),(72,175),(72,176),(72,177),(72,178),(72,179),(72,180),(72,181),(72,182),(72,183),(72,184),(72,185),(72,186),(72,187),(72,188),(72,189),(72,190),(73,144),(73,145),(73,169),(73,180),(74,143),(74,145),(74,169),(74,179),(75,145),(75,150),(75,169),(75,178),(76,145),(76,149),(76,169),(76,177),(77,145),(77,148),(77,169),(77,176),(78,145),(78,147),(78,169),(78,175),(79,138),(79,145),(79,169),(79,174),(80,137),(80,145),(80,169),(80,173),(81,136),(81,145),(81,169),(81,172),(82,135),(82,145),(82,169),(82,171),(83,142),(83,145),(83,169),(83,170),(84,141),(84,145),(84,169),(85,140),(85,145),(85,168),(85,169),(86,139),(86,145),(86,167),(86,169),(87,130),(87,145),(87,166),(87,169),(88,129),(88,145),(88,165),(88,169),(89,128),(89,145),(89,164),(89,169),(90,127),(90,145),(90,163),(90,169),(91,134),(91,145),(91,162),(91,169),(92,133),(92,145),(92,161),(92,169),(93,132),(93,145),(93,160),(93,169),(94,131),(94,145),(94,159),(94,169),(95,145),(95,158),(95,169),(95,186),(96,145),(96,157),(96,169),(96,185),(97,145),(97,156),(97,169),(97,184),(98,145),(98,155),(98,169),(98,183),(99,145),(99,154),(99,169),(99,190),(100,145),(100,153),(100,169),(100,189),(101,145),(101,152),(101,169),(101,188),(102,145),(102,151),(102,169),(102,187),(103,145),(103,150),(103,169),(103,178),(104,145),(104,149),(104,169),(104,177),(105,145),(105,148),(105,169),(105,176),(106,145),(106,147),(106,169),(106,175),(107,145),(107,146),(107,169),(107,182),(108,145),(108,169),(108,181),(109,144),(109,145),(109,169),(109,180),(110,143),(110,145),(110,169),(110,179),(111,142),(111,145),(111,169),(111,170),(112,141),(112,145),(112,169),(113,140),(113,145),(113,168),(113,169),(114,139),(114,145),(114,167),(114,169),(115,138),(115,145),(115,169),(115,174),(116,137),(116,145),(116,169),(116,173),(117,136),(117,145),(117,169),(117,172),(118,135),(118,145),(118,169),(118,171),(119,134),(119,145),(119,162),(119,169),(120,133),(120,145),(120,161),(120,169),(121,132),(121,145),(121,160),(121,169),(122,131),(122,145),(122,159),(122,169),(123,130),(123,145),(123,166),(123,169),(124,129),(124,145),(124,165),(124,169),(125,128),(125,145),(125,164),(125,169),(126,127),(126,145),(126,163),(126,169)]

theorem line_scope : ∀ g : Fin 748,
    selected (linePairs g).1 (linePairs g).2 ∧
    word (linePairs g).1 ^^^ word (linePairs g).2 = word (third (linePairs g).1 (linePairs g).2) := by
  unfold linePairs selected anchor third word
  decide +kernel

/-- Four exact XOR clauses for every canonical selected line and actual row. -/
def Packet (w : OutputBits) (states : States) : Prop :=
  ∀ g : Fin 748, ∀ s : Fin 13,
    XorCNF (atom w states s (linePairs g).1) (atom w states s (linePairs g).2) (atom w states s (third (linePairs g).1 (linePairs g).2))=true

theorem same_assignment_extension (w : OutputBits) (states : States) (hd : DAG w states) :
    Packet w states := by
  intro g s
  exact line_clause w states hd _ _ _ (line_scope g).2 s

/-- Every predicate on the unchanged assignment is retained. -/
theorem same_assignment_iff (w : OutputBits) (states : States) (old : Prop) :
    (DAG w states ∧ old ∧ Packet w states) ↔ (DAG w states ∧ old) := by
  constructor
  · rintro ⟨hd,ho,_⟩;exact ⟨hd,ho⟩
  · rintro ⟨hd,ho⟩;exact ⟨hd,ho,same_assignment_extension w states hd⟩

def ProfilePacket (x : OutputProfile.Rows) (states : OutputProfile.States) : Prop :=
  ∀ g : Fin 748, ∀ s : Fin 13,
    XorCNF (OutputProfile.atom x states s (linePairs g).1) (OutputProfile.atom x states s (linePairs g).2)
      (OutputProfile.atom x states s (third (linePairs g).1 (linePairs g).2))=true

theorem profile_packet_lift (x : OutputProfile.Rows) (states : OutputProfile.States) :
    ProfilePacket x states ↔ Packet (OutputProfile.lift x) states := by
  unfold ProfilePacket Packet
  simp_rw [OutputProfile.atom_lift]

theorem profile_same_assignment (x : OutputProfile.Rows) (states : OutputProfile.States)
    (hp : OutputProfile.Packet x states) : ProfilePacket x states := by
  apply (profile_packet_lift x states).mpr
  exact same_assignment_extension _ _ hp.evaluation_gates

theorem sorted_same_assignment_iff (x : OutputProfile.Rows) (states : OutputProfile.States)
    (comparisons : OutputProfileSorting.ComparisonStates) :
    (OutputProfileSorting.SortedPacket x states comparisons ∧ ProfilePacket x states) ↔
      OutputProfileSorting.SortedPacket x states comparisons := by
  constructor
  · exact And.left
  · intro hp
    exact ⟨hp,profile_same_assignment x states hp.1⟩

theorem ordinary_bound_implies_sorted_profile (h : OutputProfile.OrdinaryBound) :
    ∃ x states comparisons, OutputProfileSorting.SortedPacket x states comparisons ∧ ProfilePacket x states := by
  obtain ⟨x,states,comparisons,hp⟩ := OutputProfileSorting.ordinary_bound_implies_sorted_profile h
  exact ⟨x,states,comparisons,hp,profile_same_assignment x states hp.1⟩

theorem no_sorted_profile_implies_no_ordinary_bound
    (h : ¬ ∃ x states comparisons, OutputProfileSorting.SortedPacket x states comparisons ∧ ProfilePacket x states) :
    ¬ OutputProfile.OrdinaryBound := fun ho => h (ordinary_bound_implies_sorted_profile ho)

theorem packet_counts : 748*13*4=38896 ∧ 38896*3=116688 := by decide

#print axioms representative_line
#print axioms line_clause
#print axioms line_scope
#print axioms same_assignment_iff
#print axioms ordinary_bound_implies_sorted_profile
end
end TanukiP62.OutputParityLines
