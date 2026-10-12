import P_6_2.output_graph_branch_cover_verification.Case0032Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0032

def nodeCount : Nat := 459
def rootIndex : Nat := 458
def caseKey : Nat := 996158

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,6,4,5,4,5,3,6,3,6,4,5,4,5,3,6,4,7,3,4,7,8,4,7,3,4,4,7,4,7,7,8,6,7,5,8,5,8,6,7,6,7,5,8,5,8,6,7,7,8,4,7,8,11,7,8,3,4,6,5,6,5,7,8,6,7,7,6,7,6,6,7,6,7,7,6,7,6,6,7,7,8,6,5,10,9,7,8,4,3,5,6,5,6,8,7,7,6,6,7,6,7,7,6,7,6,6,7,6,7,7,6,8,7,5,6,9,10,8,7,3,4,6,5,6,5,7,8,6,7,7,6,7,6,6,7,6,7,7,6,7,6,6,7,7,8,6,5,10,9,7,8,4,3,5,6,5,6,8,7,7,6,6,7,6,7,7,6,7,6,6,7,6,7,7,6,8,7,5,6,9,10,8,7,4,3,7,4,7,4,8,7,7,6,8,5,8,5,7,6,7,6,8,5,8,5,7,6,8,7,7,4,11,8,8,7,7,4,8,7,8,7,11,8,10,7,9,8,9,8,10,7,10,7,9,8,9,8,10,7,11,8,8,7,12,11,11,8]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,18,19,16,17,22,23,20,21,26,27,24,25,30,31,28,29,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,50,51,48,49,54,55,52,53,58,59,56,57,62,63,60,61,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,82,83,80,81,86,87,84,85,90,91,88,89,94,95,92,93,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,114,115,112,113,118,119,116,117,122,123,120,121,126,127,124,125,129,128,131,130,133,132,135,134,137,136,139,138,141,140,143,142,147,146,145,144,151,150,149,148,155,154,153,152,159,158,157,156,161,160,163,162,165,164,167,166,169,168,171,170,173,172,175,174,179,178,177,176,183,182,181,180,187,186,185,184,191,190,189,188,193,192,195,194,197,196,199,198,201,200,203,202,205,204,207,206,211,210,209,208,215,214,213,212,219,218,217,216,223,222,221,220,225,224,227,226,229,228,231,230,233,232,235,234,237,236,239,238,243,242,241,240,247,246,245,244,251,250,249,248,255,254,253,252]
def profileRows : Array Nat := #[183,193,1,26,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0032
