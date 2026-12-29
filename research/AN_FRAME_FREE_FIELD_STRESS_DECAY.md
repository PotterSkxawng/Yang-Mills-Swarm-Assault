# Annular frame hypothesis for Wightman reconstruction: exact statement, free-field stress-tensor decay, and failing-lemma scope

## Summary

The annular-frame condition `(AN)` entering the reconstruction of frame-field covariance is an exact `liminf_{R→∞} R⁴ E(R) = 0` decay requirement on connected stress-tensor-frame-list correlators, with no uniformity over tests. This note gives the source-locked statement, quantifiers, constants and minimal tempered matrix-element scope, proves that every free-field Gaussian model with a genuine quadratic stress tensor in the stress-tensor slot satisfies `(AN)` with `R⁴E(R)=O(R^{-2})` (massless) or exponentially (massive), and classifies the known critical `R^{-4}` counterexample: its violation requires a dimension-2 generalized free field in the stress-tensor slot, whereas a dimension-2 frame insertion such as `:φ²:` still produces `R^{-6}` decay. The actual Wilson leaf remains open.

## 1. Exact statement and constants

For Schwinger distributions `S_{1+n}, S_n, S_1` and the stress tensor `T` in the extra `T` slot,

```
E_{f,𝔅}(R) = sup_{|z|≥R} sup_{g∈𝔅} |S_{1+n}(τ_z g ⊗ f) − S_1(τ_z g) S_n(f)|,
(AN): for all n≥1, all admissible frame-list tests f (one frame insertion plus copies of the scalar field),
      and all bounded sets 𝔅 of smooth symmetric-tensor tests supported in the unit ball:
      liminf_{R→∞} R⁴ E_{f,𝔅}(R) = 0.
```

Equivalently, for each `(f,𝔅)` there is a sequence `R_j→∞` with `R_j⁴E_{f,𝔅}(R_j)→0`; the sequence may depend on `(f,𝔅)`. No analytic continuation, spectral gap, rotation covariance or Ward identity is needed to state the condition; temperedness only ensures the correlators are smooth and polynomially bounded, not decaying.

Exact constants: the unit-ball covering of the annulus gives `c₀=4096=8^4`; exact lattice shell counts are `N(1)=6577`, `N(2)=49624`, `N(3)=188864`, `N(40)=3216246384`, asymptotic `N(R)~120π²R⁴` (not `320πR⁴`); the annulus transfer factor is `81=(3)^4` for `r≥1`, giving combined constant `81·4096=331776`; the critical exponent is `p=4` (`E(R)=C R^{-p}` fails for `p≤4` and passes for `p>4`).

## 2. Free-field stress-tensor decay theorem

For a free Euclidean scalar field in four dimensions (massless or massive, any number of components) with canonical quadratic stress tensor

```
T_{μν} = ∂_μψ∂_νψ − ½δ_{μν}(∂ψ)²,
```

and any normal-ordered Wick-polynomial frame list `f`, the connected correlator with `T` decays at least as `|z|^{-6}` in the massless case and exponentially in the massive case, uniformly over bounded test families. Indeed, the two fields of `T` can contract with at most two fields of the insertions; normal ordering forces the only nonzero single-insertion contraction to be `:φ²:`, with exact value

```
⟨T_{00}(t,0):φ²:(0)⟩_c = 1/(4π⁴ t⁶),
```

and all `:φ^{2k}:` with `k≥2` vanish; every term carries two propagators and two derivatives, giving `r^{-4-2}=r^{-6}`. Hence `R⁴E_{f,𝔅}(R) ≤ C R^{-2} → 0`, so `(AN)` holds (with `limsup=0`, stronger than `liminf=0`). No free-field Gaussian model with a genuine stress tensor can fail the annulus estimate.

## 3. Failing-lemma scope

A frame insertion with critical two-point decay is not enough: in the massless free scalar `J=:φ²:` has `⟨J(x)J(0)⟩ = 1/(8π⁴|x|⁴)` (exponent 4), yet its connected correlator with the stress tensor still decays as `|x|^{-6}`, so `(AN)` holds. The known critical `R^{-4}` counterexample (a Gaussian generalized free field with Källén-Lehmann density `c·1_{(0,1]}(s)`, giving `G(r)~c/(π²r⁴)` and `lim_R R⁴E=c/π²>0`) places that dimension-2 field in the stress-tensor slot itself; it is not a conserved dimension-4 stress tensor and does not verify the frame Ward identity. Thus the model-class counterexample marks the exact boundary: violation requires a nonlocal, non-Ward, or low-dimension stress-tensor slot; whether a reflection-positive local theory with a genuine conserved stress tensor can violate `(AN)` remains open, as does the actual Wilson leaf.

## 4. Reconstruction path

In the accepted dependency graph the annular condition is a single-node cut for frame covariance and all-field Wightman reconstruction: `E1_FRAME` requires it together with the two-frame Schwinger-Dyson condition and the Ward identity on frame lists, and `WIGHTMAN_ALL` adds the sharp-time input. No unconditional derivation of all-field Wightman reconstruction without it is known; conditional reductions through a uniform annular majorant or a frame-sector spectral gap remain open. The actual four-dimensional SU(2) Wilson annular-frame condition is not proved or refuted.

## Verification

All finite arithmetic and source-anchor checks are deterministic pure-Python standard-library checks; results: `PASS=65 FAIL=0` including corruption controls (`c₀=2048` and `2401` rejected, transfer `80` rejected, critical `p=4` rejection control, wrong Wick/exponent controls, `320π` asymptotic rejected, wrong `π=3.14` rejected).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
