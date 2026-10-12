import P_6_2.output_graph_branch_cover_verification.Case0077Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0077

def nodeCount : Nat := 1551
def rootIndex : Nat := 1550
def caseKey : Nat := 2058526

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,6,5,6,5,7,8,3,4,6,5,6,5,7,8,4,3,7,4,7,4,8,7,3,4,4,7,4,7,7,8,4,3,5,6,5,6,8,7,4,3,5,6,5,6,8,7,7,4,8,7,8,7,11,8,3,6,6,7,6,7,7,10,4,5,7,6,7,6,8,9,4,5,7,6,7,6,8,9,7,6,10,7,10,7,11,10,4,5,5,8,5,8,8,9,7,6,8,9,8,9,11,10,7,6,8,9,8,9,11,10,8,5,9,8,9,8,12,9,4,5,5,4,5,4,4,5,5,8,6,7,6,7,5,8,7,6,8,5,8,5,7,6,6,7,7,6,7,6,6,7,7,6,6,7,6,7,7,6,6,7,5,8,5,8,6,7,8,5,7,6,7,6,8,5,9,8,8,9,8,9,9,8,5,6,6,5,6,5,5,6,4,7,5,6,5,6,4,7,6,5,7,4,7,4,6,5,7,8,8,7,8,7,7,8,6,5,5,6,5,6,6,5,7,8,6,9,6,9,7,8,9,6,8,7,8,7,9,6,8,7,7,8,7,8,8,7]
def originalPoints : Array Nat := #[0,1,3,2,13,12,14,15,16,17,19,18,29,28,30,31,32,33,35,34,45,44,46,47,48,49,51,50,61,60,62,63,65,64,66,67,76,77,79,78,81,80,82,83,92,93,95,94,97,96,98,99,108,109,111,110,113,112,114,115,124,125,127,126,128,129,131,130,141,140,142,143,144,145,147,146,157,156,158,159,160,161,163,162,173,172,174,175,176,177,179,178,189,188,190,191,193,192,194,195,204,205,207,206,209,208,210,211,220,221,223,222,225,224,226,227,236,237,239,238,241,240,242,243,252,253,255,254,4,5,7,6,9,8,10,11,20,21,23,22,25,24,26,27,36,37,39,38,41,40,42,43,52,53,55,54,57,56,58,59,69,68,70,71,72,73,75,74,85,84,86,87,88,89,91,90,101,100,102,103,104,105,107,106,117,116,118,119,120,121,123,122,132,133,135,134,137,136,138,139,148,149,151,150,153,152,154,155,164,165,167,166,169,168,170,171,180,181,183,182,185,184,186,187,197,196,198,199,200,201,203,202,213,212,214,215,216,217,219,218,229,228,230,231,232,233,235,234,245,244,246,247,248,249,251,250]
def profileRows : Array Nat := #[87,107,1,140,14,2,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0077
