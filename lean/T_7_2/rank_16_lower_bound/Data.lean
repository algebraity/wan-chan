import T_7_2.rank_16_lower_bound.DataTypes
import T_7_2.rank_16_lower_bound.MapsPart000
import T_7_2.rank_16_lower_bound.MapsPart001
import T_7_2.rank_16_lower_bound.MapsPart002
import T_7_2.rank_16_lower_bound.MapsPart003
import T_7_2.rank_16_lower_bound.MapsPart004
import T_7_2.rank_16_lower_bound.MapsPart005
import T_7_2.rank_16_lower_bound.MapsPart006
import T_7_2.rank_16_lower_bound.MapsPart007
import T_7_2.rank_16_lower_bound.MapsPart008
import T_7_2.rank_16_lower_bound.MapsPart009
import T_7_2.rank_16_lower_bound.MapsPart010
import T_7_2.rank_16_lower_bound.MapsPart011
import T_7_2.rank_16_lower_bound.MapsPart012
import T_7_2.rank_16_lower_bound.MapsPart013
import T_7_2.rank_16_lower_bound.NodesPart000
import T_7_2.rank_16_lower_bound.NodesPart001
import T_7_2.rank_16_lower_bound.NodesPart002
import T_7_2.rank_16_lower_bound.NodesPart003
import T_7_2.rank_16_lower_bound.NodesPart004
import T_7_2.rank_16_lower_bound.NodesPart005
import T_7_2.rank_16_lower_bound.NodesPart006

namespace TanukiT72.InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def getMap (i : Nat) : RawIsotopy :=
  if i < 441 then (if i < 224 then (if i < 96 then (if i < 32 then (getMapPart000 i) else (if i < 64 then (getMapPart001 i) else (getMapPart002 i))) else (if i < 160 then (if i < 128 then (getMapPart003 i) else (getMapPart004 i)) else (if i < 192 then (getMapPart005 i) else (getMapPart006 i)))) else (if i < 320 then (if i < 256 then (getMapPart007 i) else (if i < 288 then (getMapPart008 i) else (getMapPart009 i))) else (if i < 384 then (if i < 352 then (getMapPart010 i) else (getMapPart011 i)) else (if i < 416 then (getMapPart012 i) else (getMapPart013 i))))) else default

def mapCount : Nat := 441

def getNode (i : Nat) : RawSupportNode :=
  if i < 200 then (if i < 96 then (if i < 32 then (getNodePart000 i) else (if i < 64 then (getNodePart001 i) else (getNodePart002 i))) else (if i < 160 then (if i < 128 then (getNodePart003 i) else (getNodePart004 i)) else (if i < 192 then (getNodePart005 i) else (getNodePart006 i)))) else default

def nodeCount : Nat := 200

def rootIndex : Nat := 199
end TanukiT72.InternalRank16Data
