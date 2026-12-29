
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
