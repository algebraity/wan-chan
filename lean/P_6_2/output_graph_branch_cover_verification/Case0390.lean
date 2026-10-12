import P_6_2.output_graph_branch_cover_verification.Case0390Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0390

def nodeCount : Nat := 207
def rootIndex : Nat := 206
def caseKey : Nat := 4298991892

def weights : Array Nat := #[0,2,3,5,3,3,4,4,3,5,4,6,6,6,5,5,3,3,6,6,4,6,5,7,4,4,5,5,5,7,4,6,4,4,5,5,5,7,4,6,7,7,6,6,8,10,5,7,5,7,6,8,8,8,7,7,6,8,5,7,9,9,6,6,4,4,7,7,5,7,6,8,5,5,6,6,6,8,5,7,5,7,8,10,8,8,9,9,4,6,5,7,7,7,6,6,4,6,5,7,7,7,6,6,5,7,4,6,8,8,5,5,7,7,8,8,8,10,7,9,6,6,5,5,7,9,4,6,4,6,5,7,7,7,6,6,5,7,4,6,8,8,5,5,7,7,8,8,8,10,7,9,6,6,5,5,7,9,4,6,4,4,7,7,5,7,6,8,5,5,6,6,6,8,5,7,5,7,8,10,8,8,9,9,4,6,5,7,7,7,6,6,4,4,5,5,5,7,4,6,7,7,6,6,8,10,5,7,5,7,6,8,8,8,7,7,6,8,5,7,9,9,6,6,4,6,7,9,7,7,8,8,7,9,8,10,10,10,9,9,7,7,10,10,8,10,9,11,8,8,9,9,9,11,8,10]
def originalPoints : Array Nat := #[0,1,16,17,48,49,32,33,64,65,80,81,112,113,96,97,192,193,208,209,240,241,224,225,128,129,144,145,176,177,160,161,2,3,18,19,50,51,34,35,66,67,82,83,114,115,98,99,194,195,210,211,242,243,226,227,130,131,146,147,178,179,162,163,4,5,20,21,52,53,36,37,68,69,84,85,116,117,100,101,196,197,212,213,244,245,228,229,132,133,148,149,180,181,164,165,6,7,22,23,54,55,38,39,70,71,86,87,118,119,102,103,198,199,214,215,246,247,230,231,134,135,150,151,182,183,166,167,8,9,24,25,56,57,40,41,72,73,88,89,120,121,104,105,200,201,216,217,248,249,232,233,136,137,152,153,184,185,168,169,10,11,26,27,58,59,42,43,74,75,90,91,122,123,106,107,202,203,218,219,250,251,234,235,138,139,154,155,186,187,170,171,12,13,28,29,60,61,44,45,76,77,92,93,124,125,108,109,204,205,220,221,252,253,236,237,140,141,156,157,188,189,172,173,14,15,30,31,62,63,46,47,78,79,94,95,126,127,110,111,206,207,222,223,254,255,238,239,142,143,158,159,190,191,174,175]
def profileRows : Array Nat := #[167,1,58,204,14,2,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0390
