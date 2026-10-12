import P_6_2.output_graph_branch_cover_verification.Case1876Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1876

def nodeCount : Nat := 757
def rootIndex : Nat := 756
def caseKey : Nat := 38657414548

def weights : Array Nat := #[0,2,2,2,3,5,5,5,3,5,5,5,4,6,6,6,3,5,5,5,4,6,6,6,4,6,6,6,3,5,5,5,4,4,4,6,5,5,5,7,5,5,5,7,4,4,4,6,5,5,5,7,4,4,4,6,8,8,8,10,5,5,5,7,4,4,4,6,5,5,5,7,7,7,7,9,6,6,6,8,7,7,7,9,6,6,6,8,8,8,8,10,5,5,5,7,4,6,6,6,7,9,9,9,5,7,7,7,6,8,8,8,5,7,7,7,6,8,8,8,8,10,10,10,7,9,9,9,4,4,4,6,7,7,7,9,5,5,5,7,6,6,6,8,5,5,5,7,6,6,6,8,8,8,8,10,7,7,7,9,4,6,6,6,5,7,7,7,7,9,9,9,6,8,8,8,7,9,9,9,6,8,8,8,8,10,10,10,5,7,7,7,4,6,6,6,5,7,7,7,5,7,7,7,4,6,6,6,5,7,7,7,4,6,6,6,8,10,10,10,5,7,7,7,4,4,4,6,7,7,7,9,7,7,7,9,8,8,8,10,7,7,7,9,8,8,8,10,8,8,8,10,7,7,7,9]
def originalPoints : Array Nat := #[0,1,2,3,8,9,10,11,16,17,18,19,24,25,26,27,40,41,42,43,32,33,34,35,56,57,58,59,48,49,50,51,4,5,6,7,12,13,14,15,20,21,22,23,28,29,30,31,44,45,46,47,36,37,38,39,60,61,62,63,52,53,54,55,64,65,66,67,72,73,74,75,80,81,82,83,88,89,90,91,104,105,106,107,96,97,98,99,120,121,122,123,112,113,114,115,68,69,70,71,76,77,78,79,84,85,86,87,92,93,94,95,108,109,110,111,100,101,102,103,124,125,126,127,116,117,118,119,128,129,130,131,136,137,138,139,144,145,146,147,152,153,154,155,168,169,170,171,160,161,162,163,184,185,186,187,176,177,178,179,132,133,134,135,140,141,142,143,148,149,150,151,156,157,158,159,172,173,174,175,164,165,166,167,188,189,190,191,180,181,182,183,192,193,194,195,200,201,202,203,208,209,210,211,216,217,218,219,232,233,234,235,224,225,226,227,248,249,250,251,240,241,242,243,196,197,198,199,204,205,206,207,212,213,214,215,220,221,222,223,236,237,238,239,228,229,230,231,252,253,254,255,244,245,246,247]
def profileRows : Array Nat := #[199,1,2,108,180,4,56,8,16,32,192,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else (if b < 9 then (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)) else (if b < 10 then rowBlock00009 else (if b < 11 then rowBlock00010 else rowBlock00011)))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case1876
