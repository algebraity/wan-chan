import P_6_2.output_graph_branch_cover_verification.Case2126Part000
import P_6_2.output_graph_branch_cover_verification.Case2126Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case2126

def nodeCount : Nat := 3491
def rootIndex : Nat := 3490
def caseKey : Nat := 47246311808

def weights : Array Nat := #[0,2,2,2,2,4,4,4,2,4,4,4,4,6,6,6,3,5,5,5,5,7,7,7,5,7,7,7,7,9,9,9,3,5,5,5,5,7,7,7,3,5,5,5,5,7,7,7,6,8,8,8,8,10,10,10,6,8,8,8,8,10,10,10,3,5,5,5,5,7,7,7,5,7,7,7,7,9,9,9,4,6,6,6,6,8,8,8,6,8,8,8,8,10,10,10,4,6,6,6,6,8,8,8,4,6,6,6,6,8,8,8,5,7,7,7,7,9,9,9,5,7,7,7,7,9,9,9,4,4,4,6,4,4,4,6,4,4,4,6,4,4,4,6,5,5,5,7,5,5,5,7,5,5,5,7,5,5,5,7,5,5,5,7,5,5,5,7,7,7,7,9,7,7,7,9,6,6,6,8,6,6,6,8,8,8,8,10,8,8,8,10,5,5,5,7,5,5,5,7,5,5,5,7,5,5,5,7,8,8,8,10,8,8,8,10,8,8,8,10,8,8,8,10,4,4,4,6,4,4,4,6,6,6,6,8,6,6,6,8,7,7,7,9,7,7,7,9,9,9,9,11,9,9,9,11]
def originalPoints : Array Nat := #[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,48,49,50,51,52,53,54,55,56,57,58,59,60,61,62,63,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,176,177,178,179,180,181,182,183,184,185,186,187,188,189,190,191,208,209,210,211,212,213,214,215,216,217,218,219,220,221,222,223,224,225,226,227,228,229,230,231,232,233,234,235,236,237,238,239,80,81,82,83,84,85,86,87,88,89,90,91,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,144,145,146,147,148,149,150,151,152,153,154,155,156,157,158,159,160,161,162,163,164,165,166,167,168,169,170,171,172,173,174,175,192,193,194,195,196,197,198,199,200,201,202,203,204,205,206,207,240,241,242,243,244,245,246,247,248,249,250,251,252,253,254,255,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127]
def profileRows : Array Nat := #[115,1,2,116,4,184,8,16,32,32,192,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 55 then (if b < 27 then (if b < 13 then (if b < 6 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 4 then rowBlock00003 else (if b < 5 then rowBlock00004 else rowBlock00005))) else (if b < 9 then (if b < 7 then rowBlock00006 else (if b < 8 then rowBlock00007 else rowBlock00008)) else (if b < 11 then (if b < 10 then rowBlock00009 else rowBlock00010) else (if b < 12 then rowBlock00011 else rowBlock00012)))) else (if b < 20 then (if b < 16 then (if b < 14 then rowBlock00013 else (if b < 15 then rowBlock00014 else rowBlock00015)) else (if b < 18 then (if b < 17 then rowBlock00016 else rowBlock00017) else (if b < 19 then rowBlock00018 else rowBlock00019))) else (if b < 23 then (if b < 21 then rowBlock00020 else (if b < 22 then rowBlock00021 else rowBlock00022)) else (if b < 25 then (if b < 24 then rowBlock00023 else rowBlock00024) else (if b < 26 then rowBlock00025 else rowBlock00026))))) else (if b < 41 then (if b < 34 then (if b < 30 then (if b < 28 then rowBlock00027 else (if b < 29 then rowBlock00028 else rowBlock00029)) else (if b < 32 then (if b < 31 then rowBlock00030 else rowBlock00031) else (if b < 33 then rowBlock00032 else rowBlock00033))) else (if b < 37 then (if b < 35 then rowBlock00034 else (if b < 36 then rowBlock00035 else rowBlock00036)) else (if b < 39 then (if b < 38 then rowBlock00037 else rowBlock00038) else (if b < 40 then rowBlock00039 else rowBlock00040)))) else (if b < 48 then (if b < 44 then (if b < 42 then rowBlock00041 else (if b < 43 then rowBlock00042 else rowBlock00043)) else (if b < 46 then (if b < 45 then rowBlock00044 else rowBlock00045) else (if b < 47 then rowBlock00046 else rowBlock00047))) else (if b < 51 then (if b < 49 then rowBlock00048 else (if b < 50 then rowBlock00049 else rowBlock00050)) else (if b < 53 then (if b < 52 then rowBlock00051 else rowBlock00052) else (if b < 54 then rowBlock00053 else rowBlock00054)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case2126
