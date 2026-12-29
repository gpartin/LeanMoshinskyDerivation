# Diffraction in time from the centered C19 update

This Lean project derives Moshinsky's finite-aperture Fresnel field in
the free transverse first variation of the unchanged V40.5 action.
A unit-amplitude zero-momentum packet is prepared using the spectrum of
the illuminated interval behind the shutter. The measured intensity at
the edge approaches one quarter as the rear edge recedes.

| Result | Lean declaration |
| --- | --- |
| Fresnel fundamental solution from the Gaussian-regulated Fourier phase | `Moshinsky.spectralKernel_tendsto_fresnel` |
| Finite aperture field in terms of its two Fresnel endpoints | `Moshinsky.apertureProfile_eq_fresnelArc` |
| Fourier transform of the prepared aperture gives that field as damping vanishes | `Moshinsky.dampedAperture_tendsto_profile` |
| Both tangent field updates come from the native action | `Moshinsky.shutter_native_action_step` |
| Finite aperture profile can be measured at actual C19 ticks | `Moshinsky.native_finite_shutter_fresnel` |
| Undamped finite-aperture widening gives quarter intensity | `Moshinsky.aperture_intensity_tendsto_quarter` |
| Native tick readout approaches the same benchmark | `Moshinsky.native_shutter_quarter_intensity` |

The Fourier coefficients come from integrals over frequency cells, with the
dispersion and tick-floor errors inherited from the Talbot proofs. The
proof selects a finite preparation for a specified observation and
tolerance before the lattice evolves. For that preparation, the required
accuracy holds on every sufficiently fine grid.

A finite aperture can give a different edge intensity. The quarter result
holds in the widening limit and also follows independently using Gaussian
apodization of the incident half-line. The proof connects those two
limits with a uniform oscillatory tail estimate.

Run `python -X utf8 verify.py` using Lean 4.36.0. See
[stages and provider pins](STAGES.md) and [red-team review](RED_TEAM.md).

Classical reference: [M. Moshinsky, Diffraction in Time (1952)](https://doi.org/10.1103/PhysRev.88.625).
