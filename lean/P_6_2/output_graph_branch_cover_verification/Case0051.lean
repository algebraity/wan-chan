import P_6_2.output_graph_branch_cover_verification.Case0051Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0051

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 1523030

def weights : Array Nat := #[0,3,3,4,3,6,4,5,3,4,4,3,6,7,5,4,3,4,6,5,4,5,5,4,6,5,7,4,7,6,6,3,3,6,6,7,4,7,5,6,6,7,7,6,7,8,6,5,6,7,9,8,5,6,6,5,9,8,10,7,8,7,7,4,3,4,4,7,6,7,5,8,6,5,5,6,9,8,6,7,6,5,7,8,7,6,6,7,9,6,8,7,10,7,7,6,4,5,5,8,5,6,4,7,7,6,6,7,8,7,5,6,7,6,8,9,6,5,5,6,10,7,9,8,9,6,6,5,3,4,6,5,6,7,7,6,4,7,5,6,7,10,6,7,6,5,9,6,7,6,8,5,7,8,8,7,8,9,7,6,4,5,7,6,5,6,6,5,5,8,6,7,6,9,5,6,7,6,10,7,6,5,7,4,8,9,9,8,7,8,6,5,4,3,5,6,7,6,6,7,5,6,4,7,8,9,5,8,7,4,8,7,8,5,7,6,8,7,7,8,9,8,6,7,7,6,8,9,8,7,7,8,8,9,7,10,9,10,6,9,10,7,11,10,9,6,8,7,11,10,10,11,10,9,7,8]
def originalPoints : Array Nat := #[0,1,2,3,6,7,4,5,8,9,10,11,14,15,12,13,21,20,23,22,19,18,17,16,29,28,31,30,27,26,25,24,32,33,34,35,38,39,36,37,40,41,42,43,46,47,44,45,53,52,55,54,51,50,49,48,61,60,63,62,59,58,57,56,64,65,66,67,70,71,68,69,72,73,74,75,78,79,76,77,85,84,87,86,83,82,81,80,93,92,95,94,91,90,89,88,96,97,98,99,102,103,100,101,104,105,106,107,110,111,108,109,117,116,119,118,115,114,113,112,125,124,127,126,123,122,121,120,128,129,130,131,134,135,132,133,136,137,138,139,142,143,140,141,149,148,151,150,147,146,145,144,157,156,159,158,155,154,153,152,160,161,162,163,166,167,164,165,168,169,170,171,174,175,172,173,181,180,183,182,179,178,177,176,189,188,191,190,187,186,185,184,192,193,194,195,198,199,196,197,200,201,202,203,206,207,204,205,213,212,215,214,211,210,209,208,221,220,223,222,219,218,217,216,224,225,226,227,230,231,228,229,232,233,234,235,238,239,236,237,245,244,247,246,243,242,241,240,253,252,255,254,251,250,249,248]
def profileRows : Array Nat := #[52,71,153,1,30,2,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0051
