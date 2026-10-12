import P_6_2.output_graph_branch_cover_verification.Case1217Part000
import P_6_2.output_graph_branch_cover_verification.Case1217Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1217

def nodeCount : Nat := 2961
def rootIndex : Nat := 2960
def caseKey : Nat := 8894382480

def weights : Array Nat := #[0,2,2,4,3,5,5,7,3,5,3,5,6,8,6,8,3,5,5,7,4,6,6,8,4,6,4,6,5,7,5,7,4,4,4,4,5,5,5,5,5,5,7,7,6,6,8,8,5,5,5,5,8,8,8,8,4,4,6,6,7,7,9,9,4,4,6,6,5,5,7,7,5,5,5,5,6,6,6,6,7,7,9,9,6,6,8,8,6,6,6,6,5,5,5,5,6,8,6,8,5,7,5,7,5,7,7,9,4,6,6,8,7,9,7,9,8,10,8,10,4,6,6,8,5,7,7,9,4,6,6,8,5,7,7,9,5,7,5,7,6,8,6,8,7,9,9,11,6,8,8,10,6,8,6,8,5,7,5,7,6,6,6,6,5,5,5,5,5,5,7,7,4,4,6,6,7,7,7,7,8,8,8,8,4,4,6,6,5,5,7,7,4,4,6,6,7,7,9,9,7,7,7,7,10,10,10,10,7,7,9,9,8,8,10,10,8,8,8,8,9,9,9,9,4,6,4,6,5,7,5,7,5,7,7,9,6,8,8,10,5,7,5,7,8,10,8,10,4,6,6,8,7,9,9,11]
def originalPoints : Array Nat := #[0,1,2,3,12,13,14,15,16,17,18,19,28,29,30,31,52,53,54,55,56,57,58,59,36,37,38,39,40,41,42,43,4,5,6,7,8,9,10,11,20,21,22,23,24,25,26,27,48,49,50,51,60,61,62,63,32,33,34,35,44,45,46,47,64,65,66,67,76,77,78,79,80,81,82,83,92,93,94,95,116,117,118,119,120,121,122,123,100,101,102,103,104,105,106,107,68,69,70,71,72,73,74,75,84,85,86,87,88,89,90,91,112,113,114,115,124,125,126,127,96,97,98,99,108,109,110,111,128,129,130,131,140,141,142,143,144,145,146,147,156,157,158,159,180,181,182,183,184,185,186,187,164,165,166,167,168,169,170,171,132,133,134,135,136,137,138,139,148,149,150,151,152,153,154,155,176,177,178,179,188,189,190,191,160,161,162,163,172,173,174,175,192,193,194,195,204,205,206,207,208,209,210,211,220,221,222,223,244,245,246,247,248,249,250,251,228,229,230,231,232,233,234,235,196,197,198,199,200,201,202,203,212,213,214,215,216,217,218,219,240,241,242,243,252,253,254,255,224,225,226,227,236,237,238,239]
def profileRows : Array Nat := #[109,1,30,2,172,4,200,8,240,16,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 47 then (if b < 23 then (if b < 11 then (if b < 5 then (if b < 2 then (if b < 1 then rowBlock00000 else rowBlock00001) else (if b < 3 then rowBlock00002 else (if b < 4 then rowBlock00003 else rowBlock00004))) else (if b < 8 then (if b < 6 then rowBlock00005 else (if b < 7 then rowBlock00006 else rowBlock00007)) else (if b < 9 then rowBlock00008 else (if b < 10 then rowBlock00009 else rowBlock00010)))) else (if b < 17 then (if b < 14 then (if b < 12 then rowBlock00011 else (if b < 13 then rowBlock00012 else rowBlock00013)) else (if b < 15 then rowBlock00014 else (if b < 16 then rowBlock00015 else rowBlock00016))) else (if b < 20 then (if b < 18 then rowBlock00017 else (if b < 19 then rowBlock00018 else rowBlock00019)) else (if b < 21 then rowBlock00020 else (if b < 22 then rowBlock00021 else rowBlock00022))))) else (if b < 35 then (if b < 29 then (if b < 26 then (if b < 24 then rowBlock00023 else (if b < 25 then rowBlock00024 else rowBlock00025)) else (if b < 27 then rowBlock00026 else (if b < 28 then rowBlock00027 else rowBlock00028))) else (if b < 32 then (if b < 30 then rowBlock00029 else (if b < 31 then rowBlock00030 else rowBlock00031)) else (if b < 33 then rowBlock00032 else (if b < 34 then rowBlock00033 else rowBlock00034)))) else (if b < 41 then (if b < 38 then (if b < 36 then rowBlock00035 else (if b < 37 then rowBlock00036 else rowBlock00037)) else (if b < 39 then rowBlock00038 else (if b < 40 then rowBlock00039 else rowBlock00040))) else (if b < 44 then (if b < 42 then rowBlock00041 else (if b < 43 then rowBlock00042 else rowBlock00043)) else (if b < 45 then rowBlock00044 else (if b < 46 then rowBlock00045 else rowBlock00046)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case1217
