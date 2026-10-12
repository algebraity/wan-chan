import P_6_2.all_prefix_conditional_output_support.Finite0
import P_6_2.all_prefix_conditional_output_support.Finite8
import P_6_2.all_prefix_conditional_output_support.Finite16
import P_6_2.all_prefix_conditional_output_support.Finite24
import P_6_2.all_prefix_conditional_output_support.Finite32
import P_6_2.all_prefix_conditional_output_support.Finite40
import P_6_2.all_prefix_conditional_output_support.Finite48
import P_6_2.all_prefix_conditional_output_support.Finite56
import P_6_2.all_prefix_conditional_output_support.Finite64
import P_6_2.all_prefix_conditional_output_support.Finite72
import P_6_2.all_prefix_conditional_output_support.Finite80
import P_6_2.all_prefix_conditional_output_support.Finite88
import P_6_2.all_prefix_conditional_output_support.Finite96
import P_6_2.all_prefix_conditional_output_support.Finite104
import P_6_2.all_prefix_conditional_output_support.Finite112
import P_6_2.all_prefix_conditional_output_support.Finite120
import P_6_2.all_prefix_conditional_output_support.Finite128
import P_6_2.all_prefix_conditional_output_support.Finite136
import P_6_2.all_prefix_conditional_output_support.Finite144
import P_6_2.all_prefix_conditional_output_support.Finite152
import P_6_2.all_prefix_conditional_output_support.Finite160
import P_6_2.all_prefix_conditional_output_support.Finite168
import P_6_2.all_prefix_conditional_output_support.Finite176
import P_6_2.all_prefix_conditional_output_support.Finite184
import P_6_2.all_prefix_conditional_output_support.Finite192
import P_6_2.all_prefix_conditional_output_support.Finite200
import P_6_2.all_prefix_conditional_output_support.Finite208
import P_6_2.all_prefix_conditional_output_support.Finite216
import P_6_2.all_prefix_conditional_output_support.Finite224
import P_6_2.all_prefix_conditional_output_support.Finite232
import P_6_2.all_prefix_conditional_output_support.Finite240
import P_6_2.all_prefix_conditional_output_support.Finite248
import P_6_2.all_prefix_conditional_output_support.Finite256
import P_6_2.all_prefix_conditional_output_support.Finite264
import P_6_2.all_prefix_conditional_output_support.Finite272
import P_6_2.all_prefix_conditional_output_support.Finite280
import P_6_2.all_prefix_conditional_output_support.Finite288
import P_6_2.all_prefix_conditional_output_support.Finite296
import P_6_2.all_prefix_conditional_output_support.Finite304
import P_6_2.all_prefix_conditional_output_support.Finite312
import P_6_2.all_prefix_conditional_output_support.Finite320
import P_6_2.all_prefix_conditional_output_support.Finite328
import P_6_2.all_prefix_conditional_output_support.Finite336

