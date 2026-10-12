import P_6_2.output_graph_branch_cover_verification.Case0037Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0037

def nodeCount : Nat := 459
def rootIndex : Nat := 458
def caseKey : Nat := 997270

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,6,5,4,3,5,6,3,6,4,5,6,7,5,8,4,5,5,4,5,4,4,5,3,4,6,5,6,5,7,8,6,5,9,6,7,4,8,7,6,7,7,6,9,8,8,9,7,6,8,5,8,5,7,6,3,6,4,5,6,7,5,8,6,7,7,6,7,6,6,7,6,9,5,6,9,10,6,9,7,8,6,5,8,7,5,6,4,5,5,4,7,6,6,7,7,6,8,5,8,5,7,6,7,8,6,5,10,9,7,8,8,7,7,4,9,6,6,5,3,6,4,5,6,7,5,8,6,7,7,6,7,6,6,7,6,9,5,6,9,10,6,9,7,8,6,5,8,7,5,6,4,5,5,4,7,6,6,7,7,6,8,5,8,5,7,6,7,8,6,5,10,9,7,8,8,7,7,4,9,6,6,5,4,7,7,8,7,8,8,11,7,8,10,9,8,7,9,10,7,10,8,9,10,11,9,12,8,9,9,8,9,8,8,9,3,4,6,5,6,5,7,8,6,5,9,6,7,4,8,7,6,7,7,6,9,8,8,9,7,6,8,5,8,5,7,6]
def originalPoints : Array Nat := #[0,2,4,6,8,10,12,14,18,16,22,20,26,24,30,28,21,23,17,19,29,31,25,27,7,5,3,1,15,13,11,9,32,34,36,38,40,42,44,46,50,48,54,52,58,56,62,60,53,55,49,51,61,63,57,59,39,37,35,33,47,45,43,41,64,66,68,70,72,74,76,78,82,80,86,84,90,88,94,92,85,87,81,83,93,95,89,91,71,69,67,65,79,77,75,73,96,98,100,102,104,106,108,110,114,112,118,116,122,120,126,124,117,119,113,115,125,127,121,123,103,101,99,97,111,109,107,105,160,162,164,166,168,170,172,174,178,176,182,180,186,184,190,188,181,183,177,179,189,191,185,187,167,165,163,161,175,173,171,169,128,130,132,134,136,138,140,142,146,144,150,148,154,152,158,156,149,151,145,147,157,159,153,155,135,133,131,129,143,141,139,137,224,226,228,230,232,234,236,238,242,240,246,244,250,248,254,252,245,247,241,243,253,255,249,251,231,229,227,225,239,237,235,233,192,194,196,198,200,202,204,206,210,208,214,212,218,216,222,220,213,215,209,211,221,223,217,219,199,197,195,193,207,205,203,201]
def profileRows : Array Nat := #[179,197,25,1,30,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0037
