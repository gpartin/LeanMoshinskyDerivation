
# Derivation and verification scope

The unchanged V40.5 action is pinned through C19Core
c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7.
LeanTalbotDerivation 1a747f09e381de0f6479f3cd3bbd06c3958e70e8 supplies
the one-axis native packet and the actual floor-tick amplitude bound.
LeanWignerDerivation 85913c3715a2ef8f3e4dcc72bae81f32d5b13ca2 supplies the
rest-subtracted phase and the spatial dispersion bounds through Talbot.
Mathlib fc4f59e577feb1a4956671bc04ac18aaaf8cd842 supplies complex Gaussian
Fourier and half-line integrals. The local registry default was stale.
Discovery was run from the Wigner/Talbot registry checkout and the existing
LeanPool project catalog was searched for quantum-shutter results.

Prove the Gaussian-regularized Fourier identity, take the positive-damping
limit and identify the profile by affine substitution. Then derive the
edge intensity with a separately declared half-line Abel preparation.
Establish the native bridge on finite transverse Fourier preparations.
The aperture and regulator limits must be stated explicitly. Prepared
data are not an evolving shutter force, and the free tangent reference
does not authorize claims about a live material detector or nonlinear beam.

The classical reference is M. Moshinsky, Diffraction in Time (1952),
https://doi.org/10.1103/PhysRev.88.625.

Authority document SHA-256:
57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33.
Framework lock SHA-256:
aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76.
The preflight indexed 42 local checkouts. The public discovery index was
unavailable. The LeanPool project catalog was checked separately.

## Moving incident carrier and a single prepared packet

The baseline at 797cd255f24681fb258b36e23009d75c4446b748 treats a zero-momentum
carrier and chooses the frequency preparation after each observation is
specified. Keep all dependency pins above. The existing aperture Fresnel
formula and hard-edge quarter limit supply the zero-carrier comparison.
Reuse the same Talbot action derivative, uniform bounded-slow-time envelope
estimate, finite-cell norm bound, and detector rounding estimate. The
Madelung boost uses a coupled Choquard profile and cannot serve as a proof
of the free shutter identity.

First derive the shifted spectrum from the incident phase, then prove the
translation and phase factor by direct comparison of the quadratic exponents.
Carry the prior hard-edge limit to the moving front. Next move the preparation
quantifiers ahead of time and position. Uniformly bound Gaussian damping on a
compact positive-time window, bound the Fourier tail independently of the
observation, and use the same finite mode list for all detector samples.
The work concerns the free transverse first variation, with a stable native
step fixed and no new force or simulation.

## Independent Fresnel endpoint pilot, Lean 4.37.0

Current exact maintenance pins (the historical values above remain the
original proof record): C19Core `0604380407f4bf6806e378802ae226bcc0826383`,
LeanTalbotDerivation `1ff10d20360f9b26996eded7651bb37e2ed1c18b`, Mathlib
`b19a33db3379b26e9dd8e640ee93c4f0548fca0a`. The independently authored
Tau Ceti Fresnel library is pinned at `8da081f38942c3b2b4930ac863f772106d6ef9d8`;
its Mathlib and all transitive dependency revisions agree with the existing
owner lock. Tau Ceti defines C and S as entire functions and proves their
derivatives in `TauCeti.Analysis.SpecialFunctions.Erf.Fresnel.Basic`.

The exact derivative of the normalized independent C/S primitive is the
negative-chirp kernel already selected by the native action. Integration
between arbitrary signed real endpoints gives the arc identity. Compose the
existing finite and moving shutter readout bounds with the exact imported
formula; no native proof, action, or other lock revision is changed. A
strictly positive aperture has a nonzero target, not merely an empty or
constant case. `verify.py` builds the public root and audits all production
declarations, including the added module.

The local discovery tool was blocked by an absent separately registered
runtime checkout and an owner preflight Talbot revision mismatch. Exact
prior owner source, imported dependency source, and archived scope were
inspected directly; the authoritative build is the pinned owner CI, not a
new local dependency cache.
