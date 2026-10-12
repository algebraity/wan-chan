import P_6_2.output_graph_branch_cover_verification.Case0285Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0285

def nodeCount : Nat := 203
def rootIndex : Nat := 202
def caseKey : Nat := 4296486292

def weights : Array Nat := #[0,2,3,5,3,3,4,4,3,5,4,6,4,4,7,7,3,3,6,6,4,6,5,7,6,6,7,7,5,7,8,10,3,5,4,6,6,6,5,5,6,8,5,7,7,7,8,8,4,4,5,5,5,7,4,6,7,7,6,6,6,8,7,9,3,5,6,8,6,6,7,7,6,8,7,9,7,7,10,10,4,4,7,7,5,7,6,8,7,7,8,8,6,8,9,11,4,6,5,7,7,7,6,6,7,9,6,8,8,8,9,9,7,7,8,8,8,10,7,9,10,10,9,9,9,11,10,12,4,4,5,5,5,7,4,6,5,5,4,4,4,6,5,7,5,7,6,8,8,8,7,7,6,8,5,7,7,7,8,8,5,5,8,8,6,8,7,9,6,6,7,7,5,7,8,10,4,6,7,9,7,7,8,8,5,7,6,8,6,6,9,9,5,5,6,6,6,8,5,7,6,6,5,5,5,7,6,8,4,6,5,7,7,7,6,6,5,7,4,6,6,6,7,7,4,4,7,7,5,7,6,8,5,5,6,6,4,6,7,9,5,7,8,10,8,8,9,9,6,8,7,9,7,7,10,10]
def originalPoints : Array Nat := #[0,1,4,5,12,13,8,9,22,23,18,19,26,27,30,31,32,33,36,37,44,45,40,41,54,55,50,51,58,59,62,63,64,65,68,69,76,77,72,73,86,87,82,83,90,91,94,95,96,97,100,101,108,109,104,105,118,119,114,115,122,123,126,127,128,129,132,133,140,141,136,137,150,151,146,147,154,155,158,159,160,161,164,165,172,173,168,169,182,183,178,179,186,187,190,191,192,193,196,197,204,205,200,201,214,215,210,211,218,219,222,223,224,225,228,229,236,237,232,233,246,247,242,243,250,251,254,255,2,3,6,7,14,15,10,11,20,21,16,17,24,25,28,29,34,35,38,39,46,47,42,43,52,53,48,49,56,57,60,61,66,67,70,71,78,79,74,75,84,85,80,81,88,89,92,93,98,99,102,103,110,111,106,107,116,117,112,113,120,121,124,125,130,131,134,135,142,143,138,139,148,149,144,145,152,153,156,157,162,163,166,167,174,175,170,171,180,181,176,177,184,185,188,189,194,195,198,199,206,207,202,203,212,213,208,209,216,217,220,221,226,227,230,231,238,239,234,235,244,245,240,241,248,249,252,253]
def profileRows : Array Nat := #[59,1,78,146,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0285
