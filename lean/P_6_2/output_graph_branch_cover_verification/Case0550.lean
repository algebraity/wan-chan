import P_6_2.output_graph_branch_cover_verification.Case0550Part000
import P_6_2.output_graph_branch_cover_verification.Case0550Part001

set_option maxHeartbeats 0
set_option maxRecDepth 100000

namespace TanukiP62.OutputGraphBranchCover.Case0550

def nodeCount : Nat := 3609
def rootIndex : Nat := 3608
def caseKey : Nat := 4321552660

def weights : Array Nat := #[0,2,3,5,3,5,4,6,3,5,6,8,4,6,5,7,3,5,4,6,6,8,5,7,4,6,5,7,5,7,4,6,3,5,6,8,6,8,7,9,4,6,7,9,5,7,6,8,4,6,5,7,7,9,6,8,7,9,8,10,8,10,7,9,3,5,4,6,4,6,7,9,6,8,7,9,5,7,8,10,6,8,5,7,7,9,8,10,7,9,6,8,6,8,7,9,4,6,5,7,5,7,8,10,5,7,6,8,4,6,7,9,5,7,4,6,6,8,7,9,8,10,7,9,7,9,8,10,4,4,5,5,5,5,4,4,5,5,6,6,8,8,7,7,7,7,6,6,8,8,5,5,6,6,5,5,9,9,6,6,5,5,6,6,6,6,5,5,4,4,5,5,7,7,6,6,6,6,5,5,7,7,4,4,7,7,6,6,10,10,7,7,7,7,6,6,6,6,7,7,8,8,7,7,9,9,10,10,10,10,7,7,9,9,8,8,9,9,6,6,10,10,9,9,6,6,5,5,5,5,6,6,5,5,4,4,6,6,7,7,7,7,4,4,6,6,5,5,8,8,5,5,9,9,8,8]
def originalPoints : Array Nat := #[0,1,10,11,12,13,6,7,16,17,26,27,28,29,22,23,32,33,42,43,44,45,38,39,48,49,58,59,60,61,54,55,128,129,138,139,140,141,134,135,144,145,154,155,156,157,150,151,160,161,170,171,172,173,166,167,176,177,186,187,188,189,182,183,200,201,194,195,196,197,206,207,216,217,210,211,212,213,222,223,232,233,226,227,228,229,238,239,248,249,242,243,244,245,254,255,72,73,66,67,68,69,78,79,88,89,82,83,84,85,94,95,104,105,98,99,100,101,110,111,120,121,114,115,116,117,126,127,2,3,8,9,14,15,4,5,18,19,24,25,30,31,20,21,34,35,40,41,46,47,36,37,50,51,56,57,62,63,52,53,130,131,136,137,142,143,132,133,146,147,152,153,158,159,148,149,162,163,168,169,174,175,164,165,178,179,184,185,190,191,180,181,202,203,192,193,198,199,204,205,218,219,208,209,214,215,220,221,234,235,224,225,230,231,236,237,250,251,240,241,246,247,252,253,74,75,64,65,70,71,76,77,90,91,80,81,86,87,92,93,106,107,96,97,102,103,108,109,122,123,112,113,118,119,124,125]
def profileRows : Array Nat := #[79,1,90,108,142,2,4,8,240,16,32,64,128]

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

end TanukiP62.OutputGraphBranchCover.Case0550
