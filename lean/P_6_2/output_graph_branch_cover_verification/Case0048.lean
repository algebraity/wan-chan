import P_6_2.output_graph_branch_cover_verification.Case0048Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0048

def nodeCount : Nat := 677
def rootIndex : Nat := 676
def caseKey : Nat := 1519006

def weights : Array Nat := #[0,3,3,4,3,4,6,5,3,4,4,7,4,3,5,6,3,6,4,5,4,5,5,4,6,7,5,8,5,4,4,5,3,4,6,5,6,5,9,6,6,5,7,8,7,4,8,7,6,7,7,6,7,6,8,5,9,8,8,9,8,5,7,6,3,4,6,5,4,7,7,8,6,5,7,8,5,6,6,9,6,7,7,6,5,8,6,7,9,8,8,9,6,7,5,8,4,3,7,4,5,6,8,7,7,4,8,7,6,5,7,8,7,6,8,5,6,7,7,6,10,7,9,8,7,6,6,7,3,6,4,5,6,7,7,6,6,7,5,8,7,6,6,7,6,9,5,6,7,8,6,5,9,10,6,9,8,7,5,6,4,5,5,4,7,6,8,5,7,6,6,7,8,5,7,6,7,8,6,5,8,7,7,4,10,9,7,8,9,6,6,5,4,5,5,4,5,8,6,7,7,6,6,7,6,7,5,8,7,8,6,5,6,9,5,6,10,9,7,8,7,8,4,7,7,6,8,5,8,9,9,8,10,7,9,8,9,8,8,9,10,9,9,6,9,10,8,7,13,10,10,9,10,9,7,8]
def originalPoints : Array Nat := #[0,1,3,2,4,5,7,6,9,8,10,11,13,12,14,15,22,23,21,20,18,19,17,16,31,30,28,29,27,26,24,25,32,33,35,34,36,37,39,38,41,40,42,43,45,44,46,47,54,55,53,52,50,51,49,48,63,62,60,61,59,58,56,57,64,65,67,66,68,69,71,70,73,72,74,75,77,76,78,79,86,87,85,84,82,83,81,80,95,94,92,93,91,90,88,89,96,97,99,98,100,101,103,102,105,104,106,107,109,108,110,111,118,119,117,116,114,115,113,112,127,126,124,125,123,122,120,121,128,129,131,130,132,133,135,134,137,136,138,139,141,140,142,143,150,151,149,148,146,147,145,144,159,158,156,157,155,154,152,153,160,161,163,162,164,165,167,166,169,168,170,171,173,172,174,175,182,183,181,180,178,179,177,176,191,190,188,189,187,186,184,185,192,193,195,194,196,197,199,198,201,200,202,203,205,204,206,207,214,215,213,212,210,211,209,208,223,222,220,221,219,218,216,217,224,225,227,226,228,229,231,230,233,232,234,235,237,236,238,239,246,247,245,244,242,243,241,240,255,254,252,253,251,250,248,249]
def profileRows : Array Nat := #[59,79,1,146,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0048
