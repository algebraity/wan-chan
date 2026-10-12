import P_6_2.output_graph_branch_cover_verification.Case2058Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case2058

def nodeCount : Nat := 851
def rootIndex : Nat := 850
def caseKey : Nat := 43237081424

def weights : Array Nat := #[0,2,2,2,2,4,4,4,3,5,5,5,3,5,5,5,3,5,5,5,5,7,7,7,6,8,8,8,6,8,8,8,3,5,5,5,5,7,7,7,4,6,6,6,4,6,6,6,4,6,6,6,6,8,8,8,5,7,7,7,5,7,7,7,4,4,4,6,6,6,6,8,5,5,5,7,5,5,5,7,5,5,5,7,7,7,7,9,6,6,6,8,6,6,6,8,7,7,7,9,9,9,9,11,6,6,6,8,6,6,6,8,6,6,6,8,8,8,8,10,5,5,5,7,5,5,5,7,4,4,4,6,6,6,6,8,5,5,5,7,5,5,5,7,5,5,5,7,7,7,7,9,6,6,6,8,6,6,6,8,5,5,5,7,7,7,7,9,8,8,8,10,8,8,8,10,4,4,4,6,6,6,6,8,7,7,7,9,7,7,7,9,6,8,8,8,8,10,10,10,5,7,7,7,5,7,7,7,5,7,7,7,7,9,9,9,4,6,6,6,4,6,6,6,7,9,9,9,9,11,11,11,8,10,10,10,8,10,10,10,4,6,6,6,6,8,8,8,5,7,7,7,5,7,7,7]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,24,25,26,27,28,29,30,31,16,17,18,19,20,21,22,23,88,89,90,91,92,93,94,95,80,81,82,83,84,85,86,87,216,217,218,219,220,221,222,223,208,209,210,211,212,213,214,215,152,153,154,155,156,157,158,159,144,145,146,147,148,149,150,151,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,56,57,58,59,60,61,62,63,48,49,50,51,52,53,54,55,120,121,122,123,124,125,126,127,112,113,114,115,116,117,118,119,248,249,250,251,252,253,254,255,240,241,242,243,244,245,246,247,184,185,186,187,188,189,190,191,176,177,178,179,180,181,182,183]
def profileRows : Array Nat := #[51,1,2,28,4,184,8,208,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case2058
