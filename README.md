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

Run `python -X utf8 verify.py` using Lean 4.37.0. See
[stages and provider pins](STAGES.md) and [red-team review](RED_TEAM.md).

Classical reference: [M. Moshinsky, Diffraction in Time (1952)](https://doi.org/10.1103/PhysRev.88.625).

## Moving beam and one-preparation result

With the native positive time phase, a spatial carrier exp(-i p x) has
its Fresnel front at x = 2tp in quadratic time units. The aperture field
is the stationary Fresnel profile evaluated at x - 2tp, multiplied by a
unit-modulus carrier phase. Reversing p reverses the front's motion.

| Result | Lean declaration |
| --- | --- |
| Exact moving Fresnel profile and phase | `Moshinsky.movingAperture_translation` |
| Moving incident spectrum derived from the modulated initial aperture | `Moshinsky.movingSpectrum_shift` |
| One native specification for the full position and time window | `Moshinsky.native_moving_shutter_uniform` |
| One native preparation gives quarter intensity along the moving front | `Moshinsky.native_moving_front_quarter_uniform` |

The window theorem chooses a damping parameter, cutoff, frequency mesh,
and grid threshold once for a specified aperture, carrier, time interval,
detector region and tolerance. Time and position vary only in the readout.
The front theorem permits sufficiently wide finite apertures and controls
the intensity along the entire front within the chosen time interval.

> [Support independent mathematical research](https://emergentphysicslab.com/sponsor)

## Independent Fresnel library endpoint (Lean 4.37.0)

The final readouts now derive Tau Ceti's independently implemented complex
Fresnel functions `fresnelC` and `fresnelS` (pin
`8da081f38942c3b2b4930ac863f772106d6ef9d8`). The standard argument is
scaled by sqrt(2/pi), and the compensating amplitude is sqrt(pi/2).
These are derived exactly by the imported derivative theorems and the
fundamental theorem of calculus, including negative and reversed endpoints.
No target Fresnel equality is assumed. The unchanged native shutter theorem
then supplies an actual finite-packet committed-tick approximation to this
external target; the moving-window result uses the same fixed preparation.

| Result | Lean declaration |
| --- | --- |
| Exact oriented native arc in standard C/S functions | `Moshinsky.fresnelArc_eq_tauCeti` |
| Finite aperture with the exact native Gaussian prefactor | `Moshinsky.apertureProfile_eq_tauCeti` |
| Actual native tick readout approaching the external functions | `Moshinsky.native_finite_shutter_tauCeti` |
| Uniform moving native readout approaching the external functions | `Moshinsky.native_moving_shutter_tauCeti` |
| Some strictly positive aperture has a nonzero target | `Moshinsky.aperture_tauCeti_exists_positive_ne_zero` |

The old action, native proof chain, and all other dependency pins are
unchanged. This is a mathematical library-to-model bridge under the original
free transverse first-variation and stable-step assumptions, not evidence
of a physical material shutter or nonlinear beam.

## Research preprint and reproducibility

[Version 1.0 preprint (DOI 10.5281/zenodo.25854729)](https://doi.org/10.5281/zenodo.25854729) |
[Concept DOI](https://doi.org/10.5281/zenodo.25854728) |
[Archived manuscript, figure, citation and checksums](paper/README.md).

The manuscript identifies the finite native shutter and uniform moving-aperture readout, including the independent pinned Tau Ceti Fresnel endpoint, and states the underlying assumptions and limitations. The immutable proof source is 021f80f4ee09cf002152bd35468110eed6839964; the [owner proof audit](https://github.com/gpartin/LeanMoshinskyDerivation/actions/runs/53057757555) passed. [LeanPool PR #1809](https://github.com/LeanPool/lean-pool/pull/1809) was open at manuscript preparation. Code remains MIT-licensed; manuscript and graphic are CC BY-NC-ND 4.0.
