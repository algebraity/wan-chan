import P_6_2.output_quotient_tail_support.Metadata

-- Literal finite mask data; field/coding theorems are separate obligations.
-- Source distinct certificate SHA256: 6f09269cd558f7861ae9c28eecfd756c50b84f3859c266b3be45697e643eda64
namespace TanukiP62.DistinctOutputProfile

def savedLowerArray : Array Nat := #[2,3,3,4,4,4,4,5,5,5,5,5,5,5,5,4,5,5,5,4,5,5,5,4,5,5,5,5,4,5,5,5,4,4,5,4,5,4,5,4,4,5,5,3,5,5,5,4,4,5,5,3,5,5,5,4,5,5,4,5,4,5,4,4,5,4,5,4,5,5,4,4,2,5,5,5,4,5,5,4,4,4,4,6,4,5,5,3,5,5,5,3,5,5,5,5,4,5,4,5,5,3,5,3,5,5,4,5,4,4,5,5,4,5,4,3,5,4,5,5,4,4,5,5,5,5,3,3,5,5,5,4,5,5,4,4,5,4,5,5,3,5,4,5,5,2,4,4,5,5,5,5,5,4,4,5,3,5,5,5,4,4,5,5,4,4,5,5,5,2,4,5,5,5,5,5,3,4,5,5,4,4,5,5,3,4,5,4,5,5,4,4,5,5,4,5,3,4,5,4,5,4,5,3,5,5,5,5,3,5,5,5,5,4,4,5,5,4,2,4,5,5,5,5,4,5,4,5,3,5,4,5,3,5,4,4,5,4,5,5,4,5,4,5,4,5,4,5,5,5,5,5,5,4,2]
def weightTwoArray : Array Nat := #[1,73,146,170,219,255]
def weightAtMostThreeArray : Array Nat := #[1,2,3,44,52,73,88,92,102,104,116,127,128,141,146,157,170,177,185,197,204,209,219,229,233,255]
def isolatedArray : Array Nat := #[1,170,255]
def uniqueLineArray : Array Nat := #[73,146,219]

def basisArray : Array (Array Nat) := #[#[73,146,1,170],#[73,146,1,255],#[73,146,170,255]]
def spanArray : Array (Array Nat) := #[#[0,1,56,57,72,73,112,113,146,147,170,171,218,219,226,227],#[0,1,36,37,72,73,108,109,146,147,182,183,218,219,254,255],#[0,28,36,56,73,85,109,113,142,146,170,182,199,219,227,255]]

theorem savedLowerArray_size : savedLowerArray.size = 255 := by decide +kernel
theorem spanArray_size : spanArray.size = 3 := by decide +kernel
def savedLower (i : Fin 255) : Nat := savedLowerArray[i.val]'(by simpa only [savedLowerArray_size] using i.isLt)
def span (i : Fin 3) : Array Nat := spanArray[i.val]'(by simpa only [spanArray_size] using i.isLt)

end TanukiP62.DistinctOutputProfile
