# Diffraction in time from the centered C19 update

This Lean project derives Moshinsky's finite-aperture Fresnel field in
the free transverse first variation of the unchanged V40.5 action.
A unit-amplitude zero-momentum packet is prepared using the spectrum of
the illuminated interval behind the shutter. The carrier-removed envelope intensity at the edge approaches one quarter
as the rear edge recedes at positive time. Intensity is the squared
magnitude of that readout, not an independently modeled detector.

| Result | Lean declaration |
| --- | --- |
| Fresnel fundamental solution from the Gaussian-regulated Fourier phase | `Moshinsky.spectralKernel_tendsto_fresnel` |
| Finite aperture field at positive time in terms of its two Fresnel endpoints | `Moshinsky.apertureProfile_eq_fresnelArc` |
| At positive time and nonnegative width, removing damping recovers the finite Fresnel field | `Moshinsky.dampedAperture_tendsto_profile` |
| Both tangent field updates come from the native action | `Moshinsky.shutter_native_action_step` |
| Under `StableBand h`, positive time, nonnegative width and positive tolerance, a prepared envelope approaches the finite Fresnel profile at native ticks on all sufficiently fine grids | `Moshinsky.native_finite_shutter_fresnel` |
| At positive time, undamped finite-aperture widening gives quarter intensity | `Moshinsky.aperture_intensity_tendsto_quarter` |
| Under `StableBand h` at positive time, each sufficiently large width admits a prepared native edge envelope within tolerance of quarter intensity | `Moshinsky.native_shutter_quarter_intensity` |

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
| At positive time, exact shifted stationary Fresnel profile times a unit incident phase | `Moshinsky.movingAperture_translation` |
| Moving incident spectrum derived from the modulated initial aperture | `Moshinsky.movingSpectrum_shift` |
| Under `StableBand h`, positive `t0` and nonnegative width, one preparation per tolerance uniformly approximates the moving profile on `t ∈ [t0,T]` and `|x| ≤ X` | `Moshinsky.native_moving_shutter_uniform` |
| Under `StableBand h` and positive `t0`, each sufficiently large width admits a preparation approximating quarter intensity along `x=2tp` on `[t0,T]` | `Moshinsky.native_moving_front_quarter_uniform` |

The window theorem chooses a damping parameter, cutoff, frequency mesh,
and grid threshold once for a specified aperture, carrier, time interval,
detector region and tolerance. Time and position vary only in the readout. The free first-variation readout
removes the common zero-mode carrier phase; the moving Fresnel target still
retains its incident phase. The theorems permit `T < t0` or `X < 0`: when
the relevant time or detector window is empty, there are no observations to
bound. These are not additional hypotheses on the accepted theorems.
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
| At positive time, finite aperture with the exact native Gaussian prefactor | `Moshinsky.apertureProfile_eq_tauCeti` |
| Under `StableBand h`, positive time, nonnegative width and positive tolerance, one prepared carrier-removed native envelope approaches external C/S at integer ticks on all sufficiently fine grids | `Moshinsky.native_finite_shutter_tauCeti` |
| Under `StableBand h`, positive `t0` and nonnegative width, one preparation per tolerance uniformly approximates external C/S on `[t0,T]`, `|x| ≤ X`, retaining the moving target incident phase and allowing empty windows | `Moshinsky.native_moving_shutter_tauCeti` |
| At positive time, some strictly positive aperture has a nonzero target | `Moshinsky.aperture_tauCeti_exists_positive_ne_zero` |

The old action, native proof chain, and all other dependency pins are
unchanged. This is a mathematical library-to-model bridge under the original
free transverse first-variation and stable-step assumptions, not evidence
of a physical material shutter or nonlinear beam.

## Research preprint and reproducibility

[Version 1.0 preprint (DOI 10.5281/zenodo.25854729)](https://doi.org/10.5281/zenodo.25854729) |
[Concept DOI](https://doi.org/10.5281/zenodo.25854728) |
[Archived manuscript, figure, citation and checksums](paper/README.md).

The manuscript identifies the finite native shutter and uniform moving-aperture readout, including the independent pinned Tau Ceti Fresnel endpoint, and states the underlying assumptions and limitations. The immutable proof source is 021f80f4ee09cf002152bd35468110eed6839964; the [owner proof audit](https://github.com/gpartin/LeanMoshinskyDerivation/actions/runs/53057757555) passed. [LeanPool PR #1809](https://github.com/LeanPool/lean-pool/pull/1809) was open at manuscript preparation and is now merged (2027-01-01 UTC). The [accepted project card](https://github.com/LeanPool/lean-pool/blob/2e8b4790115ab4a8a46f91c39c5d3d489fef1ff3/LeanPool/projects/diffraction-in-time.yaml) documents thirteen declarations and the exact stable-band, phase-readout and possibly empty-window scope. Maintainer commits 473e8ed3456301f992c33d7e5e82df408ea37945 and e37a1780af91b53d33c7fa00bb01e64207327df2 changed only project metadata, not Lean source. The immutable preprint remains the original v1.0; this is documentation parity, not a new research result. Code remains MIT-licensed; manuscript and graphic are CC BY-NC-ND 4.0.
