import P_6_2.output_graph_branch_cover_verification.Case0099Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0099

def nodeCount : Nat := 1419
def rootIndex : Nat := 1418
def caseKey : Nat := 18311574

def weights : Array Nat := #[0,3,3,4,3,4,4,7,3,4,4,7,4,7,7,8,4,5,5,4,5,4,4,5,7,6,6,7,6,7,7,6,4,5,5,4,7,6,6,7,5,4,4,5,6,7,7,6,4,7,7,8,5,6,6,9,5,6,6,9,4,7,7,8,4,5,7,6,5,4,6,7,5,4,6,7,4,5,7,6,4,7,5,6,7,8,6,9,5,6,4,7,6,9,7,8,4,7,5,6,5,6,4,7,7,8,6,9,6,9,7,8,4,5,7,6,7,6,8,9,7,6,8,9,8,9,11,10,4,7,5,6,5,6,4,7,5,6,4,7,4,7,5,6,4,5,7,6,7,6,8,9,5,4,6,7,6,7,9,8,4,5,7,6,5,4,6,7,7,6,8,9,6,7,9,8,4,7,5,6,7,8,6,9,7,8,6,9,8,11,9,10,4,5,5,4,7,6,6,7,7,6,6,7,8,9,9,8,4,7,7,8,5,6,6,9,7,8,8,11,6,9,9,10,4,7,7,8,7,8,8,11,5,6,6,9,6,9,9,10,8,9,9,8,9,8,8,9,9,8,8,9,8,9,9,8]
def originalPoints : Array Nat := #[0,16,32,48,64,80,96,112,128,144,160,176,192,208,224,240,1,17,33,49,65,81,97,113,129,145,161,177,193,209,225,241,2,18,34,50,66,82,98,114,130,146,162,178,194,210,226,242,3,19,35,51,67,83,99,115,131,147,163,179,195,211,227,243,4,20,36,52,68,84,100,116,132,148,164,180,196,212,228,244,5,21,37,53,69,85,101,117,133,149,165,181,197,213,229,245,6,22,38,54,70,86,102,118,134,150,166,182,198,214,230,246,7,23,39,55,71,87,103,119,135,151,167,183,199,215,231,247,8,24,40,56,72,88,104,120,136,152,168,184,200,216,232,248,9,25,41,57,73,89,105,121,137,153,169,185,201,217,233,249,10,26,42,58,74,90,106,122,138,154,170,186,202,218,234,250,11,27,43,59,75,91,107,123,139,155,171,187,203,219,235,251,12,28,44,60,76,92,108,124,140,156,172,188,204,220,236,252,13,29,45,61,77,93,109,125,141,157,173,189,205,221,237,253,14,30,46,62,78,94,110,126,142,158,174,190,206,222,238,254,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]
def profileRows : Array Nat := #[23,43,77,1,142,2,4,8,240,16,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 23 then (if b < 11 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 8 then (if b < 6 then rowBlock00005 else (if b < 7 then rowBlock00006 else rowBlock00007)) else (if b < 9 then rowBlock00008 else (if b < 10 then rowBlock00009 else rowBlock00010)))) else (if b < 17 then (if b < 14 then (if b < 12 then rowBlock00011 else (if b < 13 then rowBlock00012 else rowBlock00013)) else (if b < 15 then rowBlock00014 else (if b < 16 then rowBlock00015 else rowBlock00016))) else (if b < 20 then (if b < 18 then rowBlock00017 else (if b < 19 then rowBlock00018 else rowBlock00019)) else (if b < 21 then rowBlock00020 else (if b < 22 then rowBlock00021 else rowBlock00022))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0099
