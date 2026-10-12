import P_6_2.output_graph_branch_cover_verification.Case0512Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0512

def nodeCount : Nat := 207
def rootIndex : Nat := 206
def caseKey : Nat := 4313670036

def weights : Array Nat := #[0,2,3,5,3,3,4,4,3,5,4,6,6,6,5,5,3,5,6,8,4,4,5,5,4,6,5,7,5,5,4,4,3,5,4,6,6,6,5,5,4,6,7,9,7,7,8,8,6,8,7,9,7,7,6,6,5,7,8,10,6,6,7,7,4,4,7,7,5,7,6,8,5,5,6,6,6,8,5,7,7,7,10,10,6,8,7,9,6,6,7,7,5,7,4,6,5,5,6,6,6,8,5,7,4,4,7,7,5,7,6,8,8,8,9,9,7,9,6,8,5,5,8,8,4,6,5,7,4,6,5,7,7,7,6,6,5,7,4,6,8,8,5,5,7,9,8,10,8,8,7,7,6,8,5,7,7,7,4,4,5,7,4,6,8,8,5,5,4,6,5,7,7,7,6,6,8,10,7,9,9,9,6,6,5,7,6,8,6,6,5,5,4,4,5,5,5,7,4,6,7,7,6,6,8,10,5,7,7,7,8,8,6,8,5,7,8,8,7,7,7,9,4,6,7,7,6,6,8,10,5,7,8,8,9,9,9,11,8,10,10,10,9,9,9,11,6,8,9,9,10,10,8,10,7,9]
def originalPoints : Array Nat := #[0,1,16,17,48,49,32,33,64,65,80,81,112,113,96,97,98,99,114,115,82,83,66,67,34,35,50,51,18,19,2,3,128,129,144,145,176,177,160,161,192,193,208,209,240,241,224,225,226,227,242,243,210,211,194,195,162,163,178,179,146,147,130,131,4,5,20,21,52,53,36,37,68,69,84,85,116,117,100,101,102,103,118,119,86,87,70,71,38,39,54,55,22,23,6,7,132,133,148,149,180,181,164,165,196,197,212,213,244,245,228,229,230,231,246,247,214,215,198,199,166,167,182,183,150,151,134,135,8,9,24,25,56,57,40,41,72,73,88,89,120,121,104,105,106,107,122,123,90,91,74,75,42,43,58,59,26,27,10,11,136,137,152,153,184,185,168,169,200,201,216,217,248,249,232,233,234,235,250,251,218,219,202,203,170,171,186,187,154,155,138,139,12,13,28,29,60,61,44,45,76,77,92,93,124,125,108,109,110,111,126,127,94,95,78,79,46,47,62,63,30,31,14,15,140,141,156,157,188,189,172,173,204,205,220,221,252,253,236,237,238,239,254,255,222,223,206,207,174,175,190,191,158,159,142,143]
def profileRows : Array Nat := #[39,1,58,78,2,140,4,8,240,16,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0512
