# Diffraction in time from a reciprocal cubic lattice: independently defined Fresnel endpoints and uniform moving-aperture readouts in Lean 4

Greg D. Partin · Emergent Physics Lab · ORCID 0009-0004-0327-6528  
Preprint v1.0 · December 31, 2026 · CC BY-NC-ND 4.0

## Abstract

The centered reciprocal two-field lattice action has an admitted positive-frequency transverse first variation. We derive a finite-aperture comparison from this native update, using Gaussian-regularized Fourier propagation, finite spectral-cell preparations, and committed time and sampled spatial observations. The continuum comparison is a negative-chirp Fresnel endpoint difference in the sign convention selected by the native branch. The previously constructed native Fresnel arc is identified exactly with independently defined complex Fresnel functions in the pinned Tau Ceti library, including signed and reversed endpoints. For a fixed stable step, positive quadratic comparison time, nonnegative aperture width, detector position and tolerance, a finite preparation is selected before evolution; all sufficiently fine grids approximate the external Fresnel expression. A moving incident carrier admits one fixed preparation uniformly over a prescribed bounded positive-time and position window. An explicit existential nonzero-target result excludes an empty-aperture identity; separate widening limits give quarter intensity at the stationary and moving fronts. These are prepared free tangent and asymptotic readout results, not an interacting material shutter, nonlinear continuum limit, laboratory measurement or calibrated physical prediction. Lean 4.37.0 owner verification passed at the immutable source below; LeanPool PR #1809 was open when this manuscript was prepared.

## 1. Native preparation and scope

Moshinsky's 1952 diffraction-in-time problem [1] concerns the wave response to a suddenly opened shutter. This study does not derive a dynamical shutter mechanism. Instead the initial illuminated interval [-W,0] is specified, with unit incident amplitude and W ≥ 0. The reciprocal cubic lattice uses the unchanged V40.5 action pinned through C19Core. The earlier Talbot and Wigner developments supply the native transverse positive-frequency packet and rest-carrier removal. The stable native time step h obeys h > 0 and 425 h² < 4. The comparison coordinate t is quadratic propagation time, not a calibrated SI time.

The theorem shutter_native_action_step shows that the specified two-layer packet has the exact first variation of both action-derived synchronous update equations. In that tangent the selected matter components carry the native envelope and each regulator component has zero derivative. This is not a frozen nonlinear evolution. For each fixed finite packet the positive-frequency symbols determine subsequent terms; the readout removes the common zero-mode carrier. The free tangent assumption and the selected polarized transverse preparation are essential.

A Gaussian factor exp(-d k²), d > 0, regularizes the spectrum. For angular wave number k, the initial interval spectrum is the integral of exp(i y k) over 0 ≤ y ≤ W. The density is that spectrum times exp(-d k²)/(2π), where y is minus the initial position. The proof uses integrals over spectral cells as coefficients of a finite packet, not samples chosen to reproduce a desired Fresnel output.

## 2. Continuum comparison and independent Fresnel functions

The positive time phase is exp(i t k²); the Gaussian parameter is b = d - i t. The regularized kernel is the angular Fourier integral of exp(i x k - b k²)/(2π). Its Gaussian evaluation gives G(b) exp(-x²/(4b)), where G(b) = (π/b)^(1/2)/(2π) with the principal complex square root. Sending d to zero from above at t > 0 gives the comparison kernel

K(t,x) = G(-i t) exp(-i x²/(4t)).

Integrating K(t,x+y) over y in [0,W] gives the finite aperture profile A(t,W,x). Writing ℓ = sqrt(4t), a = x/ℓ and b₁ = (x+W)/ℓ, the affine substitution in apertureProfile_eq_fresnelArc gives

A(t,W,x) = G(-i t) ℓ ∫[a,b₁] exp(-i u²) du.

