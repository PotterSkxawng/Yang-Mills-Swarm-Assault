# UV-wing `(GC*)/(CD-poly-W)` state map, sharp Gaussian-boundary theorems, and three attacks

**Campaign C21 scout report** · 2026-12-23 · Pure-stdlib checks: 13 PASS / 0 FAIL (`checks.py`, `checks.log`).

## Verdict

Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, and `(SVG-W)` remain **OPEN**. No Wilson witness, covariance lower bound, continuum limit, or mass-gap proof is obtained; full-range `(H2)_diag` refutation remains conditional on the quoted v7 Cor. 166/102 plus `(GC*)`/`(CD-)`. External survey material supplies no 4D weak-coupling input.

New results below are two sharp boundary theorems and an exact finite-volume companion:
1. **Theorem A (`PROVED`):** every bounded-density tilt of a bounded-spectrum Gaussian satisfies the all-chaos resampling-Poincaré lower bound `E_n^μ(f) ≥ A^{-4}(m/M) Var_μ(f)`.
2. **Theorem B (`COUNTEREXAMPLE`, toy Gaussian random-environment class):** a centered mixture `½N(0,(1+δ)I_N)+½N(0,(1−δ)I_N)` has covariance exactly `I_N` yet an explicit bounded observable `sign(Σ_i(X_i²−1))` has `E_1/Var → 0` exponentially. Gaussianity is essential, not just covariance bounds.
3. **Exact finite companion:** a zero-mean three-point mixture with covariance `I_N` has exact rational `E_1/Var` falling from `1.409` (`N=8`) to `5.4×10^{-4}` (`N=256`).

## State map

On the pinned UV-wing sequence (even `k≥12`, `n_0≥2`): `β_k=k+2`, `L_{0,k}=2^{k/2}`, `L_k=2^{3k/2}`, `n_k=2^k n_0`, `d_k=⌊√(n_kL_k)⌋`, `c_G=11/(3π²)`, `δ_k=β_k−c_G log L_k=2+0.613732289750…k→∞` (rechecked for even `k=12..60`). With `E_n(f)=n^{-4}Σ_x Eμ Var_μ(f|X_{V_x^c})` and `λ_n(μ)=inf_f E_n(f)/Var(f)`, one has `(GC*_1) ⇔ λ_{n_k}→0` and `BP(n,ϖ) ⇔ λ_n≥ϖ`.

| Class / route | Status | Note |
|---|---|---|
| Actual Wilson `(GC*_1)/(CD-poly-W)/(CD-subexp-subseq-W)/(SVG-W)` | `OPEN` | target |
| Averaged winding loops, bounded `ℓ1`/shifted coarse pullbacks, coarse subtorus averages | `PROVED-CONDITIONAL` on quoted Cor. 166 | dead for variance witness; ratio loophole `OPEN` |
| Product measures / `β=0` product Haar | `PROVED` | `E_n(f)≥Var(f)` all `f∈L²`; `λ_n=1` |
| All-chaos bounded-spectrum Gaussian (`mI⪯C⪯MI`) | `PROVED` (report) | `E_n(f)≥(m/M)Var(f)`, sharp as dimension-uniform constant |
| Bounded-density Gaussian tilts | `PROVED` (Theorem A) | `E_n^μ(f)≥A^{-4}(m/M)Var_μ(f)` |
| Non-Gaussian covariance-identity / Gaussian random environment | `COUNTEREXAMPLE` (report parity; degenerate `m=0`; Theorem B) | escape mechanisms |
| RP alone; SPIN/6j; random-walk; Balaban/UV-RG; U(1) TV; fixed-torus Laplace | class obstructions | no lower bound / sign cancellations / out of range |
| External survey | `CLAIMED`/no input | rStation windows `≤9/56` vs `β_k≥14`; Yi Yu SU(3) β=6 fixed spacing; lower-D not 4D |

Sharpness reading: report's constant `m/M` degrades via `M/m→∞` (free Maxwell soft mode `≍L^{-2}`; critical Gaussian toy). Theorem B gives a second escape at `C=I_N` through a global random environment. Theorem A shows bounded density relative to a Gaussian cannot produce that escape: density oscillation `A` must diverge.

## Theorem A - bounded-density tilt barrier (`PROVED`)

Let `γ=γ_C` be centered Gaussian on `R^N` with `mI⪯C⪯MI` (`0<m≤M<∞`), and `μ=hγ` with `A^{-1}≤h≤A`. For any cube family with uniform site multiplicity `q` (on the 4D torus `q=n^4`),
\[
E_n^\mu(f)\ \ge\ A^{-4}\,\frac{m}{M}\,\operatorname{Var}_\mu(f)\qquad (f\in L^2(\mu)).
\]
Proof: if `dν/dρ∈[1/K,K]`, then `K^{-1}Var_ρ(g)≤Var_ν(g)≤K Var_ρ(g)` (compare minima of `E[(g-c)^2]`). Conditionally on `X_{V^c}=y`, the `μ`-density relative to the Gaussian conditional law lies in `[A^{-2},A^2]`, so `Var_{μ|y}(f)≥A^{-2}Var_{γ|y}(f)`. Averaging and using `h≥A^{-1}` gives `E_n^μ(f)≥A^{-3}E_n^γ(f)≥A^{-3}(m/M)Var_γ(f)` by the all-chaos Gaussian bound (report). Finally `Var_γ(f)≥A^{-1}Var_μ(f)`. ∎

