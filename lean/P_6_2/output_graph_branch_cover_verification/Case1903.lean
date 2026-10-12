import P_6_2.output_graph_branch_cover_verification.Case1903Part000

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1903

def nodeCount : Nat := 1717
def rootIndex : Nat := 1716
def caseKey : Nat := 38673140116

def weights : Array Nat := #[0,2,2,2,3,5,5,5,3,5,5,5,4,6,6,6,3,5,5,5,4,6,6,6,6,8,8,8,5,7,7,7,3,5,5,5,6,8,8,8,4,6,6,6,5,7,7,7,4,6,6,6,5,7,7,7,5,7,7,7,4,6,6,6,4,4,4,6,5,5,5,7,5,5,5,7,4,4,4,6,7,7,7,9,6,6,6,8,8,8,8,10,5,5,5,7,7,7,7,9,8,8,8,10,6,6,6,8,5,5,5,7,8,8,8,10,7,7,7,9,7,7,7,9,4,4,4,6,4,6,6,6,5,7,7,7,7,9,9,9,6,8,8,8,5,7,7,7,4,6,6,6,8,10,10,10,5,7,7,7,7,9,9,9,8,10,10,10,8,10,10,10,7,9,9,9,6,8,8,8,5,7,7,7,7,9,9,9,4,6,6,6,4,4,4,6,7,7,7,9,5,5,5,7,6,6,6,8,5,5,5,7,6,6,6,8,6,6,6,8,5,5,5,7,7,7,7,9,10,10,10,12,6,6,6,8,7,7,7,9,6,6,6,8,7,7,7,9,5,5,5,7,4,4,4,6]
def originalPoints : Array Nat := #[0,1,2,3,64,65,66,67,100,101,102,103,36,37,38,39,128,129,130,131,192,193,194,195,228,229,230,231,164,165,166,167,168,169,170,171,232,233,234,235,204,205,206,207,140,141,142,143,40,41,42,43,104,105,106,107,76,77,78,79,12,13,14,15,4,5,6,7,68,69,70,71,96,97,98,99,32,33,34,35,132,133,134,135,196,197,198,199,224,225,226,227,160,161,162,163,172,173,174,175,236,237,238,239,200,201,202,203,136,137,138,139,44,45,46,47,108,109,110,111,72,73,74,75,8,9,10,11,16,17,18,19,80,81,82,83,116,117,118,119,52,53,54,55,144,145,146,147,208,209,210,211,244,245,246,247,180,181,182,183,184,185,186,187,248,249,250,251,220,221,222,223,156,157,158,159,56,57,58,59,120,121,122,123,92,93,94,95,28,29,30,31,20,21,22,23,84,85,86,87,112,113,114,115,48,49,50,51,148,149,150,151,212,213,214,215,240,241,242,243,176,177,178,179,188,189,190,191,252,253,254,255,216,217,218,219,152,153,154,155,60,61,62,63,124,125,126,127,88,89,90,91,24,25,26,27]
def profileRows : Array Nat := #[47,1,2,60,84,4,152,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 27 then (if b < 13 then (if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else (if b < 9 then (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)) else (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else rowBlock00012)))) else (if b < 20 then (if b < 16 then (if b < 14 then rowBlock00013 else (if b < 15 then rowBlock00014 else rowBlock00015)) else (if b < 18 then (if b < 17 then rowBlock00016 else rowBlock00017) else (if b < 19 then rowBlock00018 else rowBlock00019))) else (if b < 23 then (if b < 21 then rowBlock00020 else (if b < 22 then rowBlock00021 else rowBlock00022)) else (if b < 25 then (if b < 24 then rowBlock00023 else rowBlock00024) else (if b < 26 then rowBlock00025 else rowBlock00026))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case1903
