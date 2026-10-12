import P_6_2.output_graph_branch_cover_verification.Case0284Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0284

def nodeCount : Nat := 845
def rootIndex : Nat := 844
def caseKey : Nat := 4296486228

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,3,6,6,4,4,5,5,3,5,4,6,6,8,5,7,4,4,5,5,5,5,4,4,3,3,6,6,6,6,7,7,4,6,7,9,5,7,6,8,6,6,7,7,9,9,8,8,5,7,6,8,6,8,5,7,3,5,4,6,4,6,7,9,6,6,7,7,5,5,8,8,6,8,5,7,7,9,8,10,7,7,6,6,6,6,7,7,4,4,5,5,5,5,8,8,5,7,6,8,4,6,7,9,7,7,6,6,8,8,9,9,6,8,5,7,5,7,6,8,3,5,4,6,6,8,5,7,6,6,7,7,7,7,6,6,6,8,5,7,9,11,6,8,7,7,6,6,8,8,5,5,4,4,5,5,7,7,6,6,5,7,6,8,6,8,5,7,7,7,6,6,10,10,7,7,6,8,5,7,7,9,4,6,4,6,3,5,5,7,6,8,7,7,6,6,6,6,7,7,7,9,4,6,8,10,7,9,8,8,5,5,7,7,6,6,7,7,6,6,8,8,9,9,8,10,7,9,7,9,8,10,10,10,7,7,11,11,10,10,9,11,6,8,8,10,7,9]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,12,13,14,15,8,9,10,11,26,27,24,25,30,31,28,29,22,23,20,21,18,19,16,17,32,33,34,35,36,37,38,39,44,45,46,47,40,41,42,43,58,59,56,57,62,63,60,61,54,55,52,53,50,51,48,49,64,65,66,67,68,69,70,71,76,77,78,79,72,73,74,75,90,91,88,89,94,95,92,93,86,87,84,85,82,83,80,81,96,97,98,99,100,101,102,103,108,109,110,111,104,105,106,107,122,123,120,121,126,127,124,125,118,119,116,117,114,115,112,113,128,129,130,131,132,133,134,135,140,141,142,143,136,137,138,139,154,155,152,153,158,159,156,157,150,151,148,149,146,147,144,145,160,161,162,163,164,165,166,167,172,173,174,175,168,169,170,171,186,187,184,185,190,191,188,189,182,183,180,181,178,179,176,177,192,193,194,195,196,197,198,199,204,205,206,207,200,201,202,203,218,219,216,217,222,223,220,221,214,215,212,213,210,211,208,209,224,225,226,227,228,229,230,231,236,237,238,239,232,233,234,235,250,251,248,249,254,255,252,253,246,247,244,245,242,243,240,241]
def profileRows : Array Nat := #[57,1,78,146,2,28,4,8,16,224,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0284
