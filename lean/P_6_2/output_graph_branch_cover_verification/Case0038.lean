import P_6_2.output_graph_branch_cover_verification.Case0038Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0038

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 1009558

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,4,6,5,4,7,7,8,4,5,5,4,3,6,4,5,3,4,6,5,6,5,9,6,6,7,7,6,7,6,8,5,6,5,9,6,7,8,10,9,7,6,8,5,6,7,7,6,3,6,4,5,6,7,7,6,6,9,5,6,7,8,6,5,6,7,7,6,7,10,8,9,7,8,6,5,6,9,5,6,4,5,5,4,7,6,8,5,7,8,6,5,8,7,7,4,7,6,8,5,8,9,9,8,8,7,7,4,7,8,6,5,3,6,4,5,6,7,7,6,6,9,5,6,7,8,6,5,6,7,7,6,7,10,8,9,7,8,6,5,6,9,5,6,4,5,5,4,7,6,8,5,7,8,6,5,8,7,7,4,7,6,8,5,8,9,9,8,8,7,7,4,7,8,6,5,4,7,7,8,7,8,10,9,7,10,8,9,8,9,9,8,7,8,10,9,8,11,11,12,8,9,9,8,7,10,8,9,3,4,6,5,6,5,9,6,6,7,7,6,7,6,8,5,6,5,9,6,7,8,10,9,7,6,8,5,6,7,7,6]
def originalPoints : Array Nat := #[0,2,4,6,10,8,14,12,13,15,9,11,7,5,3,1,19,17,23,21,25,27,29,31,30,28,26,24,20,22,16,18,32,34,36,38,42,40,46,44,45,47,41,43,39,37,35,33,51,49,55,53,57,59,61,63,62,60,58,56,52,54,48,50,64,66,68,70,74,72,78,76,77,79,73,75,71,69,67,65,83,81,87,85,89,91,93,95,94,92,90,88,84,86,80,82,96,98,100,102,106,104,110,108,109,111,105,107,103,101,99,97,115,113,119,117,121,123,125,127,126,124,122,120,116,118,112,114,160,162,164,166,170,168,174,172,173,175,169,171,167,165,163,161,179,177,183,181,185,187,189,191,190,188,186,184,180,182,176,178,128,130,132,134,138,136,142,140,141,143,137,139,135,133,131,129,147,145,151,149,153,155,157,159,158,156,154,152,148,150,144,146,224,226,228,230,234,232,238,236,237,239,233,235,231,229,227,225,243,241,247,245,249,251,253,255,254,252,250,248,244,246,240,242,192,194,196,198,202,200,206,204,205,207,201,203,199,197,195,193,211,209,215,213,217,219,221,223,222,220,218,216,212,214,208,210]
def profileRows : Array Nat := #[171,213,25,1,30,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0038
