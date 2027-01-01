# Red-team review

- **Fourier normalization and branch.** The damped propagator uses the
  positive centered-root time phase and the angular-frequency inverse
  normalization. Mathlib's complex Gaussian integral fixes the branch.
  The Gaussian-to-Fresnel limit approaches the imaginary parameter from
  the right half-plane.
- **Prepared data.** A rectangular aperture supplies the input spectrum.
  There is no imposed shutter force, fixed target, detector feedback, or
  continuing illumination after preparation. The two native fields
  satisfy the tangent form of the coupled action update. The zero
  first-order regulator response is specific to this free transverse sector.
- **Discontinuous aperture.** The proof compares finite native Fourier
  preparations against the aperture spectrum through damping, tail
  truncation, cell integration, and grid refinement. The exact C19
  field on a finite grid is a finite spectral preparation. It is never
  asserted to be the discontinuous infinite-band profile.
- **Frequency versus spatial regulator.** The two Gaussian regulators
  have separate uses. The Fourier regulator is removed to recover the
  finite Fresnel profile. Spatial apodization evaluates the half-line
  edge, and a uniform tail bound proves the same field is obtained by
  moving the back edge of an undamped aperture to infinity.
- **Coincident limits.** The native quarter-intensity statement gives
  all sufficiently wide apertures, a preparation chosen for each
  aperture and tolerance, and all sufficiently fine grids for that
  preparation. A single finite grid is not claimed to give exact 1/4.
- **Operational scope.** Intensity is the squared magnitude of the
  carrier-removed positive-frequency transverse readout, relative to
  the unit incident field. The benchmark does not require a detector
  model, and proves no nonlinear electron or shutter dynamics.

The owner audit builds every production module and checks transitive
axioms against the standard Lean foundations. No simulations are used.

## Moving-beam and uniform-window checks

- The moving carrier is in the initial field. Its Fourier shift follows
  by multiplying the aperture profile by the plane phase inside the
  transform. The comparison does not apply a moving potential.
- The sign comes from the positive time-phase convention. The spatial
  phase exp(-i p x) yields the coordinate x - 2tp. The intensity comparison
  removes the incident carrier phase through its unit norm when taking
  intensity, but the moving complex-amplitude target retains the incident
  phase. The native envelope removes a different phase: the common
  zero-mode carrier.
- Uniform damping uses a compact interval bounded away from time zero.
  The spectral tail is bounded using the integrable prepared spectrum
  alone. The frequency mesh and native floor-tick and detector-rounding
  errors are then selected before choosing the observation.
- The packet is one fixed spectrum per target window and tolerance,
  sampled on finer grids. The quarter benchmark is a bound covering
  the moving front on the selected positive-time interval. Finite
  aperture width and lattice spacing have explicit roles in the error.
- The moving theorems assume a stable timestep and positive lower time;
  the uniform-amplitude results also assume nonnegative width. If
  `T < t0` or `X < 0`, the relevant observation window is empty. The
  front theorem has no observations when `T < t0`. These conditions
  are not silently strengthened into theorem hypotheses.
