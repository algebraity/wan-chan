import P_6_2.output_graph_branch_cover_verification.Case1126Part000
import P_6_2.output_graph_branch_cover_verification.Case1126Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case1126

def nodeCount : Nat := 3269
def rootIndex : Nat := 3268
def caseKey : Nat := 8876270992

def weights : Array Nat := #[0,2,2,4,3,5,3,5,3,5,5,7,4,6,4,6,3,5,5,7,6,8,6,8,6,8,8,10,7,9,7,9,3,5,5,7,4,6,4,6,6,8,8,10,5,7,5,7,4,6,6,8,5,7,5,7,7,9,9,11,6,8,6,8,3,5,5,7,4,6,4,6,6,8,8,10,5,7,5,7,4,6,6,8,5,7,5,7,7,9,9,11,6,8,6,8,4,6,6,8,7,9,7,9,7,9,9,11,8,10,8,10,3,5,5,7,6,8,6,8,6,8,8,10,7,9,7,9,4,4,4,4,5,5,7,7,5,5,5,5,4,4,6,6,5,5,5,5,6,6,8,8,6,6,6,6,5,5,7,7,7,7,7,7,6,6,8,8,8,8,8,8,5,5,7,7,6,6,6,6,5,5,7,7,7,7,7,7,4,4,6,6,7,7,7,7,6,6,8,8,8,8,8,8,5,5,7,7,6,6,6,6,5,5,7,7,7,7,7,7,4,4,6,6,8,8,8,8,9,9,11,11,9,9,9,9,8,8,10,10,5,5,5,5,6,6,8,8,6,6,6,6,5,5,7,7]
def originalPoints : Array Nat := #[0,1,2,3,8,9,10,11,28,29,30,31,20,21,22,23,32,33,34,35,40,41,42,43,60,61,62,63,52,53,54,55,64,65,66,67,72,73,74,75,92,93,94,95,84,85,86,87,96,97,98,99,104,105,106,107,124,125,126,127,116,117,118,119,160,161,162,163,168,169,170,171,188,189,190,191,180,181,182,183,128,129,130,131,136,137,138,139,156,157,158,159,148,149,150,151,224,225,226,227,232,233,234,235,252,253,254,255,244,245,246,247,192,193,194,195,200,201,202,203,220,221,222,223,212,213,214,215,4,5,6,7,12,13,14,15,24,25,26,27,16,17,18,19,36,37,38,39,44,45,46,47,56,57,58,59,48,49,50,51,68,69,70,71,76,77,78,79,88,89,90,91,80,81,82,83,100,101,102,103,108,109,110,111,120,121,122,123,112,113,114,115,164,165,166,167,172,173,174,175,184,185,186,187,176,177,178,179,132,133,134,135,140,141,142,143,152,153,154,155,144,145,146,147,228,229,230,231,236,237,238,239,248,249,250,251,240,241,242,243,196,197,198,199,204,205,206,207,216,217,218,219,208,209,210,211]
def profileRows : Array Nat := #[21,1,14,2,180,4,216,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 52 then (if b < 26 then (if b < 13 then (if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else (if b < 9 then (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)) else (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else rowBlock00012)))) else (if b < 19 then (if b < 16 then (if b < 14 then rowBlock00013 else (if b < 15 then rowBlock00014 else rowBlock00015)) else (if b < 17 then rowBlock00016 else (if b < 18 then rowBlock00017 else rowBlock00018))) else (if b < 22 then (if b < 20 then rowBlock00019 else (if b < 21 then rowBlock00020 else rowBlock00021)) else (if b < 24 then (if b < 23 then rowBlock00022 else rowBlock00023) else (if b < 25 then rowBlock00024 else rowBlock00025))))) else (if b < 39 then (if b < 32 then (if b < 29 then (if b < 27 then rowBlock00026 else (if b < 28 then rowBlock00027 else rowBlock00028)) else (if b < 30 then rowBlock00029 else (if b < 31 then rowBlock00030 else rowBlock00031))) else (if b < 35 then (if b < 33 then rowBlock00032 else (if b < 34 then rowBlock00033 else rowBlock00034)) else (if b < 37 then (if b < 36 then rowBlock00035 else rowBlock00036) else (if b < 38 then rowBlock00037 else rowBlock00038)))) else (if b < 45 then (if b < 42 then (if b < 40 then rowBlock00039 else (if b < 41 then rowBlock00040 else rowBlock00041)) else (if b < 43 then rowBlock00042 else (if b < 44 then rowBlock00043 else rowBlock00044))) else (if b < 48 then (if b < 46 then rowBlock00045 else (if b < 47 then rowBlock00046 else rowBlock00047)) else (if b < 50 then (if b < 49 then rowBlock00048 else rowBlock00049) else (if b < 51 then rowBlock00050 else rowBlock00051)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case1126
