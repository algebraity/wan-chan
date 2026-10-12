import P_6_2.output_graph_branch_cover_verification.Case0466Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0466

def nodeCount : Nat := 136
def rootIndex : Nat := 135
def caseKey : Nat := 4313156020

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,6,6,4,6,5,5,3,5,4,4,6,8,5,5,4,6,5,5,5,7,4,4,3,5,6,6,4,6,5,5,6,8,9,9,5,7,6,6,6,8,7,7,7,9,6,6,7,9,8,8,6,8,5,5,3,5,4,4,6,8,5,5,6,8,7,7,7,9,6,6,4,6,7,7,7,9,8,8,5,7,8,8,6,8,7,7,4,6,5,5,5,7,4,4,7,9,8,8,6,8,5,5,5,7,8,8,6,8,7,7,6,8,9,9,5,7,6,6,3,5,6,6,6,8,7,7,4,6,7,7,5,7,6,6,6,8,7,7,9,11,8,8,5,7,6,6,6,8,5,5,4,6,7,7,5,7,6,6,5,7,8,8,4,6,5,5,7,9,8,8,8,10,7,7,6,8,7,7,5,7,4,4,4,6,5,5,7,9,6,6,5,7,6,6,6,8,5,5,5,7,8,8,8,10,9,9,4,6,7,7,5,7,6,6,7,9,8,8,8,10,7,7,8,10,9,9,7,9,6,6,8,10,11,11,9,11,10,10,7,9,10,10,6,8,7,7]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,20,21,22,23,18,19,16,17,24,25,26,27,30,31,28,29,12,13,14,15,10,11,8,9,32,33,34,35,38,39,36,37,52,53,54,55,50,51,48,49,56,57,58,59,62,63,60,61,44,45,46,47,42,43,40,41,64,65,66,67,70,71,68,69,84,85,86,87,82,83,80,81,88,89,90,91,94,95,92,93,76,77,78,79,74,75,72,73,96,97,98,99,102,103,100,101,116,117,118,119,114,115,112,113,120,121,122,123,126,127,124,125,108,109,110,111,106,107,104,105,128,129,130,131,134,135,132,133,148,149,150,151,146,147,144,145,152,153,154,155,158,159,156,157,140,141,142,143,138,139,136,137,160,161,162,163,166,167,164,165,180,181,182,183,178,179,176,177,184,185,186,187,190,191,188,189,172,173,174,175,170,171,168,169,192,193,194,195,198,199,196,197,212,213,214,215,210,211,208,209,216,217,218,219,222,223,220,221,204,205,206,207,202,203,200,201,224,225,226,227,230,231,228,229,244,245,246,247,242,243,240,241,248,249,250,251,254,255,252,253,236,237,238,239,234,235,232,233]
def profileRows : Array Nat := #[31,1,60,86,2,4,152,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0466
