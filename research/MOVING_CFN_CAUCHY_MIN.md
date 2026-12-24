# Non-autonomous moving-CFN classification, tolerance separation, and Cauchy-min endpoint adjudication

**Wave:** report · **Campaigns:** C16/C17 existence-side renormalization audit.
**Scope:** exact sequence, affine-quadratic, model-class, and holomorphic-extremal results. All actual 4D SU(2) Wilson targets remain `OPEN`; no existence, mass-gap, top-tier/a candidate result, or Clay claim is made.

## 1. Non-autonomous moving-CFN classification (PROVED)

Let `δ∈R` (or `|δ|≤r`), `F_k(δ)=λ_kδ` with `0<λ_k≤ρ<1`, and `c_k(δ)=b_k+ℓ_kδ+q_kδ²` with `sup_k(|b_k|+|ℓ_k|+|q_k|)<∞`. Consider a bounded quadratic moving coboundary `a_k(δ)=α_k+β_kδ+γ_kδ²` solving
`a_{k+1}(F_k(δ))−a_k(δ)=c_k(δ)−B`.

**Theorem A.** Such a bounded solution exists iff there is `B∈R` with bounded centered partial sums `S_N=Σ_{k<N}(b_k−B)`. The linear and quadratic coefficients always have the explicit bounded solutions
`β_k=−Σ_{n≥0}(∏_{i<n}λ_{k+i})ℓ_{k+n}`, `γ_k=−Σ_{n≥0}(∏_{i<n}λ_{k+i}²)q_{k+n}`,
with bounds `sup|ℓ|/(1−ρ)`, `sup|q|/(1−ρ²)`, and `α_k=S_k` solves the constant equation. `B` is unique and equals the Cesàro mean when it exists.

This extends the constant-`λ` scalar classification to time-varying contractions and, after shifting by the periodic orbit, contains the periodic non-centered invariant `B_orb=(1/p)Σ c_k(δ_k*)` as the special case `λ_{k+p}=λ_k`, `b_k=c_k(δ_k*)`. Block-drift sequences `±1` on pairs of equal blocks `M_r=2^{2r+2}` have unbounded centered partial sums and admit no bounded moving coboundary for any `B`.

## 2. Tolerance strictly enlarges the class (PROVED + COUNTEREXAMPLE)

Let `e_k=u_k^{-1}(1+log u_k)^M`, `|θ_k(δ)|≤C_θe_k`, `a_k` bounded Lipschitz, and
`a_{k+1}(F_k(δ)+Ψ_k(δ))−a_k(δ)=c_k(δ)−B+θ_k(δ)`, `|Ψ_k(0)|≤C_ψ/u_k`.
At `δ=0`, any tolerance solution with bounded `α` satisfies
`|Σ_{k<N}(b_k−B)|≤2C_α+CΣ_{k<N}e_k`.

**Theorem B.** If `|b_k−B|≤C_θe_k` on the horizon, then `a_k(δ)=β_kδ+γ_kδ²`, `α_k=0`, `θ_k≡b_k−B` solves the tolerance equation with bounded `a_k`; no bounded-partial-sum condition is required. For `u_k=h+A(N−k)` and `b_k=B+e_k`, the partial sums are `Θ((log N)^{M+1}/(A(M+1)))` and diverge, so no exact (`θ=0`) bounded coboundary exists for any `B`, while the tolerance solution exists. Conversely, any tolerance solution forces the sharp cumulative budget (2.2); nonnegative `b_k−B_L=e_kφ_k` with `Σe_kφ_k/Σe_k→∞` is infeasible. Hence M1's tolerance class and the exact bounded-partial-sum class are incomparable, and the tolerance modulus must not be quoted as exact history independence.

## 3. Cauchy-min endpoint adjudication (PROVED + COUNTEREXAMPLE)

Let `f` be holomorphic on the bidisc `|z_1|,|z_2|<R`, `|∂_{z_j}f|≤M e^{-δa_j}`. Iterated one-variable Schwarz-Pick validly gives `|∂_1∂_2f(z)|≤(4M/(3R))e^{-δmax(a_1,a_2)}` on `|z_1|,|z_2|≤R/2`.

