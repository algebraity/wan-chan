import P_6_2.output_graph_branch_cover_verification.Case0054Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0054

def nodeCount : Nat := 175
def rootIndex : Nat := 174
def caseKey : Nat := 1534750

def weights : Array Nat := #[0,3,3,4,3,4,4,3,3,6,4,5,6,7,5,4,3,4,6,5,4,7,5,6,4,5,5,4,5,8,4,5,3,4,4,7,6,5,5,6,6,7,5,8,9,8,6,7,6,5,7,8,7,8,6,9,7,6,6,7,8,9,5,8,3,4,6,5,6,5,7,4,6,7,7,6,9,8,8,5,6,5,9,6,7,8,8,7,7,6,8,5,8,9,7,6,4,3,5,6,7,4,6,5,7,6,6,7,10,7,7,6,7,4,8,7,8,7,7,8,8,5,7,6,9,8,6,7,3,6,6,7,6,7,7,6,4,7,5,6,7,8,6,5,6,7,9,8,7,10,8,9,5,6,6,5,6,9,5,6,4,5,5,8,7,6,6,7,5,6,4,7,8,7,5,6,7,6,8,9,8,9,7,10,6,5,5,6,7,8,4,7,4,5,7,6,7,6,8,5,5,6,6,5,8,7,7,4,7,6,10,7,8,9,9,8,6,5,7,4,7,8,6,5,7,6,8,9,10,7,9,8,8,7,7,8,11,8,8,7,10,7,11,10,11,10,10,11,9,6,8,7,10,9,7,8]
def originalPoints : Array Nat := #[0,1,2,3,5,4,7,6,10,11,8,9,15,14,13,12,25,24,27,26,28,29,30,31,19,18,17,16,22,23,20,21,32,33,34,35,37,36,39,38,42,43,40,41,47,46,45,44,57,56,59,58,60,61,62,63,51,50,49,48,54,55,52,53,64,65,66,67,69,68,71,70,74,75,72,73,79,78,77,76,89,88,91,90,92,93,94,95,83,82,81,80,86,87,84,85,96,97,98,99,101,100,103,102,106,107,104,105,111,110,109,108,121,120,123,122,124,125,126,127,115,114,113,112,118,119,116,117,128,129,130,131,133,132,135,134,138,139,136,137,143,142,141,140,153,152,155,154,156,157,158,159,147,146,145,144,150,151,148,149,160,161,162,163,165,164,167,166,170,171,168,169,175,174,173,172,185,184,187,186,188,189,190,191,179,178,177,176,182,183,180,181,192,193,194,195,197,196,199,198,202,203,200,201,207,206,205,204,217,216,219,218,220,221,222,223,211,210,209,208,214,215,212,213,224,225,226,227,229,228,231,230,234,235,232,233,239,238,237,236,249,248,251,250,252,253,254,255,243,242,241,240,246,247,244,245]
def profileRows : Array Nat := #[47,85,1,152,30,2,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0054
