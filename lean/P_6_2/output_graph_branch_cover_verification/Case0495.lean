import P_6_2.output_graph_branch_cover_verification.Case0495Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0495

def nodeCount : Nat := 543
def rootIndex : Nat := 542
def caseKey : Nat := 4313420628

def weights : Array Nat := #[0,2,3,5,3,3,6,6,3,5,4,6,4,4,5,5,3,5,4,6,4,4,5,5,6,8,5,7,5,5,4,4,3,5,4,6,6,6,7,7,4,6,7,9,5,5,8,8,6,8,5,7,7,7,6,6,7,9,8,10,6,6,7,7,3,5,6,8,4,4,7,7,4,6,5,7,7,7,8,8,6,8,7,9,5,5,6,6,7,9,6,8,8,8,7,7,4,6,5,7,5,5,6,6,3,5,6,8,6,6,9,9,7,9,6,8,6,6,5,5,6,8,7,9,7,7,8,8,4,4,5,5,5,7,6,8,7,7,6,6,6,8,5,7,7,7,6,6,6,8,5,7,10,10,7,7,7,9,4,6,5,5,4,4,6,8,5,7,6,6,7,7,5,7,6,8,8,8,5,5,7,9,4,6,9,9,8,8,6,8,5,7,5,5,6,6,4,6,5,7,6,6,5,5,7,9,6,8,8,8,7,7,5,7,4,6,9,9,6,6,8,10,5,7,8,8,7,7,7,9,6,8,7,7,8,8,8,10,9,11,11,11,8,8,8,10,5,7,10,10,9,9,9,11,8,10]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,22,23,20,21,18,19,16,17,30,31,28,29,26,27,24,25,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,86,87,84,85,82,83,80,81,94,95,92,93,90,91,88,89,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,150,151,148,149,146,147,144,145,158,159,156,157,154,155,152,153,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,214,215,212,213,210,211,208,209,222,223,220,221,218,219,216,217,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,54,55,52,53,50,51,48,49,62,63,60,61,58,59,56,57,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,118,119,116,117,114,115,112,113,126,127,124,125,122,123,120,121,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,182,183,180,181,178,179,176,177,190,191,188,189,186,187,184,185,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,246,247,244,245,242,243,240,241,254,255,252,253,250,251,248,249]
def profileRows : Array Nat := #[53,1,50,90,2,156,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0495