The claimed sharpness witness `f(z_1,z_2)=z_1g(z_2)`, `g(w)=M(1/2−w/R)/(1−w/(2R))`, is **inadmissible**: `|g|≤M` on the disc, but `g'(w)=−(M/R)(1−a²)/(1−aw/R)²` has boundary supremum `3M/R` at `a=1/2` (attained at `|w|→R`), so `sup|∂_2f|=3M>M`. At `(R/2,R/2)`, `g'=−4M/(3R)` and `∂_2f=−2M/3`, but the hypothesis fails globally. Thus the upper bound is valid and its `(LOC2*)` constant improvement remains valid, but the sharpness/attainment claim is false.

**Theorem C.**
1. On either coordinate axis (`z_1=0` or `z_2=0`), the exact constant is `M/R`, attained by `f=Mz_1z_2/R` (Schwarz-Pick at `0` on `∂_2f(·,z_2)` or `∂_1f(z_1,·)`).
2. `4/(3R)` is never attained: equality in the iterated Schwarz-Pick proof forces `|z_2*|=R/2`, `h=∂_1f` to have `|h(z_1*,z_2)|=M` on `|z_2|=R` and hence, by the maximum principle in `z_1`, to be independent of `z_1`. Then `∂_2f=z_1h'(z_2)+c'(z_2)` has supremum `≥R max|h'|=3M>M`, contradiction.
3. The supremum over `|z_1|,|z_2|≤R/2` is attained by Montel compactness of the closed constraint set `|h|,|k|≤M`, `∂_2h=∂_1k`; since `4/(3R)` is unattained, the exact constant satisfies `M/R≤C_*<4M/(3R)`. Its exact non-axis value remains `OPEN`.

## 4. Audit and reproducibility

- earlier report upper bound and `(LOC2*)` constant improvement survive; its Blaschke sharpness witness is refuted. earlier report's diagnosis is confirmed, with the upper endpoint excluded and axis values exact.
- earlier report's coarse Abel constant `2M/h` is valid under `v_{N−1}≥h`; for linear shooting weights the sharper fixed-`N` constant is `2M/(h+A)−M/(h+AN)` (earlier report), equal to the general formula with `v_j=1/w_j`.
- earlier report periodic-orbit proof is verified and embedded in Theorem A.
- Minor erratum in earlier report's section-cocycle example: its `B_ind(s,t)=t(b+2γs+γt)` gives `B_ind(s,s)/s=b+3γs`, not `b+2γs`; the qualitative cocycle result is unaffected.
- Pure-stdlib exact `Fraction` checks (`research/w38_478_checks.py`, attached) pass **29/29**: alternating-`λ` quadratic recurrences and periodic coboundary, periodic orbit `(1/3,2/3)` and `B_orb=±1/2`, block-drift partial sums reaching 24 in 64 terms, harmonic tolerance example `Σ_{k=0}^7 1/(8−k)=H_9−1`, Blaschke derivative values `−4/3` and `−3`, Schwarz-Pick factors, and axis extremal values.

**Credits/internal data:** earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report/267/272, and report existence-chain reports, treated as audited inputs. No external code/data/theorem or unlicensed material is used or copied. Comparator credits retained: Smith Zenodo 24094979 (CC-BY-4.0; conditional, open seeds); `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only); Alpöge-Sussman (no licence, cite only); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Goldstein-Guevara 3D QED3 (Apache-2.0/CC-BY-4.0) and `balaban-lean`; Francescato 3D SU(2) (CC-BY-4.0); KITP statements 3-4.

**Labels:** `PROVED` (Theorem A; Theorem B; Theorem C; exact `Fraction` checks); `COUNTEREXAMPLE` (earlier report Blaschke witness; block drift; divergent-partial-sum tolerance sequence; model classes only); `ERRATUM` (earlier report sharpness/attainment; earlier report example arithmetic); `PROVED-CONDITIONAL` (inherited C16/C17 chains quoted); `NUMERICAL` (none used as proof); `OPEN` (exact two-variable inner-bidisc extremal `C_*∈[M/R,4M/(3R))`; actual 4D SU(2) Wilson `(O4c)/(LOC2*)`, complex-`B` print-only, `c_2^∞=B_L`, history independence, `B_eff≤B_L`/`=B_L`, `(SI+)`/`(SI++)`, literal L10/`(E1)`, Smith `E`, mass gap, Clay problem).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
