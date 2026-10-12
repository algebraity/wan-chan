import P_6_2.output_graph_branch_cover_verification.Case0095Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0095

def nodeCount : Nat := 1551
def rootIndex : Nat := 1550
def caseKey : Nat := 7039766

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,6,5,6,5,7,8,3,6,4,5,6,7,5,8,4,5,5,4,7,6,6,7,3,6,6,7,4,5,5,8,4,5,7,6,5,4,6,7,4,7,5,6,5,6,4,7,7,8,8,7,8,7,7,8,4,5,5,4,5,4,4,5,7,6,8,5,8,5,7,6,5,6,8,7,6,5,7,8,6,5,9,6,7,4,8,7,5,6,6,5,8,7,7,8,6,5,7,4,9,6,8,7,4,5,7,6,7,6,8,9,7,6,10,7,10,7,11,10,4,7,5,6,5,6,4,7,5,6,6,5,6,5,5,6,5,8,8,9,6,7,7,10,4,5,7,6,5,4,6,7,5,8,6,7,8,9,7,10,4,5,5,4,7,6,6,7,4,7,7,8,7,8,8,11,5,6,8,7,8,7,9,10,4,5,7,6,7,6,8,9,5,4,8,5,8,5,9,8,7,8,8,7,10,9,9,10,6,5,7,4,9,6,8,7,7,8,10,9,8,7,9,10,6,5,9,6,7,4,8,7,8,9,9,8,9,8,8,9,9,8,10,7,10,7,9,8]
def originalPoints : Array Nat := #[0,1,3,2,5,4,6,7,16,17,19,18,21,20,22,23,48,49,51,50,53,52,54,55,32,33,35,34,37,36,38,39,80,81,83,82,85,84,86,87,64,65,67,66,69,68,70,71,96,97,99,98,101,100,102,103,112,113,115,114,117,116,118,119,8,9,11,10,13,12,14,15,24,25,27,26,29,28,30,31,56,57,59,58,61,60,62,63,40,41,43,42,45,44,46,47,88,89,91,90,93,92,94,95,72,73,75,74,77,76,78,79,104,105,107,106,109,108,110,111,120,121,123,122,125,124,126,127,128,129,131,130,133,132,134,135,144,145,147,146,149,148,150,151,176,177,179,178,181,180,182,183,160,161,163,162,165,164,166,167,208,209,211,210,213,212,214,215,192,193,195,194,197,196,198,199,224,225,227,226,229,228,230,231,240,241,243,242,245,244,246,247,136,137,139,138,141,140,142,143,152,153,155,154,157,156,158,159,184,185,187,186,189,188,190,191,168,169,171,170,173,172,174,175,216,217,219,218,221,220,222,223,200,201,203,202,205,204,206,207,232,233,235,234,237,236,238,239,248,249,251,250,253,252,254,255]
def profileRows : Array Nat := #[119,170,204,15,1,2,4,8,240,16,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 25 then (if b < 12 then (if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else (if b < 9 then (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)) else (if b < 10 then rowBlock00009 else (if b < 11 then rowBlock00010 else rowBlock00011)))) else (if b < 18 then (if b < 15 then (if b < 13 then rowBlock00012 else (if b < 14 then rowBlock00013 else rowBlock00014)) else (if b < 16 then rowBlock00015 else (if b < 17 then rowBlock00016 else rowBlock00017))) else (if b < 21 then (if b < 19 then rowBlock00018 else (if b < 20 then rowBlock00019 else rowBlock00020)) else (if b < 23 then (if b < 22 then rowBlock00021 else rowBlock00022) else (if b < 24 then rowBlock00023 else rowBlock00024))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0095
