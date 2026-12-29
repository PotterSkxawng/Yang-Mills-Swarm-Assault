# Sharp Boundary of the Density-Floor Leaf in the OPE-Reconstruction-Mass-Gap Chain

**Theme:** principal · Wave report · Boundary-case and counterexample analysis

## 1. Result summary

The OPE → stress/Ward → scalar Wightman reconstruction chain on the route to 4D SU(2) Wilson Yang-Mills runs through a finite channel-subtraction and density-floor estimate. Its smallest isolated scalar leaf is the **density-floor exponent condition** `κ<1`: a positive pointwise floor `w_min(s) ≥ c s^κ (log(1/s))^K` with `κ<1` on the receiving conditioning atoms, together with a fixed finite channel dictionary and exact low-channel subtraction.

We prove the exact boundary of this leaf and rule out its neighboring shortcuts:

1. **Exact floor/subtraction staircase.** At residual order `w=7`, after exact subtraction of all channels `d_C≤m`, the worst remaining channel exponent is `σ_worst=max(0,6−m+κ)`. For every integer window `κ∈[n,n+1)` (`n≥0`), the unique inclusion-minimal downward-closed subtraction prefix with `σ_worst<2` is `{0,4,5,...,5+n}` (or `{4,5,...,5+n}` when connectedness removes `d_C=0`), with worst channel `d_C=6+n` and `σ_worst=1+κ−n∈[1,2)`. At every boundary `κ=n+1` the old prefix gives `σ=2` exactly. Hence the currently available subtraction `{0,4,5}` supports precisely `κ<1`.
2. **Sharp failure at `κ=1`.** At `κ=1`, the damping exponent satisfies `η_max=0`; for every `η>0` and every fixed logarithmic gain `K` in the floor (and fixed channel log power `P`), the `j=0` step ratio is `L^{Nη}(1+N log L)^P/(N log L)^K` up to constants, which diverges because exponential beats every fixed power of `N`. Explicit exact rational bounds certify divergence (for example `L=2,N=200,η=1/2,K=5` gives a lower bound exceeding `10^{18}`, and `L=2,N=10^7,η=1/1000,K=50` still exceeds `1`). At the endpoint `η=η_max`, the bound holds exactly when `P≤K`.
3. **Exact role of the first `d_C=6` channel.** If the `d_C=6` channel is additionally exactly subtracted or vanishes, the worst remaining channel is `d_C=7`, giving `σ_worst=κ` and `η_max=2−κ`; the floor ceiling rises from `κ<1` to `κ<2`. At `κ=2`, one more channel (`d_C=7`) must be removed. Thus any argument claiming `κ∈[1,2)` must supply a new `d_C=6` cancellation/subtraction theorem; the `{0,4,5}` subtraction does not cover it, and the first-order `d_C=6` channel is nonzero in the actual dictionary.
4. **Positivity-alone ubiquity of `κ=∞`.** The corrected block plaquette count is `N_P(n)=6n^2(n+1)^2≤24n^4`, so the bounded-action finite-volume density obeys `ρ≥exp(−2βN_P)≥exp(−48βn^4)`. At fixed `β>0` (or `β` bounded below along the scales), the effective exponent satisfies `log(1/ρ_min)/log n ≥ 12β n^2(n+1)^2/log n ≥ 12β n^3→∞`; the `j=0` channel term `a/w_min(a)` diverges at least like `12βn^5`. Bounded-action positivity alone cannot supply finite `κ`.
5. **Averaged `L^q` norms do not replace the pointwise floor.** On a two-atom probability space with atom mass `p=k^{-q}` and weight `w=1/k` on that atom (zero on the other), the weighted `L^q` averaging constant equals `1` for every finite integer `q≥2`, while the pointwise weighted constant is `k^{q−1}→∞`. Only the pointwise `L^1→L^∞` weighted norm gives an atom floor.
6. **Dependency role and scope.** In the refined chain, scalar Wightman reconstruction and full QFT mass-gap content have frontier `{BAL,R47,E,I1_EXT,OPE_EXT,SUB,FLOOR}`; the numerical spectral-gap predicate depends only on `{BAL,R47,E}`. Each of the four refinement roots is a single-node cut of the stress/Ward/reconstruction branch while leaving the spectral gap intact. All actual 4D SU(2) Wilson inputs-including the density floor, the OPE/subtraction theorem, `E` or the Wall-II splitting input, scalar/full Wightman reconstruction, the mass gap, and the Clay problem-remain **open**. No actual-Wilson theorem is proved or refuted.