The independently maintained Tau Ceti library [2] defines C(z) and S(z) by complex segment integrals. On real arguments its derivatives are cos(πz²/2) and sin(πz²/2), respectively, and both functions vanish at zero. The library is pinned to 8da081f38942c3b2b4930ac863f772106d6ef9d8; it credits the lean-DLMF adaptation and the NIST DLMF definitions [3]. No equality between the native model and those independent endpoints is supplied as an assumption.

Set q = sqrt(2/π), r = sqrt(π/2), so qr = 1. The derivative of P(u) = r [C(qu) - i S(qu)] is r q [cos(u²) - i sin(u²)] = exp(-i u²). The fundamental theorem of calculus, applied to signed endpoints, gives

A(t,W,x) = G(-i t) ℓ r {C(q b₁) - C(q a) - i [S(q b₁) - S(q a)]}.

This is the exact expression in fresnelArc_eq_tauCeti and apertureProfile_eq_tauCeti. It uses independently defined special functions but is not an independent experimental test. The sign is fixed by the native positive time phase, not fitted to a comparison.

## 3. The bridge from a finite native packet to C/S

Fix h in the stable band, t > 0, W ≥ 0, position x and tolerance η > 0. The theorem native_finite_shutter_tauCeti states that there exist a positive damping d, positive spectral cutoff R, positive cell count M and grid threshold N, such that for every nonzero grid size L ≥ N and either j in Fin 2,

|shutterReadout(L,h,d,W,R,M,t,x,j) - A(t,W,x)| < η.

The denominator conventions and sampling are those of the actual native readout. The prepared modes are the signed integer harmonics -M through M-1, with cells of width R/M, and each coefficient is the integral of the regularized spectral density over its cell. The proof controls removal of Gaussian damping in the finite aperture, truncation of the integral, the finite spectral quadrature, and then the difference between native committed ticks and the quadratic comparator. The last control includes the floor-time and detector-site rounding errors. The approximate equality refers to amplitudes, not experimental probabilities. No selection of new preparation parameters as L varies above N is required.

For a moving incident carrier exp(-i p x), the spectrum shifts by k+p. The exact movingAperture_translation result is

A_p(t,W,x) = exp[i(-p x + t p²)] A(t,W,x - 2tp).

The front is at x = 2tp; reversing p reverses its motion in this convention. The phase factor has modulus one. The theorem native_moving_shutter_tauCeti fixes h, carrier p, width W ≥ 0, lower positive time t₀ > 0, upper time T, position bound X and ε > 0. It selects d, R, M, N once, before the quantified t in [t₀,T], |x| ≤ X, layer j, and all grids L ≥ N. The amplitude of the same finite native packet is within ε of the translated independent C/S expression throughout that specified window. A nonempty observation window is understood when interpreting the bound physically. The order of these quantifiers is stronger than fitting a new packet for each observation.

## 4. Nontrivial aperture and the quarter-intensity benchmark

For every t > 0, aperture_tauCeti_exists_positive_ne_zero constructs a width W > 0 for which A(t,W,0) is nonzero. The proof uses that the normalized independent Fresnel primitive has derivative one at zero and cannot vanish throughout the positive half-axis. This is an existence witness for the mathematical target, not a claim every width produces a nonzero front amplitude.

At x=0 and fixed t>0, the undamped finite aperture widened to infinity has limiting intensity |A|² = 1/4, obtained from the independently established half-line Fresnel comparison and its oscillatory tail control. The finite width intensity can differ. The formula above implies the reference intensity is one half the sum of the squared C and S endpoint differences. At an unbounded rear endpoint, C and S each tend to 1/2, so the limiting value is 1/4.

native_shutter_quarter_intensity states that for each fixed stable h, t>0 and positive intensity tolerance there is a width threshold; for each width above it there are fixed finite preparation choices and a grid threshold so that the native front intensity is within the tolerance of 1/4 on all sufficiently fine grids and both layers. native_moving_front_quarter_uniform extends the benchmark to one finite preparation across the moving front over the specified bounded positive-time interval. Neither statement says every finite strip has exact quarter intensity, or that a single finite packet is an exact half-line.

