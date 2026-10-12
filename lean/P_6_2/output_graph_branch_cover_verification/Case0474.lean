import P_6_2.output_graph_branch_cover_verification.Case0474Part000
import P_6_2.output_graph_branch_cover_verification.Case0474Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0474

def nodeCount : Nat := 3609
def rootIndex : Nat := 3608
def caseKey : Nat := 4313171348

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,6,8,5,7,3,3,6,6,4,4,5,5,4,4,5,5,5,5,4,4,3,5,4,6,6,8,5,7,6,8,5,7,9,11,6,8,6,6,7,7,7,7,6,6,7,7,6,6,8,8,5,5,3,5,6,8,4,6,5,7,6,8,7,9,7,9,6,8,6,6,9,9,5,5,6,6,7,7,8,8,6,6,5,5,4,6,5,7,5,7,4,6,7,9,6,8,8,10,5,7,7,7,8,8,6,6,5,5,8,8,7,7,7,7,4,4,3,5,4,6,6,8,5,7,4,6,7,9,7,9,8,10,6,6,7,7,7,7,6,6,5,5,8,8,6,6,7,7,4,6,3,5,7,9,4,6,5,7,6,8,8,10,7,9,7,7,6,6,8,8,5,5,6,6,7,7,7,7,6,6,4,6,5,7,5,7,4,6,5,7,8,10,6,8,7,9,7,7,8,8,6,6,5,5,6,6,9,9,5,5,6,6,7,9,6,8,8,10,5,7,8,10,9,11,9,11,8,10,10,10,9,9,9,9,6,6,9,9,10,10,8,8,7,7]
def originalPoints : Array Nat := #[0,1,4,5,12,13,8,9,18,19,22,23,30,31,26,27,24,25,28,29,20,21,16,17,10,11,14,15,6,7,2,3,32,33,36,37,44,45,40,41,50,51,54,55,62,63,58,59,56,57,60,61,52,53,48,49,42,43,46,47,38,39,34,35,64,65,68,69,76,77,72,73,82,83,86,87,94,95,90,91,88,89,92,93,84,85,80,81,74,75,78,79,70,71,66,67,96,97,100,101,108,109,104,105,114,115,118,119,126,127,122,123,120,121,124,125,116,117,112,113,106,107,110,111,102,103,98,99,128,129,132,133,140,141,136,137,146,147,150,151,158,159,154,155,152,153,156,157,148,149,144,145,138,139,142,143,134,135,130,131,160,161,164,165,172,173,168,169,178,179,182,183,190,191,186,187,184,185,188,189,180,181,176,177,170,171,174,175,166,167,162,163,192,193,196,197,204,205,200,201,210,211,214,215,222,223,218,219,216,217,220,221,212,213,208,209,202,203,206,207,198,199,194,195,224,225,228,229,236,237,232,233,242,243,246,247,254,255,250,251,248,249,252,253,244,245,240,241,234,235,238,239,230,231,226,227]
def profileRows : Array Nat := #[19,1,62,90,2,156,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 57 then (if b < 28 then (if b < 14 then (if b < 7 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 5 then (if b < 4 then rowBlock00003 else rowBlock00004) else (if b < 6 then rowBlock00005 else rowBlock00006))) else (if b < 10 then (if b < 8 then rowBlock00007 else (if b < 9 then rowBlock00008 else rowBlock00009)) else (if b < 12 then (if b < 11 then rowBlock00010 else rowBlock00011) else (if b < 13 then rowBlock00012 else rowBlock00013)))) else (if b < 21 then (if b < 17 then (if b < 15 then rowBlock00014 else (if b < 16 then rowBlock00015 else rowBlock00016)) else (if b < 19 then (if b < 18 then rowBlock00017 else rowBlock00018) else (if b < 20 then rowBlock00019 else rowBlock00020))) else (if b < 24 then (if b < 22 then rowBlock00021 else (if b < 23 then rowBlock00022 else rowBlock00023)) else (if b < 26 then (if b < 25 then rowBlock00024 else rowBlock00025) else (if b < 27 then rowBlock00026 else rowBlock00027))))) else (if b < 42 then (if b < 35 then (if b < 31 then (if b < 29 then rowBlock00028 else (if b < 30 then rowBlock00029 else rowBlock00030)) else (if b < 33 then (if b < 32 then rowBlock00031 else rowBlock00032) else (if b < 34 then rowBlock00033 else rowBlock00034))) else (if b < 38 then (if b < 36 then rowBlock00035 else (if b < 37 then rowBlock00036 else rowBlock00037)) else (if b < 40 then (if b < 39 then rowBlock00038 else rowBlock00039) else (if b < 41 then rowBlock00040 else rowBlock00041)))) else (if b < 49 then (if b < 45 then (if b < 43 then rowBlock00042 else (if b < 44 then rowBlock00043 else rowBlock00044)) else (if b < 47 then (if b < 46 then rowBlock00045 else rowBlock00046) else (if b < 48 then rowBlock00047 else rowBlock00048))) else (if b < 53 then (if b < 51 then (if b < 50 then rowBlock00049 else rowBlock00050) else (if b < 52 then rowBlock00051 else rowBlock00052)) else (if b < 55 then (if b < 54 then rowBlock00053 else rowBlock00054) else (if b < 56 then rowBlock00055 else rowBlock00056)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0474
