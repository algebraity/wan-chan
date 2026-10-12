import P_6_2.output_graph_branch_cover_verification.Case0019Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0019

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 472950

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,6,4,5,4,5,5,4,3,4,4,7,4,3,5,6,4,5,3,6,7,6,6,7,3,4,6,5,4,3,7,4,4,5,5,4,7,6,8,5,4,3,5,6,7,4,8,7,7,6,6,7,8,5,7,6,3,4,6,5,4,7,7,8,6,7,7,6,5,8,6,7,6,5,7,8,5,6,6,9,7,6,6,7,8,9,7,10,6,5,9,6,5,6,8,7,7,6,8,5,8,9,9,8,7,4,8,7,8,7,9,10,10,7,9,8,9,8,8,9,3,6,4,5,6,7,7,6,4,7,7,8,5,6,8,7,6,7,5,8,7,6,6,7,5,6,6,9,8,7,9,10,6,7,7,6,7,6,8,5,5,6,8,7,8,7,11,8,7,6,6,7,10,7,9,8,8,7,9,10,9,6,10,9,4,5,5,4,5,8,6,7,5,6,8,7,4,7,7,8,7,6,6,7,6,7,5,8,6,5,7,8,7,8,8,11,7,6,8,5,6,7,7,6,6,5,9,6,7,8,10,9,8,5,7,6,9,8,8,9,9,6,10,9,8,7,9,10]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,33,32,35,34,37,36,39,38,41,40,43,42,45,44,47,46,49,48,51,50,53,52,55,54,57,56,59,58,61,60,63,62,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,97,96,99,98,101,100,103,102,105,104,107,106,109,108,111,110,113,112,115,114,117,116,119,118,121,120,123,122,125,124,127,126,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,161,160,163,162,165,164,167,166,169,168,171,170,173,172,175,174,177,176,179,178,181,180,183,182,185,184,187,186,189,188,191,190,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,225,224,227,226,229,228,231,230,233,232,235,234,237,236,239,238,241,240,243,242,245,244,247,246,249,248,251,250,253,252,255,254]
def profileRows : Array Nat := #[101,138,51,1,2,60,4,8,16,32,192,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0019
