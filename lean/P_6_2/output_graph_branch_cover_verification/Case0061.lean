import P_6_2.output_graph_branch_cover_verification.Case0061Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0061

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 1654582

def weights : Array Nat := #[0,3,3,4,3,6,4,5,3,6,4,5,4,7,3,4,3,4,4,3,4,5,7,6,6,7,5,4,5,6,6,5,3,4,4,3,4,5,7,6,6,7,5,4,5,6,6,5,4,3,7,4,7,6,8,5,7,6,8,5,8,7,7,4,3,4,6,5,6,7,7,6,6,7,7,6,7,8,6,5,4,7,5,6,5,8,8,9,7,10,6,7,6,9,7,8,6,5,7,4,7,6,10,7,9,8,8,5,8,7,9,6,5,6,8,7,8,9,9,8,8,9,9,8,9,10,8,7,4,5,5,8,5,6,4,7,5,6,4,7,8,9,5,8,7,6,6,7,6,5,7,8,8,7,5,6,9,8,8,9,7,6,6,7,6,5,7,8,8,7,5,6,9,8,8,9,8,5,9,8,9,6,8,7,9,6,8,7,12,9,9,8,5,4,6,7,6,5,5,6,6,5,5,6,9,8,6,7,6,7,5,8,5,6,6,9,7,8,4,7,8,9,7,10,8,5,7,6,7,4,8,7,9,6,6,5,10,7,9,8,7,6,8,9,8,7,7,8,8,7,7,8,11,10,8,9]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,10,11,8,9,14,15,12,13,16,17,18,19,20,21,22,23,26,27,24,25,30,31,28,29,33,32,35,34,37,36,39,38,43,42,41,40,47,46,45,44,49,48,51,50,53,52,55,54,59,58,57,56,63,62,61,60,128,129,130,131,132,133,134,135,138,139,136,137,142,143,140,141,144,145,146,147,148,149,150,151,154,155,152,153,158,159,156,157,161,160,163,162,165,164,167,166,171,170,169,168,175,174,173,172,177,176,179,178,181,180,183,182,187,186,185,184,191,190,189,188,64,65,66,67,68,69,70,71,74,75,72,73,78,79,76,77,80,81,82,83,84,85,86,87,90,91,88,89,94,95,92,93,97,96,99,98,101,100,103,102,107,106,105,104,111,110,109,108,113,112,115,114,117,116,119,118,123,122,121,120,127,126,125,124,192,193,194,195,196,197,198,199,202,203,200,201,206,207,204,205,208,209,210,211,212,213,214,215,218,219,216,217,222,223,220,221,225,224,227,226,229,228,231,230,235,234,233,232,239,238,237,236,241,240,243,242,245,244,247,246,251,250,249,248,255,254,253,252]
def profileRows : Array Nat := #[107,76,177,1,62,2,4,8,16,32,192,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 11 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 8 then (if b < 6 then rowBlock00005 else (if b < 7 then rowBlock00006 else rowBlock00007)) else (if b < 9 then rowBlock00008 else (if b < 10 then rowBlock00009 else rowBlock00010)))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0061