A pure-stdlib exact-arithmetic certificate (`checks.py`, output `checks.log`) verifies 3223 checks with 0 failures.

---

## 2. Exact channel staircase

Let `a=L^{-N}`, `s_j=aL^j=L^{j-N}`, `j=0,...,N-1`, `L≥2`, `N≥1`. A weighted floor `w_min(s)≥c s^κ (log(1/s))^K` (`K>0` is a logarithmic gain in the floor) and channel coefficient log power `P≥0` give, after factoring `β_N a²/(2D)`, the raw pairing
```
Raw(w,d;κ,θ,P) = a^{w-7+θ} Σ_{j=0}^{N-1} s_j^{d-w-κ} (1+log(1/s_j))^P,
σ(w,d;κ,θ) = max(7−w−θ, 7−d+κ−θ).
```
Exact summation gives this exponent in the three cases `d−w−κ>0`, `=0`, `<0`. After exact subtraction of all allowed channels `d≤m` (allowed dimensions `{0,4,5,6,...}`), the worst remaining channel is `d=m+1`:
```
σ_worst(w;m,κ,θ) = max(7−w−θ, 6−m+κ−θ).
```
At `w=7,θ=0`, `σ_worst=max(0,6−m+κ)`, and `σ_worst<2 ⇔ m>4+κ`; the minimal integer cutoff is `m_min(κ)=⌊4+κ⌋+1`. Writing `κ=n+ρ` with `0≤ρ<1` yields:

| Floor exponent | Minimal removed prefix | Connected variant | Worst remaining channel | Worst exponent |
|---|---|---|---|---|
| `κ∈[0,1)` | `{0,4,5}` | `{4,5}` | `6` | `1+κ∈[1,2)` |
| `κ∈[1,2)` | `{0,4,5,6}` | `{4,5,6}` | `7` | `κ∈[1,2)` |
| `κ∈[2,3)` | `{0,4,5,6,7}` | `{4,5,6,7}` | `8` | `κ−1∈[1,2)` |
| `κ∈[n,n+1)` | `{0,4,...,5+n}` | `{4,...,5+n}` | `6+n` | `1+κ−n∈[1,2)` |

At `κ=n+1` the old cutoff gives `σ_worst=2`; the next cutoff gives `1`. The prior cutoff always gives `≥2`, so minimality and strictness both hold.

---

## 3. Sharp `κ=1` obstruction and endpoint plateau

For the worst channel `d=m+1`, the per-step ratio to the required `(IB_η)` bound is, up to a positive scale-independent constant,
```
R_j(η) = a^{1+θ} s_j^{m-5-κ-η} (1+log(1/s_j))^P / [q_j c (log(1/s_j))^K],   q_j≥1.
```
With `η_max=m−4+θ−κ`, the endpoint analysis is exact:
- `0<η<η_max`: uniformly bounded (`a^{η_max−η}` kills every fixed log power);
- `η>η_max`: `R_0` diverges;
- `η=η_max`: `R_0=(1+N log L)^P/(N log L)^K`, bounded iff `P≤K`; for `P>K` it diverges like `(N log L)^{P−K}`.

At `κ=1,m=5,w=7,θ=0`, `η_max=0`, so every `η>0` fails:
```
R_0(η) = L^{Nη}(1+N log L)^P / [q_0 c (N log L)^K] → ∞.
```
Exponential `L^{Nη}` defeats any fixed power of `N`, so no fixed logarithmic gain in the floor can rescue `κ=1`. Exact rational lower bounds (with `q_0=c=1,P=0`, rigorous atanh-series log brackets) include:

| `L` | `N` | `η` | Floor log gain `K` | Certified lower bound |
|---:|---:|---:|---:|---|
| 2 | 200 | `1/2` | 5 | `>10^{18}` |
| 2 | 2000 | `1/10` | 5 | `>10^{40}` |
| 3 | 400 | `1/2` | 5 | `>10^{25}` |
| 5 | 1000 | `1/2` | 5 | `>10^{40}` |
| 2 | `10^7` | `1/1000` | 50 | `>1` |

For the physical `κ=0,m=5` case, `η_max=1` and the interior window `(0,1)` contains `η=1/2`; as `κ↑1` the window shrinks to `(0,1−κ)` and disappears at `κ=1`.

