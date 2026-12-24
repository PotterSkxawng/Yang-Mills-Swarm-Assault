# Certified One-Plaquette SU(2) Heat-Bath Benchmark and Gibbs Resampling Correction

**Integrator card**

- **Exact claims/labels:** (1) `PROVED`: for the one-plaquette SU(2) Wilson Gibbs measure with weight proportional to `exp(x chi_(1/2)(W))/Z`, every single-link heat-bath update replaces the plaquette holonomy by an independent draw from the single-plaquette Gibbs measure, so on gauge-invariant observables the heat-bath operator is a rank-one projection and its mean-zero spectral gap is exactly `1` for every real `x`; (2) `PROVED` scope correction: the operator `P f(U)=integral f(U V) dmu_x(V)` with eigenvalues `I_(2j+1)(2x)/I_1(2x)` is a Haar-reversible central convolution random walk, not the single-link Gibbs sampler for the one-plaquette Wilson measure; (3) certified exact-rational interval computation: brackets of the convolution gap `g(x)=1-I_2(2x)/I_1(2x)` at ten rational points `x in {1/4,1/2,3/4,1,3/2,2,3,4,5,10}` with stored widths at most `10^-60`, inherited 12-digit brackets at `x=1` and `x=1/2` reproduced, and non-overlapping strict decrease on the grid; (4) 13/13 deliberate certificate corruptions rejected by an independent longer-truncation verifier.
- **Scope:** one-plaquette SU(2) model only, both for the exact Gibbs resampling theorem and for the convolution random-walk spectral calculation. No actual 4D SU(2) Wilson estimate, no volume-uniform spectral gap, no spectral-independence constant for a 4D lattice, and no mass-gap or continuum theorem is proved; all actual 4D SU(2) Wilson targets remain `OPEN`.
- **Constants:** exact single-link Gibbs gauge-invariant gap `1`; convolution gap values to 12 decimals: `g(1/4)=0.876282071722`, `g(1/2)=0.759806276130`, `g(3/4)=0.655855992931`, `g(1)=0.566872573278`, `g(3/2)=0.432076350693`, `g(2)=0.341952732641`, `g(3)=0.237273924251`, `g(4)=0.180750589644`, `g(5)=0.145814691676`, `g(10)=0.074012251417`; stored bracket widths `<= 10^-60`; exact half-line limits `g(0+)=1` and `g(x)->0` as `x->infinity`.
- **Files:** `certify.py`, `certify.log` (`SUMMARY PASS=32 FAIL=0`, exit 0, pure Python 3 standard library, deterministic exact `Fraction` arithmetic), `certificate.json`, `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** Certifies high-precision rational intervals for the one-plaquette SU(2) convolution random-walk gap and proves that the actual single-link Gibbs heat bath resamples the plaquette holonomy in one step, correcting a benchmark conflation.
- **Opening exploited:** the prior single-plaquette heat-bath spectral computation `1-I_2(2x)/I_1(2x)` with rational Bessel intervals; its inherited 12-digit constants are independently rechecked here.
- **Ledger item moved:** C19-L2 (stochastic localization, spectral independence, Gibbs dynamics route) receives an exact model-class Gibbs-operator theorem, a sharp scope obstruction against using a convolution random walk as the Gibbs heat-bath benchmark, and a machine-checkable high-precision spectral certificate. Actual 4D SU(2) Wilson C19-L2 remains `OPEN`. Note: the campaign lane board row for this slot names C19-L6, while the slot mission names C19-L2; this work claims C19-L2 only and records the discrepancy.

---

## 1. Exact single-link Gibbs heat-bath theorem (`PROVED`)

Let `G=SU(2)` with normalized Haar measure `dU`, `chi_(1/2)(U)=tr_f(U)` the fundamental character, and for real `x` let

```
dmu_x(W) = Z(x)^(-1) exp(x chi_(1/2)(W)) dW,   Z(x) = integral_G exp(x chi_(1/2)(W)) dW.
```

Consider one Wilson plaquette with link variables `U_1,U_2,U_3,U_4 in SU(2)`, holonomy `W=U_1 U_2 U_3 U_4`, and Gibbs density proportional to `exp(x chi_(1/2)(W))` with respect to product Haar measure. The single-link heat-bath update of link `U_i` holding the other three links fixed replaces `U_i` by `U_i'` drawn from the conditional law, whose density is proportional to `exp(x chi_(1/2)(U_1 ... U_i' ... U_4))`.

**Theorem 1.** Fix any `i in {1,2,3,4}` and any values of the other three links. After updating link `i`, the new holonomy `W'=U_1 ... U_i' ... U_4` has law `mu_x`, independently of the old holonomy `W` and of the fixed links. Consequently, for every gauge-invariant function `f(W)`,

```
(P_HB f)(U) = integral_G f(W') dmu_x(W') = mu_x(f),
```

for every state `U`. Hence `P_HB` is a rank-one projection on `L^2(mu_x)` on gauge-invariant functions (`P_HB^2=P_HB`), its only nonzero eigenvalue on that subspace is `1` (constants), and its mean-zero gauge-invariant spectral gap equals `1`.

**Proof.** For `i=1`, set `P=U_2U_3U_4`. The conditional law of `U_1'` is proportional to `exp(x chi_(1/2)(U_1' P)) dU_1'`. Right multiplication `Z=U_1'P` preserves Haar measure, and `chi_(1/2)` is central, so `Z` has law `mu_x`; since `W'=Z`, the claim follows. For `i=2`, set `Q=U_3U_4U_1`. Cyclicity of `chi_(1/2)` gives `chi_(1/2)(U_1U_2'U_3U_4)=chi_(1/2)(U_2'Q)`, so `Z=U_2'Q` has law `mu_x` and `W'=U_1 Z U_1^(-1)`. Because `mu_x` is a class measure, conjugation by `U_1` leaves `mu_x` unchanged, so `W'` again has law `mu_x`. The cases `i=3,4` are identical after cyclic relabelling. The conditional update does not depend on the old value of `U_i` once the other three links are fixed, so the resulting `W'` is independent of the old holonomy. Finally, averaging `f(W')` over the update gives the constant `mu_x(f)` for every `U`; thus `P_HB` is the projection onto constants in `L^2(mu_x)` on gauge-invariant functions. QED.

**Consequence and scope correction.** The earlier benchmark operator `P_conv f(U)=integral f(UV) dmu_x(V)` is a convolution random walk by independent central increments, reversible with respect to Haar measure, not the Gibbs heat-bath Markov kernel of the one-plaquette Wilson measure: the actual single-link Gibbs sampler has gap `1`, whereas `P_conv` has the nontrivial spectrum computed below. The two operators coincide only at `x=0` for gauge-invariant mean-zero functions (both send them to zero). This is an exact model-class obstruction to importing the `1-I_2(2x)/I_1(2x)` number as a Gibbs-sampler gap. It does not determine or bound the local single-link heat-bath gap on a 4D lattice, where a link borders six plaquettes and the updated link affects six holonomies simultaneously.

## 2. Certified high-precision convolution gap table (`PROVED` by exact rational intervals)

For the convolution walk `P_conv` on `L^2(SU(2), Haar)`, Peter-Weyl gives eigenvalues `I_(2j+1)(2x)/I_1(2x)` with `j=0,1/2,1,...`, and the gap is `g(x)=1-I_2(2x)/I_1(2x)` since `I_n(z)` decreases in integer order `n>=1` and the largest nontrivial eigenvalue is at `n=2`. The numbers below are rigorous rational brackets, not floating-point estimates.

For integer `n>=0` and rational `z>0`, all terms of

```
I_n(z) = sum_(k>=0) (z/2)^(n+2k) / (k! (n+k)!)
```

are positive. Truncating at `k=K` gives a lower bound; for `k>=K+1` the ratio of consecutive terms is `(z/2)^2/((k+1)(n+k+1)) <= r = (z/2)^2/((K+1)(n+K+1)) < 1`, so the remainder is at most `t_K r/(1-r)`. This yields exact rational lower and upper bounds for `I_1(2x)` and `I_2(2x)`, hence for `g(x)` by interval division.

| `x` | certified `g(x)` rounded to 12 decimals | stored width |
|---:|---:|---:|
| `1/4` | `0.876282071722` | `1e-60` |
| `1/2` | `0.759806276130` | `1e-60` |
| `3/4` | `0.655855992931` | `1e-60` |
| `1` | `0.566872573278` | `1e-60` |
| `3/2` | `0.432076350693` | `1e-60` |
| `2` | `0.341952732641` | `1e-60` |
| `3` | `0.237273924251` | `1e-60` |
| `4` | `0.180750589644` | `1e-60` |
| `5` | `0.145814691676` | `1e-60` |
| `10` | `0.074012251417` | `1e-60` |

The 12-digit values at `x=1` (`0.566872573278`) and `x=1/2` (`0.759806276130`) agree with the inherited prior computation, and the full-precision rational intervals are stored in `certificate.json`. Standard Bessel asymptotics give the limits `g(0+)=1` and `g(x)->0` as `x->infinity` (numerically `g(10) ~ 0.074`); on the ten-point grid the stored intervals are pairwise non-overlapping and strictly decreasing, so `g` is certified strictly decreasing on these points without any floating-point comparisons.

## 3. Machine-checkable certificate and corruption tests

`certify.py` is deterministic pure Python 3 standard library code using `fractions.Fraction` only for every assertion; it performs no network or file reads other than reloading its own JSON certificate. It runs `make_certificate()` with `K=100` Bessel terms and 60 stored decimal places, writing `certificate.json` with fields `schema`, `function`, `method`, `K`, `digits`, and ten records `{x, gap_lo, gap_hi}`. The verifier reloads the JSON and independently recomputes enclosures with a longer truncation `K+20=120`, checks canonical strictly increasing `x`, exact rational endpoint containment, width `<= 10^-55`, strict interval ordering across the grid, and the certified limits.

Corruption tests mutate the loaded certificate in 13 distinct ways: setting a lower bound equal to the upper, setting an upper bound equal to the lower, swapping bounds, incrementing the last stored digit of a lower bound, decrementing the last stored digit of an upper bound, changing a point's rational `x`, inserting a non-numeric decimal, inserting a negative bound, deleting a required field, truncating the point list, changing the schema string, duplicating a point, and reversing point order. All 13 mutations are rejected by the verifier.

`certify.log` reports **`SUMMARY PASS=32 FAIL=0`** (exit code 0): 1 analytic Bessel order check, 1 resampling theorem check, 10 bracket checks, 2 inherited constant checks, 2 monotonicity and limit checks, 2 certificate generation/reload checks, 13 corruption-rejection checks, and 1 aggregate corruption check.

## 4. Ledger status and remaining open work

The C19-L2 ledger item remains `OPEN` for actual 4D SU(2) Wilson. What moved is the model-class dynamics benchmark: the exact single-link Gibbs heat-bath theorem removes a conflation between a Haar-reversible convolution random walk and the Wilson Gibbs sampler, and the ten-point rational certificate upgrades the one-plaquette convolution gap benchmark to a machine-checkable, corruption-tested artifact. Next required steps toward the ledger's close criterion are a genuine multi-plaquette local heat-bath spectrum with rigorous truncation tails (a link bordering six plaquettes in 4D), a volume-uniform spectral-independence or Poincare bound, and the constructive-RG or reflection-positivity inputs needed to connect finite-lattice dynamics to the continuum mass gap; none of these is claimed here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
