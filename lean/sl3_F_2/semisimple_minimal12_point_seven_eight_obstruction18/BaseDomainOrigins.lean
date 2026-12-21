import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk00
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk01
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk02
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk03
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk04
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk05
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk06
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk07
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk08
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk09
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk10
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk11
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk12
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk13
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk14
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk15
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk16
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk17
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk18
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk19
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk20
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk21
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk22
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk23
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk24
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk25
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk26
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk27
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk28
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk29
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk30
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk31
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk32
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk33
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseOriginChunk34

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12SevenEightProfiles Sem12SevenEightPointDomains
set_option maxHeartbeats 16000000
set_option maxRecDepth 200000

theorem all6624_context_zero_origins (i : Fin 14)
    (ch : Fin (2^(nearPoints14 i).length)) (side : Bool) (t : Fin 12) (j : Fin 8) :
    OriginalZeroOrigin i ch side t (constraintsRows (contextId i ch side t) j) := by
  apply zero_origin_check_sound i ch side t _ (all_constraint_codes_bounded _ j)
  fin_cases i
  · fin_cases ch
    · exact context_zero_origins_choice000 side t j
    · exact context_zero_origins_choice001 side t j
    · exact context_zero_origins_choice002 side t j
    · exact context_zero_origins_choice003 side t j
    · exact context_zero_origins_choice004 side t j
    · exact context_zero_origins_choice005 side t j
    · exact context_zero_origins_choice006 side t j
    · exact context_zero_origins_choice007 side t j
  · fin_cases ch
    · exact context_zero_origins_choice008 side t j
    · exact context_zero_origins_choice009 side t j
    · exact context_zero_origins_choice010 side t j
    · exact context_zero_origins_choice011 side t j
    · exact context_zero_origins_choice012 side t j
    · exact context_zero_origins_choice013 side t j
    · exact context_zero_origins_choice014 side t j
    · exact context_zero_origins_choice015 side t j
    · exact context_zero_origins_choice016 side t j
    · exact context_zero_origins_choice017 side t j
    · exact context_zero_origins_choice018 side t j
    · exact context_zero_origins_choice019 side t j
    · exact context_zero_origins_choice020 side t j
    · exact context_zero_origins_choice021 side t j
    · exact context_zero_origins_choice022 side t j
    · exact context_zero_origins_choice023 side t j
    · exact context_zero_origins_choice024 side t j
    · exact context_zero_origins_choice025 side t j
    · exact context_zero_origins_choice026 side t j
    · exact context_zero_origins_choice027 side t j
    · exact context_zero_origins_choice028 side t j
    · exact context_zero_origins_choice029 side t j
    · exact context_zero_origins_choice030 side t j
    · exact context_zero_origins_choice031 side t j
    · exact context_zero_origins_choice032 side t j
    · exact context_zero_origins_choice033 side t j
    · exact context_zero_origins_choice034 side t j
    · exact context_zero_origins_choice035 side t j
    · exact context_zero_origins_choice036 side t j
    · exact context_zero_origins_choice037 side t j
    · exact context_zero_origins_choice038 side t j
    · exact context_zero_origins_choice039 side t j
    · exact context_zero_origins_choice040 side t j
    · exact context_zero_origins_choice041 side t j
    · exact context_zero_origins_choice042 side t j
    · exact context_zero_origins_choice043 side t j
    · exact context_zero_origins_choice044 side t j
    · exact context_zero_origins_choice045 side t j
    · exact context_zero_origins_choice046 side t j
    · exact context_zero_origins_choice047 side t j
    · exact context_zero_origins_choice048 side t j
    · exact context_zero_origins_choice049 side t j
    · exact context_zero_origins_choice050 side t j
    · exact context_zero_origins_choice051 side t j
    · exact context_zero_origins_choice052 side t j
    · exact context_zero_origins_choice053 side t j
    · exact context_zero_origins_choice054 side t j
    · exact context_zero_origins_choice055 side t j
    · exact context_zero_origins_choice056 side t j
    · exact context_zero_origins_choice057 side t j
    · exact context_zero_origins_choice058 side t j
    · exact context_zero_origins_choice059 side t j
    · exact context_zero_origins_choice060 side t j
    · exact context_zero_origins_choice061 side t j
    · exact context_zero_origins_choice062 side t j
    · exact context_zero_origins_choice063 side t j
    · exact context_zero_origins_choice064 side t j
    · exact context_zero_origins_choice065 side t j
    · exact context_zero_origins_choice066 side t j
    · exact context_zero_origins_choice067 side t j
    · exact context_zero_origins_choice068 side t j
    · exact context_zero_origins_choice069 side t j
    · exact context_zero_origins_choice070 side t j
    · exact context_zero_origins_choice071 side t j
  · fin_cases ch
    · exact context_zero_origins_choice072 side t j
    · exact context_zero_origins_choice073 side t j
    · exact context_zero_origins_choice074 side t j
    · exact context_zero_origins_choice075 side t j
    · exact context_zero_origins_choice076 side t j
    · exact context_zero_origins_choice077 side t j
    · exact context_zero_origins_choice078 side t j
    · exact context_zero_origins_choice079 side t j
  · fin_cases ch
    · exact context_zero_origins_choice080 side t j
  · fin_cases ch
    · exact context_zero_origins_choice081 side t j
  · fin_cases ch
    · exact context_zero_origins_choice082 side t j
  · fin_cases ch
    · exact context_zero_origins_choice083 side t j
  · fin_cases ch
    · exact context_zero_origins_choice084 side t j
    · exact context_zero_origins_choice085 side t j
    · exact context_zero_origins_choice086 side t j
    · exact context_zero_origins_choice087 side t j
    · exact context_zero_origins_choice088 side t j
    · exact context_zero_origins_choice089 side t j
    · exact context_zero_origins_choice090 side t j
    · exact context_zero_origins_choice091 side t j
    · exact context_zero_origins_choice092 side t j
    · exact context_zero_origins_choice093 side t j
    · exact context_zero_origins_choice094 side t j
    · exact context_zero_origins_choice095 side t j
    · exact context_zero_origins_choice096 side t j
    · exact context_zero_origins_choice097 side t j
    · exact context_zero_origins_choice098 side t j
    · exact context_zero_origins_choice099 side t j
  · fin_cases ch
    · exact context_zero_origins_choice100 side t j
    · exact context_zero_origins_choice101 side t j
    · exact context_zero_origins_choice102 side t j
    · exact context_zero_origins_choice103 side t j
    · exact context_zero_origins_choice104 side t j
    · exact context_zero_origins_choice105 side t j
    · exact context_zero_origins_choice106 side t j
    · exact context_zero_origins_choice107 side t j
    · exact context_zero_origins_choice108 side t j
    · exact context_zero_origins_choice109 side t j
    · exact context_zero_origins_choice110 side t j
    · exact context_zero_origins_choice111 side t j
    · exact context_zero_origins_choice112 side t j
    · exact context_zero_origins_choice113 side t j
    · exact context_zero_origins_choice114 side t j
    · exact context_zero_origins_choice115 side t j
    · exact context_zero_origins_choice116 side t j
    · exact context_zero_origins_choice117 side t j
    · exact context_zero_origins_choice118 side t j
    · exact context_zero_origins_choice119 side t j
    · exact context_zero_origins_choice120 side t j
    · exact context_zero_origins_choice121 side t j
    · exact context_zero_origins_choice122 side t j
    · exact context_zero_origins_choice123 side t j
    · exact context_zero_origins_choice124 side t j
    · exact context_zero_origins_choice125 side t j
    · exact context_zero_origins_choice126 side t j
    · exact context_zero_origins_choice127 side t j
    · exact context_zero_origins_choice128 side t j
    · exact context_zero_origins_choice129 side t j
    · exact context_zero_origins_choice130 side t j
    · exact context_zero_origins_choice131 side t j
  · fin_cases ch
    · exact context_zero_origins_choice132 side t j
    · exact context_zero_origins_choice133 side t j
    · exact context_zero_origins_choice134 side t j
    · exact context_zero_origins_choice135 side t j
    · exact context_zero_origins_choice136 side t j
    · exact context_zero_origins_choice137 side t j
    · exact context_zero_origins_choice138 side t j
    · exact context_zero_origins_choice139 side t j
    · exact context_zero_origins_choice140 side t j
    · exact context_zero_origins_choice141 side t j
    · exact context_zero_origins_choice142 side t j
    · exact context_zero_origins_choice143 side t j
    · exact context_zero_origins_choice144 side t j
    · exact context_zero_origins_choice145 side t j
    · exact context_zero_origins_choice146 side t j
    · exact context_zero_origins_choice147 side t j
    · exact context_zero_origins_choice148 side t j
    · exact context_zero_origins_choice149 side t j
    · exact context_zero_origins_choice150 side t j
    · exact context_zero_origins_choice151 side t j
    · exact context_zero_origins_choice152 side t j
    · exact context_zero_origins_choice153 side t j
    · exact context_zero_origins_choice154 side t j
    · exact context_zero_origins_choice155 side t j
    · exact context_zero_origins_choice156 side t j
    · exact context_zero_origins_choice157 side t j
    · exact context_zero_origins_choice158 side t j
    · exact context_zero_origins_choice159 side t j
    · exact context_zero_origins_choice160 side t j
    · exact context_zero_origins_choice161 side t j
    · exact context_zero_origins_choice162 side t j
    · exact context_zero_origins_choice163 side t j
    · exact context_zero_origins_choice164 side t j
    · exact context_zero_origins_choice165 side t j
    · exact context_zero_origins_choice166 side t j
    · exact context_zero_origins_choice167 side t j
    · exact context_zero_origins_choice168 side t j
    · exact context_zero_origins_choice169 side t j
    · exact context_zero_origins_choice170 side t j
    · exact context_zero_origins_choice171 side t j
    · exact context_zero_origins_choice172 side t j
    · exact context_zero_origins_choice173 side t j
    · exact context_zero_origins_choice174 side t j
    · exact context_zero_origins_choice175 side t j
    · exact context_zero_origins_choice176 side t j
    · exact context_zero_origins_choice177 side t j
    · exact context_zero_origins_choice178 side t j
    · exact context_zero_origins_choice179 side t j
    · exact context_zero_origins_choice180 side t j
    · exact context_zero_origins_choice181 side t j
    · exact context_zero_origins_choice182 side t j
    · exact context_zero_origins_choice183 side t j
    · exact context_zero_origins_choice184 side t j
    · exact context_zero_origins_choice185 side t j
    · exact context_zero_origins_choice186 side t j
    · exact context_zero_origins_choice187 side t j
    · exact context_zero_origins_choice188 side t j
    · exact context_zero_origins_choice189 side t j
    · exact context_zero_origins_choice190 side t j
    · exact context_zero_origins_choice191 side t j
    · exact context_zero_origins_choice192 side t j
    · exact context_zero_origins_choice193 side t j
    · exact context_zero_origins_choice194 side t j
    · exact context_zero_origins_choice195 side t j
  · fin_cases ch
    · exact context_zero_origins_choice196 side t j
    · exact context_zero_origins_choice197 side t j
    · exact context_zero_origins_choice198 side t j
    · exact context_zero_origins_choice199 side t j
    · exact context_zero_origins_choice200 side t j
    · exact context_zero_origins_choice201 side t j
    · exact context_zero_origins_choice202 side t j
    · exact context_zero_origins_choice203 side t j
  · fin_cases ch
    · exact context_zero_origins_choice204 side t j
    · exact context_zero_origins_choice205 side t j
    · exact context_zero_origins_choice206 side t j
    · exact context_zero_origins_choice207 side t j
    · exact context_zero_origins_choice208 side t j
    · exact context_zero_origins_choice209 side t j
    · exact context_zero_origins_choice210 side t j
    · exact context_zero_origins_choice211 side t j
    · exact context_zero_origins_choice212 side t j
    · exact context_zero_origins_choice213 side t j
    · exact context_zero_origins_choice214 side t j
    · exact context_zero_origins_choice215 side t j
    · exact context_zero_origins_choice216 side t j
    · exact context_zero_origins_choice217 side t j
    · exact context_zero_origins_choice218 side t j
    · exact context_zero_origins_choice219 side t j
    · exact context_zero_origins_choice220 side t j
    · exact context_zero_origins_choice221 side t j
    · exact context_zero_origins_choice222 side t j
    · exact context_zero_origins_choice223 side t j
    · exact context_zero_origins_choice224 side t j
    · exact context_zero_origins_choice225 side t j
    · exact context_zero_origins_choice226 side t j
    · exact context_zero_origins_choice227 side t j
    · exact context_zero_origins_choice228 side t j
    · exact context_zero_origins_choice229 side t j
    · exact context_zero_origins_choice230 side t j
    · exact context_zero_origins_choice231 side t j
    · exact context_zero_origins_choice232 side t j
    · exact context_zero_origins_choice233 side t j
    · exact context_zero_origins_choice234 side t j
    · exact context_zero_origins_choice235 side t j
  · fin_cases ch
    · exact context_zero_origins_choice236 side t j
    · exact context_zero_origins_choice237 side t j
    · exact context_zero_origins_choice238 side t j
    · exact context_zero_origins_choice239 side t j
    · exact context_zero_origins_choice240 side t j
    · exact context_zero_origins_choice241 side t j
    · exact context_zero_origins_choice242 side t j
    · exact context_zero_origins_choice243 side t j
  · fin_cases ch
    · exact context_zero_origins_choice244 side t j
    · exact context_zero_origins_choice245 side t j
    · exact context_zero_origins_choice246 side t j
    · exact context_zero_origins_choice247 side t j
    · exact context_zero_origins_choice248 side t j
    · exact context_zero_origins_choice249 side t j
    · exact context_zero_origins_choice250 side t j
    · exact context_zero_origins_choice251 side t j
    · exact context_zero_origins_choice252 side t j
    · exact context_zero_origins_choice253 side t j
    · exact context_zero_origins_choice254 side t j
    · exact context_zero_origins_choice255 side t j
    · exact context_zero_origins_choice256 side t j
    · exact context_zero_origins_choice257 side t j
    · exact context_zero_origins_choice258 side t j
    · exact context_zero_origins_choice259 side t j
    · exact context_zero_origins_choice260 side t j
    · exact context_zero_origins_choice261 side t j
    · exact context_zero_origins_choice262 side t j
    · exact context_zero_origins_choice263 side t j
    · exact context_zero_origins_choice264 side t j
    · exact context_zero_origins_choice265 side t j
    · exact context_zero_origins_choice266 side t j
    · exact context_zero_origins_choice267 side t j
    · exact context_zero_origins_choice268 side t j
    · exact context_zero_origins_choice269 side t j
    · exact context_zero_origins_choice270 side t j
    · exact context_zero_origins_choice271 side t j
    · exact context_zero_origins_choice272 side t j
    · exact context_zero_origins_choice273 side t j
    · exact context_zero_origins_choice274 side t j
    · exact context_zero_origins_choice275 side t j

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all6624_context_zero_origins
