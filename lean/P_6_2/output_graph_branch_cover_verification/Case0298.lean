import P_6_2.output_graph_branch_cover_verification.Case0298Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0298

def nodeCount : Nat := 132
def rootIndex : Nat := 131
def caseKey : Nat := 4296501652

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,4,4,5,7,5,5,4,6,5,5,4,6,4,4,5,7,4,4,5,7,5,5,4,6,7,7,6,8,6,6,7,9,4,6,7,7,7,9,8,8,5,7,6,6,6,8,9,9,4,4,5,7,7,7,6,8,5,5,4,6,6,6,7,9,4,6,7,7,5,7,6,6,7,9,8,8,6,8,9,9,4,6,7,7,5,7,6,6,5,7,6,6,4,6,7,7,4,4,5,7,7,7,6,8,7,7,6,8,8,8,9,11,4,6,7,7,5,7,6,6,5,7,6,6,4,6,7,7,4,4,5,7,7,7,6,8,7,7,6,8,8,8,9,11,4,4,5,7,7,7,6,8,5,5,4,6,6,6,7,9,4,6,7,7,5,7,6,6,7,9,8,8,6,8,9,9,4,4,5,7,5,5,4,6,7,7,6,8,6,6,7,9,4,6,7,7,7,9,8,8,5,7,6,6,6,8,9,9,4,6,7,7,7,9,8,8,7,9,8,8,8,10,11,11,8,8,9,11,9,9,8,10,9,9,8,10,8,8,9,11]
def originalPoints : Array Nat := #[0,1,32,33,64,65,96,97,128,129,160,161,192,193,224,225,2,3,34,35,66,67,98,99,130,131,162,163,194,195,226,227,4,5,36,37,68,69,100,101,132,133,164,165,196,197,228,229,6,7,38,39,70,71,102,103,134,135,166,167,198,199,230,231,8,9,40,41,72,73,104,105,136,137,168,169,200,201,232,233,10,11,42,43,74,75,106,107,138,139,170,171,202,203,234,235,12,13,44,45,76,77,108,109,140,141,172,173,204,205,236,237,14,15,46,47,78,79,110,111,142,143,174,175,206,207,238,239,16,17,48,49,80,81,112,113,144,145,176,177,208,209,240,241,18,19,50,51,82,83,114,115,146,147,178,179,210,211,242,243,20,21,52,53,84,85,116,117,148,149,180,181,212,213,244,245,22,23,54,55,86,87,118,119,150,151,182,183,214,215,246,247,24,25,56,57,88,89,120,121,152,153,184,185,216,217,248,249,26,27,58,59,90,91,122,123,154,155,186,187,218,219,250,251,28,29,60,61,92,93,124,125,156,157,188,189,220,221,252,253,30,31,62,63,94,95,126,127,158,159,190,191,222,223,254,255]
def profileRows : Array Nat := #[47,1,86,154,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0298