namespace TanukiP62.AllPrefixConditionalOutput
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem all_certificates : ∀ i : Fin 342,NatValid i ∧ MaskValid i ∧ CoverValid i ∧ ScopeValid i := by
  intro i
  fin_cases i
  · exact finite_0 ⟨0,by decide⟩
  · exact finite_0 ⟨1,by decide⟩
  · exact finite_0 ⟨2,by decide⟩
  · exact finite_0 ⟨3,by decide⟩
  · exact finite_0 ⟨4,by decide⟩
  · exact finite_0 ⟨5,by decide⟩
  · exact finite_0 ⟨6,by decide⟩
  · exact finite_0 ⟨7,by decide⟩
  · exact finite_8 ⟨0,by decide⟩
  · exact finite_8 ⟨1,by decide⟩
  · exact finite_8 ⟨2,by decide⟩
  · exact finite_8 ⟨3,by decide⟩
  · exact finite_8 ⟨4,by decide⟩
  · exact finite_8 ⟨5,by decide⟩
  · exact finite_8 ⟨6,by decide⟩
  · exact finite_8 ⟨7,by decide⟩
  · exact finite_16 ⟨0,by decide⟩
  · exact finite_16 ⟨1,by decide⟩
  · exact finite_16 ⟨2,by decide⟩
  · exact finite_16 ⟨3,by decide⟩
  · exact finite_16 ⟨4,by decide⟩
  · exact finite_16 ⟨5,by decide⟩
  · exact finite_16 ⟨6,by decide⟩
  · exact finite_16 ⟨7,by decide⟩
  · exact finite_24 ⟨0,by decide⟩
  · exact finite_24 ⟨1,by decide⟩
  · exact finite_24 ⟨2,by decide⟩
  · exact finite_24 ⟨3,by decide⟩
  · exact finite_24 ⟨4,by decide⟩
  · exact finite_24 ⟨5,by decide⟩
  · exact finite_24 ⟨6,by decide⟩
  · exact finite_24 ⟨7,by decide⟩
  · exact finite_32 ⟨0,by decide⟩
  · exact finite_32 ⟨1,by decide⟩
  · exact finite_32 ⟨2,by decide⟩
  · exact finite_32 ⟨3,by decide⟩
  · exact finite_32 ⟨4,by decide⟩
  · exact finite_32 ⟨5,by decide⟩
  · exact finite_32 ⟨6,by decide⟩
  · exact finite_32 ⟨7,by decide⟩
  · exact finite_40 ⟨0,by decide⟩
  · exact finite_40 ⟨1,by decide⟩
  · exact finite_40 ⟨2,by decide⟩
  · exact finite_40 ⟨3,by decide⟩
  · exact finite_40 ⟨4,by decide⟩
  · exact finite_40 ⟨5,by decide⟩
  · exact finite_40 ⟨6,by decide⟩
  · exact finite_40 ⟨7,by decide⟩
  · exact finite_48 ⟨0,by decide⟩
  · exact finite_48 ⟨1,by decide⟩
  · exact finite_48 ⟨2,by decide⟩
  · exact finite_48 ⟨3,by decide⟩
  · exact finite_48 ⟨4,by decide⟩
  · exact finite_48 ⟨5,by decide⟩
  · exact finite_48 ⟨6,by decide⟩
  · exact finite_48 ⟨7,by decide⟩
  · exact finite_56 ⟨0,by decide⟩
  · exact finite_56 ⟨1,by decide⟩
  · exact finite_56 ⟨2,by decide⟩
  · exact finite_56 ⟨3,by decide⟩
  · exact finite_56 ⟨4,by decide⟩
  · exact finite_56 ⟨5,by decide⟩
  · exact finite_56 ⟨6,by decide⟩
  · exact finite_56 ⟨7,by decide⟩
  · exact finite_64 ⟨0,by decide⟩
  · exact finite_64 ⟨1,by decide⟩
  · exact finite_64 ⟨2,by decide⟩
  · exact finite_64 ⟨3,by decide⟩
  · exact finite_64 ⟨4,by decide⟩
  · exact finite_64 ⟨5,by decide⟩
  · exact finite_64 ⟨6,by decide⟩
  · exact finite_64 ⟨7,by decide⟩
  · exact finite_72 ⟨0,by decide⟩
  · exact finite_72 ⟨1,by decide⟩
  · exact finite_72 ⟨2,by decide⟩
  · exact finite_72 ⟨3,by decide⟩
  · exact finite_72 ⟨4,by decide⟩
  · exact finite_72 ⟨5,by decide⟩
  · exact finite_72 ⟨6,by decide⟩
  · exact finite_72 ⟨7,by decide⟩
  · exact finite_80 ⟨0,by decide⟩
  · exact finite_80 ⟨1,by decide⟩
  · exact finite_80 ⟨2,by decide⟩
  · exact finite_80 ⟨3,by decide⟩
  · exact finite_80 ⟨4,by decide⟩
  · exact finite_80 ⟨5,by decide⟩
  · exact finite_80 ⟨6,by decide⟩
  · exact finite_80 ⟨7,by decide⟩
  · exact finite_88 ⟨0,by decide⟩
  · exact finite_88 ⟨1,by decide⟩
  · exact finite_88 ⟨2,by decide⟩
  · exact finite_88 ⟨3,by decide⟩
  · exact finite_88 ⟨4,by decide⟩
  · exact finite_88 ⟨5,by decide⟩
  · exact finite_88 ⟨6,by decide⟩
  · exact finite_88 ⟨7,by decide⟩
  · exact finite_96 ⟨0,by decide⟩
  · exact finite_96 ⟨1,by decide⟩
  · exact finite_96 ⟨2,by decide⟩
  · exact finite_96 ⟨3,by decide⟩
  · exact finite_96 ⟨4,by decide⟩
  · exact finite_96 ⟨5,by decide⟩
  · exact finite_96 ⟨6,by decide⟩
  · exact finite_96 ⟨7,by decide⟩
  · exact finite_104 ⟨0,by decide⟩
  · exact finite_104 ⟨1,by decide⟩
  · exact finite_104 ⟨2,by decide⟩
  · exact finite_104 ⟨3,by decide⟩
  · exact finite_104 ⟨4,by decide⟩
  · exact finite_104 ⟨5,by decide⟩
  · exact finite_104 ⟨6,by decide⟩
  · exact finite_104 ⟨7,by decide⟩
  · exact finite_112 ⟨0,by decide⟩
  · exact finite_112 ⟨1,by decide⟩
  · exact finite_112 ⟨2,by decide⟩
  · exact finite_112 ⟨3,by decide⟩
  · exact finite_112 ⟨4,by decide⟩
  · exact finite_112 ⟨5,by decide⟩
  · exact finite_112 ⟨6,by decide⟩
  · exact finite_112 ⟨7,by decide⟩
  · exact finite_120 ⟨0,by decide⟩
  · exact finite_120 ⟨1,by decide⟩
  · exact finite_120 ⟨2,by decide⟩
  · exact finite_120 ⟨3,by decide⟩
  · exact finite_120 ⟨4,by decide⟩
  · exact finite_120 ⟨5,by decide⟩
  · exact finite_120 ⟨6,by decide⟩
  · exact finite_120 ⟨7,by decide⟩
  · exact finite_128 ⟨0,by decide⟩
  · exact finite_128 ⟨1,by decide⟩
  · exact finite_128 ⟨2,by decide⟩
  · exact finite_128 ⟨3,by decide⟩
  · exact finite_128 ⟨4,by decide⟩
  · exact finite_128 ⟨5,by decide⟩
  · exact finite_128 ⟨6,by decide⟩
  · exact finite_128 ⟨7,by decide⟩
  · exact finite_136 ⟨0,by decide⟩
  · exact finite_136 ⟨1,by decide⟩
  · exact finite_136 ⟨2,by decide⟩
  · exact finite_136 ⟨3,by decide⟩
  · exact finite_136 ⟨4,by decide⟩
  · exact finite_136 ⟨5,by decide⟩
  · exact finite_136 ⟨6,by decide⟩
  · exact finite_136 ⟨7,by decide⟩
  · exact finite_144 ⟨0,by decide⟩
  · exact finite_144 ⟨1,by decide⟩
  · exact finite_144 ⟨2,by decide⟩
  · exact finite_144 ⟨3,by decide⟩
  · exact finite_144 ⟨4,by decide⟩
  · exact finite_144 ⟨5,by decide⟩
  · exact finite_144 ⟨6,by decide⟩
  · exact finite_144 ⟨7,by decide⟩
  · exact finite_152 ⟨0,by decide⟩
  · exact finite_152 ⟨1,by decide⟩
  · exact finite_152 ⟨2,by decide⟩
  · exact finite_152 ⟨3,by decide⟩
  · exact finite_152 ⟨4,by decide⟩
  · exact finite_152 ⟨5,by decide⟩
  · exact finite_152 ⟨6,by decide⟩
  · exact finite_152 ⟨7,by decide⟩
  · exact finite_160 ⟨0,by decide⟩
  · exact finite_160 ⟨1,by decide⟩
  · exact finite_160 ⟨2,by decide⟩
  · exact finite_160 ⟨3,by decide⟩
  · exact finite_160 ⟨4,by decide⟩
  · exact finite_160 ⟨5,by decide⟩
  · exact finite_160 ⟨6,by decide⟩
  · exact finite_160 ⟨7,by decide⟩
  · exact finite_168 ⟨0,by decide⟩
  · exact finite_168 ⟨1,by decide⟩
  · exact finite_168 ⟨2,by decide⟩
  · exact finite_168 ⟨3,by decide⟩
  · exact finite_168 ⟨4,by decide⟩
  · exact finite_168 ⟨5,by decide⟩
  · exact finite_168 ⟨6,by decide⟩
  · exact finite_168 ⟨7,by decide⟩
  · exact finite_176 ⟨0,by decide⟩
  · exact finite_176 ⟨1,by decide⟩
  · exact finite_176 ⟨2,by decide⟩
  · exact finite_176 ⟨3,by decide⟩
  · exact finite_176 ⟨4,by decide⟩
  · exact finite_176 ⟨5,by decide⟩
  · exact finite_176 ⟨6,by decide⟩
  · exact finite_176 ⟨7,by decide⟩
  · exact finite_184 ⟨0,by decide⟩
  · exact finite_184 ⟨1,by decide⟩
  · exact finite_184 ⟨2,by decide⟩
  · exact finite_184 ⟨3,by decide⟩
  · exact finite_184 ⟨4,by decide⟩
  · exact finite_184 ⟨5,by decide⟩
  · exact finite_184 ⟨6,by decide⟩
  · exact finite_184 ⟨7,by decide⟩
  · exact finite_192 ⟨0,by decide⟩
  · exact finite_192 ⟨1,by decide⟩
  · exact finite_192 ⟨2,by decide⟩
  · exact finite_192 ⟨3,by decide⟩
  · exact finite_192 ⟨4,by decide⟩
  · exact finite_192 ⟨5,by decide⟩
  · exact finite_192 ⟨6,by decide⟩
  · exact finite_192 ⟨7,by decide⟩
  · exact finite_200 ⟨0,by decide⟩
  · exact finite_200 ⟨1,by decide⟩
  · exact finite_200 ⟨2,by decide⟩
  · exact finite_200 ⟨3,by decide⟩
  · exact finite_200 ⟨4,by decide⟩
  · exact finite_200 ⟨5,by decide⟩
  · exact finite_200 ⟨6,by decide⟩
  · exact finite_200 ⟨7,by decide⟩
  · exact finite_208 ⟨0,by decide⟩
  · exact finite_208 ⟨1,by decide⟩
  · exact finite_208 ⟨2,by decide⟩
  · exact finite_208 ⟨3,by decide⟩
  · exact finite_208 ⟨4,by decide⟩
  · exact finite_208 ⟨5,by decide⟩
  · exact finite_208 ⟨6,by decide⟩
  · exact finite_208 ⟨7,by decide⟩
  · exact finite_216 ⟨0,by decide⟩
  · exact finite_216 ⟨1,by decide⟩
  · exact finite_216 ⟨2,by decide⟩
  · exact finite_216 ⟨3,by decide⟩
  · exact finite_216 ⟨4,by decide⟩
  · exact finite_216 ⟨5,by decide⟩
  · exact finite_216 ⟨6,by decide⟩
  · exact finite_216 ⟨7,by decide⟩
  · exact finite_224 ⟨0,by decide⟩
  · exact finite_224 ⟨1,by decide⟩
  · exact finite_224 ⟨2,by decide⟩
  · exact finite_224 ⟨3,by decide⟩
  · exact finite_224 ⟨4,by decide⟩
  · exact finite_224 ⟨5,by decide⟩
  · exact finite_224 ⟨6,by decide⟩
  · exact finite_224 ⟨7,by decide⟩
  · exact finite_232 ⟨0,by decide⟩
  · exact finite_232 ⟨1,by decide⟩
  · exact finite_232 ⟨2,by decide⟩
  · exact finite_232 ⟨3,by decide⟩
  · exact finite_232 ⟨4,by decide⟩
  · exact finite_232 ⟨5,by decide⟩
  · exact finite_232 ⟨6,by decide⟩
  · exact finite_232 ⟨7,by decide⟩
  · exact finite_240 ⟨0,by decide⟩
  · exact finite_240 ⟨1,by decide⟩
  · exact finite_240 ⟨2,by decide⟩
  · exact finite_240 ⟨3,by decide⟩
  · exact finite_240 ⟨4,by decide⟩
  · exact finite_240 ⟨5,by decide⟩
  · exact finite_240 ⟨6,by decide⟩
  · exact finite_240 ⟨7,by decide⟩
  · exact finite_248 ⟨0,by decide⟩
  · exact finite_248 ⟨1,by decide⟩
  · exact finite_248 ⟨2,by decide⟩
  · exact finite_248 ⟨3,by decide⟩
  · exact finite_248 ⟨4,by decide⟩
  · exact finite_248 ⟨5,by decide⟩
  · exact finite_248 ⟨6,by decide⟩
  · exact finite_248 ⟨7,by decide⟩
  · exact finite_256 ⟨0,by decide⟩
  · exact finite_256 ⟨1,by decide⟩
  · exact finite_256 ⟨2,by decide⟩
  · exact finite_256 ⟨3,by decide⟩
  · exact finite_256 ⟨4,by decide⟩
  · exact finite_256 ⟨5,by decide⟩
  · exact finite_256 ⟨6,by decide⟩
  · exact finite_256 ⟨7,by decide⟩
  · exact finite_264 ⟨0,by decide⟩
  · exact finite_264 ⟨1,by decide⟩
  · exact finite_264 ⟨2,by decide⟩
  · exact finite_264 ⟨3,by decide⟩
  · exact finite_264 ⟨4,by decide⟩
  · exact finite_264 ⟨5,by decide⟩
  · exact finite_264 ⟨6,by decide⟩
  · exact finite_264 ⟨7,by decide⟩
  · exact finite_272 ⟨0,by decide⟩
  · exact finite_272 ⟨1,by decide⟩
  · exact finite_272 ⟨2,by decide⟩
  · exact finite_272 ⟨3,by decide⟩
  · exact finite_272 ⟨4,by decide⟩
  · exact finite_272 ⟨5,by decide⟩
  · exact finite_272 ⟨6,by decide⟩
  · exact finite_272 ⟨7,by decide⟩
  · exact finite_280 ⟨0,by decide⟩
  · exact finite_280 ⟨1,by decide⟩
  · exact finite_280 ⟨2,by decide⟩
  · exact finite_280 ⟨3,by decide⟩
  · exact finite_280 ⟨4,by decide⟩
  · exact finite_280 ⟨5,by decide⟩
  · exact finite_280 ⟨6,by decide⟩
  · exact finite_280 ⟨7,by decide⟩
  · exact finite_288 ⟨0,by decide⟩
  · exact finite_288 ⟨1,by decide⟩
  · exact finite_288 ⟨2,by decide⟩
  · exact finite_288 ⟨3,by decide⟩
  · exact finite_288 ⟨4,by decide⟩
  · exact finite_288 ⟨5,by decide⟩
  · exact finite_288 ⟨6,by decide⟩
  · exact finite_288 ⟨7,by decide⟩
  · exact finite_296 ⟨0,by decide⟩
  · exact finite_296 ⟨1,by decide⟩
  · exact finite_296 ⟨2,by decide⟩
  · exact finite_296 ⟨3,by decide⟩
  · exact finite_296 ⟨4,by decide⟩
  · exact finite_296 ⟨5,by decide⟩
  · exact finite_296 ⟨6,by decide⟩
  · exact finite_296 ⟨7,by decide⟩
  · exact finite_304 ⟨0,by decide⟩
  · exact finite_304 ⟨1,by decide⟩
  · exact finite_304 ⟨2,by decide⟩
  · exact finite_304 ⟨3,by decide⟩
  · exact finite_304 ⟨4,by decide⟩
  · exact finite_304 ⟨5,by decide⟩
  · exact finite_304 ⟨6,by decide⟩
  · exact finite_304 ⟨7,by decide⟩
  · exact finite_312 ⟨0,by decide⟩
  · exact finite_312 ⟨1,by decide⟩
  · exact finite_312 ⟨2,by decide⟩
  · exact finite_312 ⟨3,by decide⟩
  · exact finite_312 ⟨4,by decide⟩
  · exact finite_312 ⟨5,by decide⟩
  · exact finite_312 ⟨6,by decide⟩
  · exact finite_312 ⟨7,by decide⟩
  · exact finite_320 ⟨0,by decide⟩
  · exact finite_320 ⟨1,by decide⟩
  · exact finite_320 ⟨2,by decide⟩
  · exact finite_320 ⟨3,by decide⟩
  · exact finite_320 ⟨4,by decide⟩
  · exact finite_320 ⟨5,by decide⟩
  · exact finite_320 ⟨6,by decide⟩
  · exact finite_320 ⟨7,by decide⟩
  · exact finite_328 ⟨0,by decide⟩
  · exact finite_328 ⟨1,by decide⟩
  · exact finite_328 ⟨2,by decide⟩
  · exact finite_328 ⟨3,by decide⟩
  · exact finite_328 ⟨4,by decide⟩
  · exact finite_328 ⟨5,by decide⟩
  · exact finite_328 ⟨6,by decide⟩
  · exact finite_328 ⟨7,by decide⟩
  · exact finite_336 ⟨0,by decide⟩
  · exact finite_336 ⟨1,by decide⟩
  · exact finite_336 ⟨2,by decide⟩
  · exact finite_336 ⟨3,by decide⟩
  · exact finite_336 ⟨4,by decide⟩
  · exact finite_336 ⟨5,by decide⟩

#print axioms all_certificates
end TanukiP62.AllPrefixConditionalOutput
