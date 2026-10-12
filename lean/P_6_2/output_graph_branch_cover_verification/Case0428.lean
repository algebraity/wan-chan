import P_6_2.output_graph_branch_cover_verification.Case0428Part000
import P_6_2.output_graph_branch_cover_verification.Case0428Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0428

def nodeCount : Nat := 2353
def rootIndex : Nat := 2352
def caseKey : Nat := 4300827028

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,4,6,7,9,4,4,5,5,5,5,4,4,5,5,4,4,4,4,5,5,4,4,7,7,7,7,8,8,5,5,6,6,6,6,9,9,4,6,5,7,5,7,4,6,7,9,6,8,6,8,7,9,4,4,5,5,7,7,6,6,7,7,6,6,8,8,9,9,4,6,7,9,5,7,6,8,5,7,6,8,4,6,7,9,4,6,5,7,7,9,6,8,5,7,4,6,6,8,7,9,4,4,7,7,5,5,6,6,7,7,8,8,6,6,9,9,4,6,5,7,7,9,6,8,5,7,4,6,6,8,7,9,4,4,7,7,5,5,6,6,7,7,8,8,6,6,9,9,4,4,5,5,7,7,6,6,7,7,6,6,8,8,9,9,4,6,7,9,5,7,6,8,5,7,6,8,4,6,7,9,4,4,7,7,7,7,8,8,5,5,6,6,6,6,9,9,4,6,5,7,5,7,4,6,7,9,6,8,6,8,7,9,4,6,7,9,7,9,8,10,7,9,8,10,8,10,11,13,8,8,9,9,9,9,8,8,9,9,8,8,8,8,9,9]
def originalPoints : Array Nat := #[0,1,64,65,98,99,34,35,192,193,128,129,162,163,226,227,2,3,66,67,96,97,32,33,194,195,130,131,160,161,224,225,4,5,68,69,102,103,38,39,196,197,132,133,166,167,230,231,6,7,70,71,100,101,36,37,198,199,134,135,164,165,228,229,8,9,72,73,106,107,42,43,200,201,136,137,170,171,234,235,10,11,74,75,104,105,40,41,202,203,138,139,168,169,232,233,12,13,76,77,110,111,46,47,204,205,140,141,174,175,238,239,14,15,78,79,108,109,44,45,206,207,142,143,172,173,236,237,16,17,80,81,114,115,50,51,208,209,144,145,178,179,242,243,18,19,82,83,112,113,48,49,210,211,146,147,176,177,240,241,20,21,84,85,118,119,54,55,212,213,148,149,182,183,246,247,22,23,86,87,116,117,52,53,214,215,150,151,180,181,244,245,24,25,88,89,122,123,58,59,216,217,152,153,186,187,250,251,26,27,90,91,120,121,56,57,218,219,154,155,184,185,248,249,28,29,92,93,126,127,62,63,220,221,156,157,190,191,254,255,30,31,94,95,124,125,60,61,222,223,158,159,188,189,252,253]
def profileRows : Array Nat := #[47,1,182,218,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 37 then (if b < 18 then (if b < 9 then (if b < 4 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else rowBlock00003)) else (if b < 6 then (if b < 5 then rowBlock00004 else rowBlock00005) else (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)))) else (if b < 13 then (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else rowBlock00012)) else (if b < 15 then (if b < 14 then rowBlock00013 else rowBlock00014) else (if b < 16 then rowBlock00015 else (if b < 17 then rowBlock00016 else rowBlock00017))))) else (if b < 27 then (if b < 22 then (if b < 20 then (if b < 19 then rowBlock00018 else rowBlock00019) else (if b < 21 then rowBlock00020 else rowBlock00021)) else (if b < 24 then (if b < 23 then rowBlock00022 else rowBlock00023) else (if b < 25 then rowBlock00024 else (if b < 26 then rowBlock00025 else rowBlock00026)))) else (if b < 32 then (if b < 29 then (if b < 28 then rowBlock00027 else rowBlock00028) else (if b < 30 then rowBlock00029 else (if b < 31 then rowBlock00030 else rowBlock00031))) else (if b < 34 then (if b < 33 then rowBlock00032 else rowBlock00033) else (if b < 35 then rowBlock00034 else (if b < 36 then rowBlock00035 else rowBlock00036)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0428