The accompanying reference graph evaluates the analytic C/S expression for illustrative parameters; it is not native numerical simulation, a measured pattern, or evidence of absolute calibration.

## 5. Reproducibility, contribution and limitation

The distinction between the established continuum formula and the new model-specific bridge is central. Fresnel integrals, the classical Moshinsky effect and Gaussian integration predate this work. The contribution is the explicit finite spectral preparation and verified action-linked bridge through native dispersion, carrier removal, and actual sampling, ending in separately implemented special functions. It does not establish the dynamics of an actual shutter material, general interacting or nonlinear finite-to-continuum evolution, joint measurement probabilities, or physical speed and length calibration. The free tangent, stable step, fixed observation conditions and ordered approximation choices cannot be dropped.

Full owner source: https://github.com/gpartin/LeanMoshinskyDerivation/tree/021f80f4ee09cf002152bd35468110eed6839964. Lean 4.37.0 owner proof and declaration audit passed in https://github.com/gpartin/LeanMoshinskyDerivation/actions/runs/53057757555. Use the exact source and lake-manifest.json, then run python -X utf8 verify.py using the established environment. The archived source remains MIT-licensed; the manuscript is CC BY-NC-ND 4.0.

Principal pins: C19Core 0604380407f4bf6806e378802ae226bcc0826383; LeanTalbotDerivation 1ff10d20360f9b26996eded7651bb37e2ed1c18b; LeanWignerDerivation 7767063a984b5df7571ce3db84440424f0773471; Mathlib b19a33db3379b26e9dd8e640ee93c4f0548fca0a; TauCeti 8da081f38942c3b2b4930ac863f772106d6ef9d8. Exact transitive dependencies are in the lock. LeanPool review: https://github.com/LeanPool/lean-pool/pull/1809, open at manuscript preparation; no downstream acceptance or journal peer review is claimed.

Proof index (namespace Moshinsky): Protocol.lean lines 33-42 native action derivative and 48-52 quarter benchmark; Fresnel.lean lines 97-125 kernel and arc; NativeBins.lean contains spectral cell integrals; Moving.lean lines 17-51 moving front and phase; TauCetiBridge.lean lines 99-121 independent endpoint identity, 126-143 native finite aperture, 147-164 uniform moving aperture, 183-196 positive-width witness; FrontWindow.lean lines 59-64 uniform moving-front quarter benchmark. All paths lie in LeanMoshinskyDerivation/ at the exact owner revision above.

Author contribution: Greg D. Partin directed the research and is responsible for the presented scope. ChatGPT and Codex assisted formalization, verification and manuscript preparation. There is no new experimental dataset. Mathematical proof sources are open.

## References

[1] M. Moshinsky, "Diffraction in Time," Physical Review 88, 625 (1952). https://doi.org/10.1103/PhysRev.88.625

[2] The Tau Ceti contributors, Fresnel integrals, TauCeti.Analysis.SpecialFunctions.Erf.Fresnel.Basic, independently maintained pinned source. https://github.com/TauCetiProject/TauCeti/blob/8da081f38942c3b2b4930ac863f772106d6ef9d8/TauCeti/Analysis/SpecialFunctions/Erf/Fresnel/Basic.lean

[3] NIST Digital Library of Mathematical Functions, Chapter 7, §7.2 Fresnel integrals. https://dlmf.nist.gov/7.2

[4] G. D. Partin, Fractional Talbot revivals on a cubic lattice, archived version 1.0. https://doi.org/10.5281/zenodo.25766807

[5] G. D. Partin, LeanMoshinskyDerivation, immutable formalization and reproducibility source. https://github.com/gpartin/LeanMoshinskyDerivation/tree/021f80f4ee09cf002152bd35468110eed6839964
