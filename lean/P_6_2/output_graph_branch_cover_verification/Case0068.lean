import P_6_2.output_graph_branch_cover_verification.Case0068Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0068

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 1785238

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,4,4,7,6,5,7,8,4,5,3,6,5,4,4,5,3,6,4,5,6,7,7,6,6,9,5,6,7,8,6,5,6,7,5,8,9,8,8,9,7,8,4,7,8,7,5,6,3,4,6,5,6,5,9,6,6,7,7,6,7,6,8,5,6,5,7,8,9,6,10,9,7,6,6,7,8,5,7,6,4,5,5,4,7,6,8,5,7,8,6,5,8,7,7,4,7,6,6,7,10,7,9,8,8,7,5,6,9,6,6,5,3,6,6,7,4,5,7,6,6,9,7,8,5,6,6,5,6,7,7,10,7,6,8,9,7,8,6,9,6,5,5,6,4,7,5,6,5,6,6,5,7,10,6,7,6,7,5,4,7,8,6,9,8,7,7,8,8,9,5,8,7,6,4,5,6,7,9,8,7,6,10,7,9,10,10,9,8,7,9,6,9,8,10,11,10,7,11,10,10,9,9,10,9,6,8,7,5,6,6,5,6,5,7,4,8,9,7,6,7,6,6,3,8,7,7,8,9,6,8,7,9,8,6,7,8,5,5,4]
def originalPoints : Array Nat := #[0,2,6,4,8,10,14,12,13,15,11,9,5,7,3,1,19,17,21,23,27,25,29,31,30,28,24,26,22,20,16,18,32,34,38,36,40,42,46,44,45,47,43,41,37,39,35,33,51,49,53,55,59,57,61,63,62,60,56,58,54,52,48,50,96,98,102,100,104,106,110,108,109,111,107,105,101,103,99,97,115,113,117,119,123,121,125,127,126,124,120,122,118,116,112,114,64,66,70,68,72,74,78,76,77,79,75,73,69,71,67,65,83,81,85,87,91,89,93,95,94,92,88,90,86,84,80,82,128,130,134,132,136,138,142,140,141,143,139,137,133,135,131,129,147,145,149,151,155,153,157,159,158,156,152,154,150,148,144,146,160,162,166,164,168,170,174,172,173,175,171,169,165,167,163,161,179,177,181,183,187,185,189,191,190,188,184,186,182,180,176,178,224,226,230,228,232,234,238,236,237,239,235,233,229,231,227,225,243,241,245,247,251,249,253,255,254,252,248,250,246,244,240,242,192,194,198,196,200,202,206,204,205,207,203,201,197,199,195,193,211,209,213,215,219,217,221,223,222,220,216,218,214,212,208,210]
def profileRows : Array Nat := #[117,71,153,1,30,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0068
