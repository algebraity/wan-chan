import P_6_2.output_graph_branch_cover_verification.Case1881Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1881

def nodeCount : Nat := 1189
def rootIndex : Nat := 1188
def caseKey : Nat := 38660303124

def weights : Array Nat := #[0,2,2,2,3,5,5,5,3,5,5,5,4,6,6,6,3,5,5,5,4,6,6,6,4,6,6,6,3,5,5,5,4,4,4,6,5,5,5,7,7,7,7,9,6,6,6,8,7,7,7,9,6,6,6,8,8,8,8,10,5,5,5,7,4,4,4,6,7,7,7,9,5,5,5,7,6,6,6,8,5,5,5,7,6,6,6,8,8,8,8,10,7,7,7,9,4,6,6,6,5,7,7,7,5,7,7,7,4,6,6,6,5,7,7,7,4,6,6,6,8,10,10,10,5,7,7,7,4,6,6,6,5,7,7,7,5,7,7,7,4,6,6,6,5,7,7,7,4,6,6,6,8,10,10,10,5,7,7,7,4,4,4,6,7,7,7,9,5,5,5,7,6,6,6,8,5,5,5,7,6,6,6,8,8,8,8,10,7,7,7,9,4,4,4,6,5,5,5,7,7,7,7,9,6,6,6,8,7,7,7,9,6,6,6,8,8,8,8,10,5,5,5,7,4,6,6,6,7,9,9,9,7,9,9,9,8,10,10,10,7,9,9,9,8,10,10,10,8,10,10,10,7,9,9,9]
def originalPoints : Array Nat := #[0,1,2,3,32,33,34,35,64,65,66,67,96,97,98,99,160,161,162,163,128,129,130,131,224,225,226,227,192,193,194,195,4,5,6,7,36,37,38,39,68,69,70,71,100,101,102,103,164,165,166,167,132,133,134,135,228,229,230,231,196,197,198,199,8,9,10,11,40,41,42,43,72,73,74,75,104,105,106,107,168,169,170,171,136,137,138,139,232,233,234,235,200,201,202,203,12,13,14,15,44,45,46,47,76,77,78,79,108,109,110,111,172,173,174,175,140,141,142,143,236,237,238,239,204,205,206,207,16,17,18,19,48,49,50,51,80,81,82,83,112,113,114,115,176,177,178,179,144,145,146,147,240,241,242,243,208,209,210,211,20,21,22,23,52,53,54,55,84,85,86,87,116,117,118,119,180,181,182,183,148,149,150,151,244,245,246,247,212,213,214,215,24,25,26,27,56,57,58,59,88,89,90,91,120,121,122,123,184,185,186,187,152,153,154,155,248,249,250,251,216,217,218,219,28,29,30,31,60,61,62,63,92,93,94,95,124,125,126,127,188,189,190,191,156,157,158,159,252,253,254,255,220,221,222,223]
def profileRows : Array Nat := #[15,1,2,180,216,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 19 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)))) else (if b < 14 then (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else (if b < 13 then rowBlock00012 else rowBlock00013))) else (if b < 16 then (if b < 15 then rowBlock00014 else rowBlock00015) else (if b < 17 then rowBlock00016 else (if b < 18 then rowBlock00017 else rowBlock00018))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case1881
