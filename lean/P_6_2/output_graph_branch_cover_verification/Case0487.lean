import P_6_2.output_graph_branch_cover_verification.Case0487Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0487

def nodeCount : Nat := 132
def rootIndex : Nat := 131
def caseKey : Nat := 4313407924

def weights : Array Nat := #[0,2,3,3,3,5,4,4,3,5,4,4,4,6,7,7,3,5,4,4,6,8,5,5,6,8,5,5,7,9,8,8,3,5,6,6,4,6,5,5,6,8,7,7,5,7,8,8,4,6,5,5,5,7,4,4,7,9,6,6,6,8,7,7,3,5,6,6,6,8,7,7,4,6,5,5,5,7,8,8,4,6,5,5,7,9,6,6,5,7,4,4,6,8,7,7,6,8,9,9,7,9,8,8,7,9,8,8,6,8,9,9,5,7,6,6,6,8,5,5,6,8,5,5,5,7,6,6,4,6,5,5,5,7,4,4,5,7,4,4,4,6,5,5,5,7,8,8,6,8,7,7,6,8,7,7,5,7,8,8,7,9,8,8,6,8,5,5,8,10,7,7,5,7,6,6,6,8,9,9,5,7,6,6,7,9,8,8,4,6,7,7,5,7,6,6,6,8,5,5,8,10,7,7,7,9,8,8,4,6,7,7,5,7,6,6,7,9,8,8,6,8,9,9,8,10,9,9,7,9,6,6,11,13,10,10,8,10,9,9,5,7,8,8,4,6,5,5,8,10,9,9,5,7,8,8]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,10,11,8,9,12,13,14,15,64,65,66,67,70,71,68,69,74,75,72,73,76,77,78,79,100,101,102,103,98,99,96,97,110,111,108,109,104,105,106,107,36,37,38,39,34,35,32,33,46,47,44,45,40,41,42,43,128,129,130,131,134,135,132,133,138,139,136,137,140,141,142,143,192,193,194,195,198,199,196,197,202,203,200,201,204,205,206,207,228,229,230,231,226,227,224,225,238,239,236,237,232,233,234,235,164,165,166,167,162,163,160,161,174,175,172,173,168,169,170,171,16,17,18,19,22,23,20,21,26,27,24,25,28,29,30,31,80,81,82,83,86,87,84,85,90,91,88,89,92,93,94,95,116,117,118,119,114,115,112,113,126,127,124,125,120,121,122,123,52,53,54,55,50,51,48,49,62,63,60,61,56,57,58,59,144,145,146,147,150,151,148,149,154,155,152,153,156,157,158,159,208,209,210,211,214,215,212,213,218,219,216,217,220,221,222,223,244,245,246,247,242,243,240,241,254,255,252,253,248,249,250,251,180,181,182,183,178,179,176,177,190,191,188,189,184,185,186,187]
def profileRows : Array Nat := #[47,1,52,94,2,4,152,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0487
