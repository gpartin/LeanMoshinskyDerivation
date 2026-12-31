import LeanMoshinskyDerivation
import Lean.Util.CollectAxioms

open Lean Elab Command

run_cmd do
  let env ← getEnv
  for i in [:env.header.moduleNames.size] do
    let mod := env.header.moduleNames[i]!
    if Name.isPrefixOf `LeanMoshinskyDerivation mod then
      logInfo m!"AUDITED_MODULE {mod}"
      for decl in env.header.moduleData[i]!.constNames do
        let some info := env.find? decl | throwError "Missing declaration {decl}"
        if info.isUnsafe then throwError "Unsafe production declaration {decl}"
        for ax in ← Lean.collectAxioms decl do
          unless ax == ``propext || ax == ``Classical.choice || ax == ``Quot.sound do
            throwError "Unexpected axiom {ax} in {decl}"
  logInfo "C19_MOSHINSKY_AUDIT_PASS"


#check C19Talbot.nativeEnvelope_action_step
#check C19Talbot.nativeEnvelope_converges
#check C19Wigner.unitPhase_sub_le
#check fourierIntegral_gaussian
#check integral_gaussian_complex_Ioi
#print axioms Moshinsky.spectralKernel_eq_gaussian
#print axioms Moshinsky.spectralKernel_tendsto_fresnel
#print axioms Moshinsky.apertureProfile_eq_fresnelArc
#print axioms Moshinsky.dampedAperture_tendsto_profile
#print axioms Moshinsky.apodizedEdge_intensity_tendsto_quarter
#print axioms Moshinsky.native_fourier_window_error
#print axioms Moshinsky.native_finite_shutter_fresnel
#print axioms Moshinsky.fresnel_tail_bound
#print axioms Moshinsky.aperture_intensity_tendsto_quarter
#print axioms Moshinsky.shutter_native_action_step
#print axioms Moshinsky.native_shutter_quarter_intensity
#check MeasureTheory.integral_add_right_eq_self
#check IsCompact.uniformContinuousOn_of_continuous
#check C19Talbot.nativeEnvelope_converges
#print axioms Moshinsky.movingAperture_translation
#print axioms Moshinsky.moving_front_quarter
#print axioms Moshinsky.movingSpectrum_shift
#print axioms Moshinsky.moving_damping_uniform
#print axioms Moshinsky.native_moving_shutter_uniform
#print axioms Moshinsky.native_moving_front_quarter_uniform

#check TauCeti.hasDerivAt_fresnelC
#check TauCeti.hasDerivAt_fresnelS
#print axioms Moshinsky.fresnelArc_eq_tauCeti
#print axioms Moshinsky.apertureProfile_eq_tauCeti
#print axioms Moshinsky.native_finite_shutter_tauCeti
#print axioms Moshinsky.native_moving_shutter_tauCeti
#print axioms Moshinsky.aperture_tauCeti_exists_positive_ne_zero
