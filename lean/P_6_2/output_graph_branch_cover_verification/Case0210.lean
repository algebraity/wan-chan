import P_6_2.output_graph_branch_cover_verification.Case0210Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0210

def nodeCount : Nat := 841
def rootIndex : Nat := 840
def caseKey : Nat := 4295965076

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,3,4,4,4,4,7,7,3,3,6,6,6,6,7,7,4,6,5,7,5,7,8,10,3,5,6,8,6,8,7,9,6,6,7,7,7,7,10,10,4,4,7,7,7,7,8,8,5,7,6,8,6,8,9,11,3,5,6,8,6,8,7,9,6,6,7,7,7,7,10,10,4,4,7,7,7,7,8,8,5,7,6,8,6,8,9,11,4,6,7,9,7,9,8,10,7,7,8,8,8,8,11,11,3,3,6,6,6,6,7,7,4,6,5,7,5,7,8,10,4,4,5,5,5,5,4,4,5,7,4,6,4,6,5,7,5,7,6,8,6,8,5,7,8,8,7,7,7,7,8,8,5,5,6,6,6,6,5,5,6,8,5,7,5,7,6,8,4,6,5,7,5,7,4,6,7,7,6,6,6,6,7,7,5,5,6,6,6,6,5,5,6,8,5,7,5,7,6,8,4,6,5,7,5,7,4,6,7,7,6,6,6,6,7,7,8,8,9,9,9,9,8,8,9,11,8,10,8,10,9,11,5,7,6,8,6,8,5,7,8,8,7,7,7,7,8,8]
def originalPoints : Array Nat := #[0,1,8,9,14,15,6,7,24,25,16,17,22,23,30,31,32,33,40,41,46,47,38,39,56,57,48,49,54,55,62,63,64,65,72,73,78,79,70,71,88,89,80,81,86,87,94,95,96,97,104,105,110,111,102,103,120,121,112,113,118,119,126,127,160,161,168,169,174,175,166,167,184,185,176,177,182,183,190,191,128,129,136,137,142,143,134,135,152,153,144,145,150,151,158,159,224,225,232,233,238,239,230,231,248,249,240,241,246,247,254,255,192,193,200,201,206,207,198,199,216,217,208,209,214,215,222,223,2,3,10,11,12,13,4,5,26,27,18,19,20,21,28,29,34,35,42,43,44,45,36,37,58,59,50,51,52,53,60,61,66,67,74,75,76,77,68,69,90,91,82,83,84,85,92,93,98,99,106,107,108,109,100,101,122,123,114,115,116,117,124,125,162,163,170,171,172,173,164,165,186,187,178,179,180,181,188,189,130,131,138,139,140,141,132,133,154,155,146,147,148,149,156,157,226,227,234,235,236,237,228,229,250,251,242,243,244,245,252,253,194,195,202,203,204,205,196,197,218,219,210,211,212,213,220,221]
def profileRows : Array Nat := #[183,1,198,26,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 14 then (if b < 7 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 5 then (if b < 4 then rowBlock00003 else rowBlock00004) else (if b < 6 then rowBlock00005 else rowBlock00006))) else (if b < 10 then (if b < 8 then rowBlock00007 else (if b < 9 then rowBlock00008 else rowBlock00009)) else (if b < 12 then (if b < 11 then rowBlock00010 else rowBlock00011) else (if b < 13 then rowBlock00012 else rowBlock00013)))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0210
