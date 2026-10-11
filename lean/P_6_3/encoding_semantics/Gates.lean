import P_6_3.encoding_semantics.LinearForms

namespace TanukiP63.Ternary
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Trit := Fin 3 → Bool

def oneHot (d : Fin 3) : Trit := fun i => decide (i=d)

def decode (x : Trit) : Fin 3 := if x 0 then 0 else if x 1 then 1 else 2

def read (x : Trit) : F3 := ((decode x).val : F3)

/-- The actual one positive and three pairwise negative domain clauses. -/
def Domain (x : Trit) : Prop :=
  (x 0 || x 1 || x 2)=true ∧
  ((!x 0) || (!x 1))=true ∧
  ((!x 0) || (!x 2))=true ∧
  ((!x 1) || (!x 2))=true

def addDigit (a b : Fin 3) : Fin 3 := ⟨(a.val+b.val)%3, Nat.mod_lt _ (by decide)⟩
def mulDigit (a b : Fin 3) : Fin 3 := ⟨(a.val*b.val)%3, Nat.mod_lt _ (by decide)⟩

/-- The nine literal implications emitted after the output domain clauses. -/
def TableCNF (op : Fin 3 → Fin 3 → Fin 3) (x y z : Trit) : Prop :=
  ∀ a b : Fin 3, ((!x a) || (!y b) || z (op a b))=true

theorem domain_exact : ∀ x : Trit, Domain x ↔ x=oneHot (decode x) := by
  unfold Domain oneHot decode
  decide +kernel

theorem domain_oneHot : ∀ d : Fin 3, Domain (oneHot d) := by
  unfold Domain oneHot
  decide +kernel

theorem decode_oneHot : ∀ d : Fin 3, decode (oneHot d)=d := by
  unfold decode oneHot
  decide +kernel

theorem read_oneHot (d : Fin 3) : read (oneHot d)=(d.val : F3) := by
  simp only [read,decode_oneHot]

theorem add_digits_exact : ∀ a b c : Fin 3,
    TableCNF addDigit (oneHot a) (oneHot b) (oneHot c) ↔
      (c.val : F3)=(a.val : F3)+(b.val : F3) := by
  unfold TableCNF addDigit oneHot
  decide +kernel

theorem mul_digits_exact : ∀ a b c : Fin 3,
    TableCNF mulDigit (oneHot a) (oneHot b) (oneHot c) ↔
      (c.val : F3)=(a.val : F3)*(b.val : F3) := by
  unfold TableCNF mulDigit oneHot
  decide +kernel

theorem add_exact (x y z : Trit) (hx : Domain x) (hy : Domain y) (hz : Domain z) :
    TableCNF addDigit x y z ↔ read z=read x+read y := by
  have ex := (domain_exact x).mp hx
  have ey := (domain_exact y).mp hy
  have ez := (domain_exact z).mp hz
  conv_lhs => rw [ex,ey,ez]
  exact add_digits_exact (decode x) (decode y) (decode z)

theorem mul_exact (x y z : Trit) (hx : Domain x) (hy : Domain y) (hz : Domain z) :
    TableCNF mulDigit x y z ↔ read z=read x*read y := by
  have ex := (domain_exact x).mp hx
  have ey := (domain_exact y).mp hy
  have ez := (domain_exact z).mp hz
  conv_lhs => rw [ex,ey,ez]
  exact mul_digits_exact (decode x) (decode y) (decode z)

def encode (x : F3) : Trit := oneHot (LinearForms.scalarEquiv.symm x)

theorem encode_domain (x : F3) : Domain (encode x) := domain_oneHot _

theorem read_encode (x : F3) : read (encode x)=x := by
  unfold encode
  rw [read_oneHot,← LinearForms.scalarEquiv_apply]
  exact LinearForms.scalarEquiv.apply_symm_apply x

theorem add_extension (x y : F3) :
    Domain (encode (x+y)) ∧ TableCNF addDigit (encode x) (encode y) (encode (x+y)) := by
  refine ⟨encode_domain _,?_⟩
  rw [add_exact _ _ _ (encode_domain _) (encode_domain _) (encode_domain _)]
  simp only [read_encode]

theorem mul_extension (x y : F3) :
    Domain (encode (x*y)) ∧ TableCNF mulDigit (encode x) (encode y) (encode (x*y)) := by
  refine ⟨encode_domain _,?_⟩
  rw [mul_exact _ _ _ (encode_domain _) (encode_domain _) (encode_domain _)]
  simp only [read_encode]

#print axioms domain_exact
#print axioms add_exact
#print axioms mul_exact
#print axioms read_encode
#print axioms add_extension
#print axioms mul_extension
end
end TanukiP63.Ternary
