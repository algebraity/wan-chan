import P_6_2.output_graph_branch_cover_verification.Case0033Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0033

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 996190

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,6,4,5,4,5,5,4,4,7,7,8,3,4,6,5,3,4,6,5,4,7,7,8,6,7,7,6,5,8,6,7,6,7,7,6,5,8,6,7,7,8,10,9,4,7,7,8,3,4,4,7,6,5,7,8,6,7,5,8,7,6,6,7,6,7,5,8,7,6,6,7,7,8,8,11,6,5,7,8,4,3,5,6,5,6,6,9,7,6,6,7,6,7,5,8,7,6,6,7,6,7,5,8,8,7,9,10,5,6,6,9,3,4,6,5,6,5,9,6,6,7,7,6,7,6,8,5,6,7,7,6,7,6,8,5,7,8,10,9,6,5,9,6,4,3,7,4,5,6,8,7,7,6,8,5,6,7,7,6,7,6,8,5,6,7,7,6,8,7,11,8,5,6,8,7,4,3,5,6,7,4,8,7,7,6,6,7,8,5,7,6,7,6,6,7,8,5,7,6,8,7,9,10,7,4,8,7,7,4,8,7,8,7,9,10,10,7,9,8,9,8,8,9,10,7,9,8,9,8,8,9,11,8,12,11,8,7,9,10]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,20,21,22,23,16,17,18,19,28,29,30,31,24,25,26,27,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,52,53,54,55,48,49,50,51,60,61,62,63,56,57,58,59,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,84,85,86,87,80,81,82,83,92,93,94,95,88,89,90,91,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,116,117,118,119,112,113,114,115,124,125,126,127,120,121,122,123,129,128,131,130,133,132,135,134,137,136,139,138,141,140,143,142,149,148,151,150,145,144,147,146,157,156,159,158,153,152,155,154,161,160,163,162,165,164,167,166,169,168,171,170,173,172,175,174,181,180,183,182,177,176,179,178,189,188,191,190,185,184,187,186,193,192,195,194,197,196,199,198,201,200,203,202,205,204,207,206,213,212,215,214,209,208,211,210,221,220,223,222,217,216,219,218,225,224,227,226,229,228,231,230,233,232,235,234,237,236,239,238,245,244,247,246,241,240,243,242,253,252,255,254,249,248,251,250]
def profileRows : Array Nat := #[181,195,1,26,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0033