---

## 4. Removing the first `d_C=6` channel

If `d_C=6` is exactly subtracted or vanishes, the worst remaining channel is `d_C=7` and
```
σ_worst = max(0,κ),     η_max = 2−κ,
```
so `σ_worst<2` and a nonempty interior window hold exactly for `κ<2`. At `κ=1`, the weak `{0,4,5}` subtraction gives `σ=2` while `{0,4,5,6}` gives `σ=1`; at `κ=2`, the latter gives `σ=2` and also removing `d_C=7` gives `σ=1`. Thus a proof covering `κ∈[1,2)` must add a new `d_C=6` cancellation/subtraction input. The first-order `d_C=6` channel is nonzero in the actual dictionary, so this is not automatic.

---

## 5. Why neighboring routes do not bypass the floor leaf

**Bounded-action positivity gives `κ=∞`.** For a block of `n^4` sites, the plaquette count is `N_P(n)=6n^2(n+1)^2≤24n^4` (equality in the crude last bound iff `n=1`). Since SU(2) plaquette actions lie in `[0,2]`, `ρ_B≥e^{−2βN_P(n)}=e^{−12βn^2(n+1)^2}≥e^{−48βn^4}`. With `a~1/n` and fixed `β>0` (or `β` bounded below), the effective exponent satisfies `log(1/ρ_min)/log n ≥ 12β n^2(n+1)^2/log n ≥ 12β n^3→∞` (using `log n≤n`), and the `j=0` channel term is at least `n(1+12βn^4)`. Positivity alone cannot give finite `κ`; RG cancellation remains necessary and open for Wilson.

**Averaged `L^q` norms give no pointwise floor.** On a two-atom space with atom mass `p=k^{-q}` and weight `w=1/k` on that atom, zero on the other, `C_q=w/p^{1/q}=1` while `C_WPD=w/p=k^{q−1}→∞`. Even a uniform `L^2` or finite-`q` operator bound coexists with arbitrarily small atom floor.

**Graph role.** In the refined dependency chain, `OPE_WORD` has frontier `{BAL,R47,I1}` and does not feed reconstruction; the stress/Ward/reconstruction branch has frontier `{BAL,R47,E,I1_EXT,OPE_EXT,SUB,FLOOR}`; the numerical spectral gap has frontier `{BAL,R47,E}` and is unchanged by the refinement. Each refinement root is a single-node cut of the stress/Ward/reconstruction branch while preserving the spectral gap, and removing `E` kills the spectral gap and reconstruction while preserving `F3`.

**Scalar-sector gap is not the full gap.** On the Wall-II route, `ϖ=min(1/2,1/C_A)/Γ≤1/2` with equality iff `C_A≤2,Γ=1`; the gap ceilings are `8/(625e²ℓ)` and `1/(32e²ℓ)` (ratio `625/256`). Moreover, the exact finite spectral tower with full support `{0,1/k,3}` and scalar sector `{3}` has scalar gap `3` while the full positive gap `1/k` has no uniform lower bound as `k→∞`, matching the massive-scalar-plus-free-Maxwell analogue: scalar Wightman reconstruction does not imply the full Hamiltonian gap.

---

## 6. Certificate and scope

`checks.py` is pure Python 3 standard library, deterministic, and reads no files. It prints and writes `checks.log` with **3223 checks, 0 failures**: exact raw-sum and exponent grid; staircase and boundary values; rigorous rational log brackets and quantitative `κ=1` witnesses; endpoint plateau; `d_C=6` ceiling shift; block-count/positivity exponent checks; averaged-norm counterexample; finite frontier/cut checks; and mass-gap route constants plus the finite scalar-vs-full gap model.

Scope: exact finite/kinematic algebra, deterministic channel/floor models, finite-volume positivity arithmetic, finite-dimensional spectral model, and finite dependency-graph logic. The actual 4D SU(2) Wilson density floor, exact coincident subtraction/OPE theorem, Wightman reconstruction, mass gap, and Clay problem remain open. No model or kinematic result is presented as an actual Wilson theorem.

**Context credit.** The underlying Wilson OPE/Ward/reconstruction consumer architecture and the equivalence of the mass-gap routes follow the line of work summarized by Smith, “Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean” (Zenodo 24094978, CC-BY-4.0), together with standard weighted conditional-expectation and channel-margin analysis. No external file or unlicensed material is copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
