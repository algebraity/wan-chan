import P_6_2.output_graph_branch_cover_verification.Case0336Part000
import P_6_2.output_graph_branch_cover_verification.Case0336Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0336

def nodeCount : Nat := 3937
def rootIndex : Nat := 3936
def caseKey : Nat := 4296759636

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,4,6,4,6,3,5,3,3,6,6,6,6,7,7,6,6,7,7,7,7,6,6,3,5,4,6,6,8,5,7,6,8,5,7,7,9,4,6,4,4,5,5,7,7,6,6,7,7,6,6,8,8,5,5,3,5,4,6,4,6,7,9,6,8,5,7,5,7,6,8,4,4,5,5,5,5,8,8,7,7,6,6,6,6,7,7,6,8,5,7,7,9,8,10,9,11,6,8,8,10,7,9,5,5,4,4,6,6,7,7,8,8,5,5,7,7,6,6,4,4,5,5,5,5,4,4,5,5,4,4,8,8,5,5,5,7,6,8,6,8,5,7,6,8,5,7,9,11,6,8,5,5,8,8,6,6,7,7,6,6,7,7,9,9,8,8,4,6,7,9,5,7,6,8,5,7,6,8,8,10,7,9,7,7,6,6,6,6,7,7,8,8,5,5,9,9,8,8,6,8,5,7,5,7,6,8,7,9,4,6,8,10,7,9,8,8,9,9,7,7,10,10,9,9,8,8,10,10,11,11,5,7,6,8,4,6,7,9,6,8,5,7,7,9,8,10]
def originalPoints : Array Nat := #[0,1,2,3,8,9,10,11,18,19,16,17,26,27,24,25,32,33,34,35,40,41,42,43,50,51,48,49,58,59,56,57,96,97,98,99,104,105,106,107,114,115,112,113,122,123,120,121,64,65,66,67,72,73,74,75,82,83,80,81,90,91,88,89,128,129,130,131,136,137,138,139,146,147,144,145,154,155,152,153,160,161,162,163,168,169,170,171,178,179,176,177,186,187,184,185,224,225,226,227,232,233,234,235,242,243,240,241,250,251,248,249,192,193,194,195,200,201,202,203,210,211,208,209,218,219,216,217,4,5,6,7,12,13,14,15,22,23,20,21,30,31,28,29,36,37,38,39,44,45,46,47,54,55,52,53,62,63,60,61,100,101,102,103,108,109,110,111,118,119,116,117,126,127,124,125,68,69,70,71,76,77,78,79,86,87,84,85,94,95,92,93,132,133,134,135,140,141,142,143,150,151,148,149,158,159,156,157,164,165,166,167,172,173,174,175,182,183,180,181,190,191,188,189,228,229,230,231,236,237,238,239,246,247,244,245,254,255,252,253,196,197,198,199,204,205,206,207,214,215,212,213,222,223,220,221]
def profileRows : Array Nat := #[101,1,86,154,2,28,4,8,16,224,32,64,128]

def rowBlock (b : Nat) : Array RawCachedBranchRow :=
  if b < 62 then (if b < 31 then (if b < 15 then (if b < 7 then (if b < 3 then (if b < 1 then rowBlock00000 else (if b < 2 then rowBlock00001 else rowBlock00002)) else (if b < 5 then (if b < 4 then rowBlock00003 else rowBlock00004) else (if b < 6 then rowBlock00005 else rowBlock00006))) else (if b < 11 then (if b < 9 then (if b < 8 then rowBlock00007 else rowBlock00008) else (if b < 10 then rowBlock00009 else rowBlock00010)) else (if b < 13 then (if b < 12 then rowBlock00011 else rowBlock00012) else (if b < 14 then rowBlock00013 else rowBlock00014)))) else (if b < 23 then (if b < 19 then (if b < 17 then (if b < 16 then rowBlock00015 else rowBlock00016) else (if b < 18 then rowBlock00017 else rowBlock00018)) else (if b < 21 then (if b < 20 then rowBlock00019 else rowBlock00020) else (if b < 22 then rowBlock00021 else rowBlock00022))) else (if b < 27 then (if b < 25 then (if b < 24 then rowBlock00023 else rowBlock00024) else (if b < 26 then rowBlock00025 else rowBlock00026)) else (if b < 29 then (if b < 28 then rowBlock00027 else rowBlock00028) else (if b < 30 then rowBlock00029 else rowBlock00030))))) else (if b < 46 then (if b < 38 then (if b < 34 then (if b < 32 then rowBlock00031 else (if b < 33 then rowBlock00032 else rowBlock00033)) else (if b < 36 then (if b < 35 then rowBlock00034 else rowBlock00035) else (if b < 37 then rowBlock00036 else rowBlock00037))) else (if b < 42 then (if b < 40 then (if b < 39 then rowBlock00038 else rowBlock00039) else (if b < 41 then rowBlock00040 else rowBlock00041)) else (if b < 44 then (if b < 43 then rowBlock00042 else rowBlock00043) else (if b < 45 then rowBlock00044 else rowBlock00045)))) else (if b < 54 then (if b < 50 then (if b < 48 then (if b < 47 then rowBlock00046 else rowBlock00047) else (if b < 49 then rowBlock00048 else rowBlock00049)) else (if b < 52 then (if b < 51 then rowBlock00050 else rowBlock00051) else (if b < 53 then rowBlock00052 else rowBlock00053))) else (if b < 58 then (if b < 56 then (if b < 55 then rowBlock00054 else rowBlock00055) else (if b < 57 then rowBlock00056 else rowBlock00057)) else (if b < 60 then (if b < 59 then rowBlock00058 else rowBlock00059) else (if b < 61 then rowBlock00060 else rowBlock00061)))))) else #[]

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

end TanukiP62.OutputGraphBranchCover.Case0336
