import P_6_2.output_graph_branch_cover_verification.Case0569Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0569

def nodeCount : Nat := 107
def rootIndex : Nat := 106
def caseKey : Nat := 4634805204

def weights : Array Nat := #[0,2,3,5,3,3,4,4,3,3,6,6,4,6,5,7,3,5,6,8,4,4,5,5,4,4,7,7,3,5,4,6,3,5,4,6,4,4,7,7,6,6,7,7,5,7,8,10,6,8,7,9,5,5,8,8,7,7,8,8,4,6,7,9,3,5,4,6,4,4,7,7,6,6,7,7,5,7,8,10,6,8,7,9,5,5,8,8,7,7,8,8,4,6,7,9,4,6,7,9,7,7,8,8,7,7,10,10,8,10,9,11,7,9,10,12,8,8,9,9,8,8,11,11,7,9,8,10,4,6,5,7,7,7,6,6,5,5,6,6,6,8,5,7,5,7,6,8,6,6,5,5,8,8,9,9,7,9,6,8,5,7,4,6,6,6,7,7,6,6,5,5,5,7,6,8,6,8,5,7,5,5,6,6,9,9,8,8,6,8,7,9,5,7,4,6,6,6,7,7,6,6,5,5,5,7,6,8,6,8,5,7,5,5,6,6,9,9,8,8,6,8,7,9,4,6,5,7,7,7,6,6,5,5,6,6,6,8,5,7,5,7,6,8,6,6,5,5,8,8,9,9,7,9,6,8]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,8,9,10,11,14,15,12,13,20,21,22,23,18,19,16,17,28,29,30,31,26,27,24,25,34,35,32,33,36,37,38,39,42,43,40,41,44,45,46,47,54,55,52,53,48,49,50,51,62,63,60,61,56,57,58,59,194,195,192,193,196,197,198,199,202,203,200,201,204,205,206,207,214,215,212,213,208,209,210,211,222,223,220,221,216,217,218,219,224,225,226,227,230,231,228,229,232,233,234,235,238,239,236,237,244,245,246,247,242,243,240,241,252,253,254,255,250,251,248,249,64,65,66,67,70,71,68,69,72,73,74,75,78,79,76,77,84,85,86,87,82,83,80,81,92,93,94,95,90,91,88,89,98,99,96,97,100,101,102,103,106,107,104,105,108,109,110,111,118,119,116,117,112,113,114,115,126,127,124,125,120,121,122,123,130,131,128,129,132,133,134,135,138,139,136,137,140,141,142,143,150,151,148,149,144,145,146,147,158,159,156,157,152,153,154,155,160,161,162,163,166,167,164,165,168,169,170,171,174,175,172,173,180,181,182,183,178,179,176,177,188,189,190,191,186,187,184,185]
def profileRows : Array Nat := #[29,1,118,182,2,4,216,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else #[]

def getRow (i : Nat) : RawCachedBranchRow :=
  (rowBlock (i / 64)).getD (i % 64) default

def getNode (i : Nat) : RawBranchNode := (getRow i).node
def getSpanIndex (i : Nat) : Nat := (getRow i).spanIndex
def getStabilizerMask (i : Nat) : Nat := (getRow i).stabilizerMask
def getTransitionRefs (i : Nat) : Array Nat := (getRow i).transitionRefs
def getDescriptorRef (i : Nat) : Nat := (getRow i).descriptorRef
def getWeight (i : Nat) : Nat := weights.getD i 0
def getOriginalPoint (i : Nat) : Nat := originalPoints.getD i 0
def getProfileRow (i : Nat) : Nat := profileRows.getD i 0

end TanukiP62.OutputGraphBranchCover.Case0569