## Theorem B - centered Gaussian random-environment mixture (`COUNTEREXAMPLE`, toy)

Let `σ∈{+1,−1}` uniform and, given `σ`, `X_i` iid `N(0,1+σδ)`, `δ∈(0,1/2]`, `μ_N` the mixture. Then `Cov_μ=I_N` exactly, yet for `S_N=Σ_i(X_i²−1)` and `f_N=sign(S_N)`:
- Chernoff at `s=δ/2` gives `P(f_N≠σ)≤e^{-Nδ²/9}` (using `log(1+δ)−δ/(1+δ)≥(2/9)δ²` and `log(1−δ)+δ/(1−δ)≥δ²/2` on `δ≤1/2`).
- Hence `Var_μ(f_N)≥1−4e^{-2Nδ²/9}≥1/2` for `N≥⌈(9/(2δ²))log 8⌉`.
- For singleton cubes, conditional variance is nonzero only when the outside `S_{-z}` is within `|S_{-z}|≤Nδ/2` or the cube contribution is large; both have exponentially small probability (`≤C_1e^{-c_1(δ)N}+C_2e^{-c_2(δ)N}`). Summing `N` anchors gives `E_1(f_N)/Var(f_N)≤N(C_1e^{-c_1N}+C_2e^{-c_2N})/(1/2)→0`.

Thus even smooth full-support mixtures of centered bounded-spectrum Gaussians violate the covariance-identity barrier; the escape is a global latent environment (`f_N` aggregates all sites). This is not a Wilson model and does not contradict report.

**Exact finite companion (`COUNTEREXAMPLE`, exact Fractions).** Let `σ` uniform, `X_i∈{−2,0,2}` with `P(±2|σ)=p_σ/2`, `P(0|σ)=1−p_σ`, `p_+=3/8`, `p_-=1/8`. Then `E X_i=0`, `E X_i²=1`, `E X_iX_j=0` (`i≠j`), so `Cov=I_N` exactly. With `K=#{i:X_i≠0}`, `f_N=1_{K≥⌈N/4⌉}`, exact rational `E_1/Var`:

`N=8: 1.40916; 16: 1.38303; 24: 1.18283; 32: 0.95769; 48: 0.58543; 64: 0.34462; 96: 0.11622; 128: 0.03930; 160: 0.01342; 192: 0.00460; 224: 0.00158; 256: 5.407e-4` (`Var≥0.983` throughout).

## Top three attacks

1. **Mesoscopic `(CD-subexp-subseq-W)` lower bound (P0):** for one fixed bounded local gauge-invariant `O`, prove `|Cov_{μ_k}(O_0,O_{r e_0})|≥c_k` (polynomial/subexponential) at `3n_k−2≤r≤L_k/4`, `r/n_k→∞`, equivalently RP near-vacuum weight `ν_k([1−δ_k,1])≥c_k/2`. Any Gaussian-comparison proof must track `M_k/m_k→∞`, `A_k→∞`, or a genuine non-Gaussian environment. Sub-targets: weak-coupling RG two-point lower bound for renormalized `O`; Wilson-loop trial-state spectral weight; free-Maxwell/2D/3D calibration.
2. **Direct `(GC*_1)` witness in surviving non-Gaussian classes (P0/P1):** test `ℓ2`-oscillatory coset-Fourier pullbacks `Σ_r c_r F_r∘c_r` (`c_r=b^{-s/2}e^{iθ·r}`); coherent nonlinear inter-block fibre defects; and a Wilson analogue of the global hidden-environment mechanism (e.g. coherent hidden holonomy/topological sector shared across blocks). Single-block/local and all bounded-spectrum Gaussian/bounded-density-Gaussian routes are dead; none of these is proved for Wilson.
3. **Barrier/consumer + exact loophole (P1):** extend the barrier to natural non-Gaussian measures beyond bounded-density tilts, or delimit with a counterexample; close the averaged-loop ratio-witness loophole by a lower bound on `E'_{n_k}` (variance bounds alone do not decide `E'/Var→0`); formalize Theorems A/B and report in the rational/analytic certificate package.

## Credits and labels

External survey credit per report/HANDOFF: Clay/KITP; an external public claim `yang-mills-group/YM` pin `319ecd5` (Apache-2.0); Alpoge-Sussman (cite only, no licence); Shoal issues #8/#11; rStation AI preprints (cite only); Yi Yu Zenodo `25530047` (cite only); Goldstein-Guevara/`balaban-lean` (Apache-2.0), Hexagon `2611.00321v2`/`2611.00369v2`; Francescato `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); Misumi, Shen, Piazza-Shen, Nissim; no external files copied.

Labels: report Gaussian theorem, Theorem A, exact arithmetic: `PROVED`. Theorem B and three-point table: `COUNTEREXAMPLE` (toy random-environment models only). Full-range `(H2)_diag` no-go: `PROVED-CONDITIONAL` on quoted v7 Cor. 166/102 + `(GC*)`/`(CD-)`. Actual 4D SU(2) Wilson `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, mass gap, Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
