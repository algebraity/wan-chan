import P_6_2.output_graph_branch_cover_verification.Case0043Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0043

def nodeCount : Nat := 459
def rootIndex : Nat := 458
def caseKey : Nat := 1514302

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,6,5,4,3,5,6,3,6,4,5,4,5,3,6,4,5,5,4,7,6,6,7,3,4,4,7,4,7,7,8,6,5,7,8,5,6,8,7,6,7,5,8,5,8,6,7,7,6,6,7,8,9,9,8,3,4,6,5,6,5,7,8,6,5,9,6,7,4,8,7,6,7,7,6,7,6,6,7,7,6,8,5,10,7,9,8,4,3,5,6,5,6,8,7,7,4,8,7,6,5,9,6,7,6,6,7,6,7,7,6,8,5,7,6,9,8,10,7,3,6,4,5,6,7,5,8,6,7,7,6,7,6,6,7,4,7,7,8,5,6,6,9,5,6,8,7,8,7,9,10,4,5,3,6,5,8,6,7,7,6,6,7,6,7,7,6,5,6,6,9,4,7,7,8,6,5,7,8,7,8,10,9,4,5,5,4,7,6,6,7,7,6,8,5,8,5,7,6,5,6,8,7,6,5,7,8,6,5,9,6,9,6,10,9,7,6,6,7,8,9,9,8,10,7,9,8,9,8,10,7,8,7,9,10,7,8,10,9,9,6,10,9,10,9,13,10]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,9,8,11,10,13,12,15,14,16,17,18,19,20,21,22,23,25,24,27,26,29,28,31,30,32,33,34,35,36,37,38,39,41,40,43,42,45,44,47,46,48,49,50,51,52,53,54,55,57,56,59,58,61,60,63,62,64,65,66,67,68,69,70,71,73,72,75,74,77,76,79,78,80,81,82,83,84,85,86,87,89,88,91,90,93,92,95,94,96,97,98,99,100,101,102,103,105,104,107,106,109,108,111,110,112,113,114,115,116,117,118,119,121,120,123,122,125,124,127,126,128,129,130,131,132,133,134,135,137,136,139,138,141,140,143,142,144,145,146,147,148,149,150,151,153,152,155,154,157,156,159,158,160,161,162,163,164,165,166,167,169,168,171,170,173,172,175,174,176,177,178,179,180,181,182,183,185,184,187,186,189,188,191,190,192,193,194,195,196,197,198,199,201,200,203,202,205,204,207,206,208,209,210,211,212,213,214,215,217,216,219,218,221,220,223,222,224,225,226,227,228,229,230,231,233,232,235,234,237,236,239,238,240,241,242,243,244,245,246,247,249,248,251,250,253,252,255,254]
def profileRows : Array Nat := #[47,73,1,146,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 8 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else rowBlock00007))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0043
