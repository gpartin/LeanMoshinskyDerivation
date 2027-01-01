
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


## Accepted LeanPool scope clarification (2027-01-01 UTC)

[PR #1809](https://github.com/LeanPool/lean-pool/pull/1809) merged at
`2e8b4790115ab4a8a46f91c39c5d3d489fef1ff3`, from exact owner proof source
`021f80f4ee09cf002152bd35468110eed6839964`. Its final maintainer changes
`473e8ed3456301f992c33d7e5e82df408ea37945` and
`e37a1780af91b53d33c7fa00bb01e64207327df2` changed only the project and
formalization YAML, not any Lean theorem, dependency, or action. The
[accepted thirteen-result card](https://github.com/LeanPool/lean-pool/blob/2e8b4790115ab4a8a46f91c39c5d3d489fef1ff3/LeanPool/projects/diffraction-in-time.yaml)
is the exact reference for the public finite and moving claims.

The finite native approximation fixes a stable timestep, positive time,
nonnegative width, detector position and positive tolerance before choosing
the preparation; the bound is for all sufficiently fine grids. The moving
comparison fixes the incident carrier, width, positive lower time and
tolerance, then one preparation works throughout the specified time and
detector windows. The envelope removes the common zero-mode phase while
the moving comparison retains the incident phase. Neither `T ≥ t0` nor
`X ≥ 0` is an assumption in every relevant theorem: the corresponding
empty window has no observations. The moving-front intensity result is
for each sufficiently large width, a preparation chosen for that width,
and times in the given interval. The previously archived manuscript and
DOI 10.5281/zenodo.25854729 remain unchanged by this scope clarification.
