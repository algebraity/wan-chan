import P_6_2.encoding_semantics.Polynomial

-- Literal data only; every actual F2 inverse theorem is a separate obligation.
-- Source certificate SHA256: e5ed1130a99b999c6f85529541014c50e98b949eaa94427168679fbd78166897
namespace TanukiP62.AlternatingMiddleOutput

structure RawInverse where
  evaluationSpanWord : Nat
  actualOutputWord : Nat
  inverseRows : Array Nat
  deriving Inhabited, Repr

def makeInverse (e q : Nat) (rows : List Nat) : RawInverse :=
  ⟨e,q,rows.toArray⟩

def inverseArray : Array RawInverse := #[
  makeInverse 0 168 [10,5,42,21,40,20],
  makeInverse 2047 1879 [10,5,38,25,40,20],
  makeInverse 1024 1192 [10,5,62,21,60,20],
  makeInverse 1023 855 [10,5,50,25,60,20],
  makeInverse 1 169 [10,15,42,31,40,20],
  makeInverse 2046 1878 [10,15,38,19,40,20],
  makeInverse 1025 1193 [10,15,62,31,60,20],
  makeInverse 1022 854 [10,15,50,19,60,20]
]

theorem inverseArray_size : inverseArray.size = 8 := by decide +kernel

def inverse (i : Fin 8) : RawInverse :=
  inverseArray[i.val]'(by simpa only [inverseArray_size] using i.isLt)

end TanukiP62.AlternatingMiddleOutput
