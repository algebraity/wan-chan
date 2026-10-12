import P_6_2.output_graph_branch_cover_verification.Case0103Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0103

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 18597270

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,6,6,7,6,7,9,8,4,7,5,6,5,6,6,5,3,4,6,5,6,5,9,6,6,7,7,6,7,6,8,5,4,5,7,6,7,6,10,7,5,6,6,5,6,5,7,4,3,6,4,5,6,7,7,6,6,9,5,6,7,8,6,5,4,7,5,6,7,8,8,7,5,8,4,5,6,7,5,4,6,7,7,6,9,8,10,7,9,10,8,7,10,9,9,6,5,6,6,5,8,7,9,6,6,7,5,4,7,6,6,3,3,4,6,5,4,7,7,8,6,7,7,6,5,8,6,7,4,5,7,6,5,8,8,9,5,6,6,5,4,7,5,6,6,5,9,6,7,8,10,9,9,8,10,7,8,9,9,8,5,4,8,5,6,7,9,8,6,5,7,4,5,6,6,5,4,5,5,4,5,8,6,7,7,8,6,5,6,9,5,6,7,8,8,7,8,11,9,10,8,9,7,6,7,10,6,7,7,6,8,5,8,9,9,8,10,9,9,6,9,10,8,7,8,7,9,6,9,10,10,9,9,8,8,5,8,9,7,6]
def originalPoints : Array Nat := #[0,2,6,4,9,11,15,13,12,14,10,8,5,7,3,1,16,18,22,20,25,27,31,29,28,30,26,24,21,23,19,17,48,50,54,52,57,59,63,61,60,62,58,56,53,55,51,49,32,34,38,36,41,43,47,45,44,46,42,40,37,39,35,33,64,66,70,68,73,75,79,77,76,78,74,72,69,71,67,65,80,82,86,84,89,91,95,93,92,94,90,88,85,87,83,81,112,114,118,116,121,123,127,125,124,126,122,120,117,119,115,113,96,98,102,100,105,107,111,109,108,110,106,104,101,103,99,97,128,130,134,132,137,139,143,141,140,142,138,136,133,135,131,129,144,146,150,148,153,155,159,157,156,158,154,152,149,151,147,145,176,178,182,180,185,187,191,189,188,190,186,184,181,183,179,177,160,162,166,164,169,171,175,173,172,174,170,168,165,167,163,161,192,194,198,196,201,203,207,205,204,206,202,200,197,199,195,193,208,210,214,212,217,219,223,221,220,222,218,216,213,215,211,209,240,242,246,244,249,251,255,253,252,254,250,248,245,247,243,241,224,226,230,228,233,235,239,237,236,238,234,232,229,231,227,225]
def profileRows : Array Nat := #[57,47,77,1,142,2,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0103
