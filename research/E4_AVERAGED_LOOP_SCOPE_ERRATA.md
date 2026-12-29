# Actual-Wilson scope and consumer-ready cards for the averaged winding-loop E4 ratio witness

**Role:** Bridge/Consumer 2 (scope enforcement, theorem/errata cards). **Date:** 2026-12-24.

## Summary

This card set fixes the exact actual-Wilson E4 ratio statement on averaged winding loops and locks every inherited or emerging result about it to its true scope. The actual 4D SU(2) Wilson statement - whether there is a uniform `c>0` with `E'_{n_k}(\bar W_{j,k}) >= c Var(\bar W_{j,k})` for all large even `k` and both averaged temporal/spatial winding loops along `beta_k=k+2`, `L_k=2^{3k/2}`, `n_k=2^k n_0` - remains **OPEN**. A deterministic checker certifies the card arithmetic, the `beta=0` product Haar benchmark ratio `E'/Var = L_k/n_k = 2^{k/2}/n_0 -> infinity`, exact finite-product winding-loop incidence counts, bounded-density boundary examples, and a scope linter with positive/negative and tamper controls.

## What a full-support finite-range Gibbs counterexample would and would not refute

**Would refute (class level only):** any class-uniform theorem asserting that *every* translation-invariant full-support uniform-finite-range Gibbs measure in the stated model class satisfying coarse `BP(n_0,1/2)` and the coset/variance upper bounds obeys a uniform positive lower bound `E'/Var >= c>0`. Such a counterexample must be density-degenerate (`a/b -> 0`) relative to a product or bounded-spectrum Gaussian reference, because the bounded-density barrier gives `E_n^mu(f) >= (a/b) Var_mu(f)` (product reference; `c(a/b)` for a reference with resampling constant `c`) and the Gaussian barrier gives `E_n >= (m/M) Var`. The `beta=0` product Haar law is full-support finite-range translation-invariant with coarse product `BP(n,1)` and has ratio `L_k/n_k -> infinity`; it is a benchmark, never an E4 counterexample, and does not save a universal class lower bound.

**Would not refute:** actual 4D SU(2) Wilson E4. That statement concerns one specific sequence of SU(2) Wilson measures at `beta_k=k+2`; a `Z_2`, `U(1)`, finite-group, Ising, or other-action/other-scaling Gibbs measure is not that measure. Absent an explicit transfer/comparison theorem placing the actual Wilson sequence in the counterexample class with all hypotheses matched, a class counterexample does not refute actual-Wilson E4, does not prove `E'/Var -> 0` for Wilson, does not contradict the conditional bounds from the quoted coarse input, and adds no consumer edge to Smith `E`, the mass gap, `(H2)`, `(H1)`, `BP_loc`, or Clay. If the construction is only finite, fixed-volume, zero-temperature singular, non-Gibbs, or has growing interaction range, its scope is narrower still and it does not even refute the uniform-finite-range full-support Gibbs class statement.

**Canonical citation:** "Counterexample (abstract class: [group/model], [parameters/scaling], full-support finite-range Gibbs, density-degenerate `a/b -> 0`) to the class-uniform E4 ratio lower bound from coarse BP/coset/variance bounds; **not** a counterexample to actual 4D SU(2) Wilson E4, which remains OPEN."

## Scope status of the main result types

| Result type | Exact label | Scope / citation warning |
|---|---|---|
| Actual-Wilson E4 ratio statement on averaged winding loops (E4-W) | OPEN | Actual 4D SU(2) Wilson; two averaged loops only, not the full gauge-invariant infimum/BP |
| `beta=0` product Haar ratio `L_k/n_k = 2^{k/2}/n_0 -> infinity` | PROVED | Benchmark (independent full-support finite-range Gibbs); not Wilson |
| Conditional upper bounds `Var <= 8n_0^2 2^{-k}`, `8n_0 2^{-k/2}`; `E' <= 4n_0^2 2^{-k}`, `4n_0 2^{-k/2}` (`32*2^{-k}`, `16*2^{-k/2}`, `16*2^{-k}`, `8*2^{-k/2}` at `n_0=2`) | PROVED-CONDITIONAL (on quoted unrefereed v7 coarse BP Cor. 166/165) | Kills the variance-lower-bound witness criterion only; ratio witness stays OPEN; temporal `E'` exponent is `2^{-k}` |
| Abstract finite `Z_2` singular-support obstruction (translation invariant; coarse `BP(n,1)`; `E'=0`; positive loop variance; gauge-invariant companion) | PROVED abstract model; COUNTEREXAMPLE to coarse/variance/coset closure only | Singular support, not full support, not Gibbs, not Wilson; A4 union-bound proof repaired (exact 36-parameter certificate) |
| Abstract finite `Z_2` full-support positive-density mixture (`a=2^{-10k}>0`, `a/b>0`, `a/b->0`, `E'/Var <= 2^{-4k}->0`) | PROVED abstract model (proof cross-term factor corrected; statement survives); COUNTEREXAMPLE to support/positivity/coarse-BP closure | Full support and positive density, but not finite-range Gibbs, not bounded-density, not Wilson; related full-torus-range mixture is not uniform-local finite-range |
| Bounded-density barrier `E_n^mu >= (a/b) Var_mu`, Gaussian barrier `E_n >= (m/M) Var` | PROVED model-class barriers | Wilson outside bounded-density class (`a/b = exp(-12 beta_W L^4) -> 0`); bounded-spectrum Gaussian is not Wilson |
| Relaxed two-sided operator class extremum (`K_*`, `X_T`) and synthesis fixed-point theorem | PROVED operator/finite derivation algebra | Not actual Wilson `K`; no E4 implication; not a Yang-Mills no-go |
| Full-support uniform-finite-range Gibbs counterexample to class-uniform E4 ratio | OPEN (campaign kill test; candidate constructions not accepted) | If accepted: class-uniform refutation only; actual-Wilson E4 remains OPEN |

## Errata highlights for consumers

1. Never write "counterexample to E4" without "class-uniform" and the exact model class; earlier report/earlier report are abstract finite `Z_2` models and do not refute actual-Wilson E4.
2. earlier report is full-support positive-density but **not finite-range Gibbs** and **not bounded-density** (`a/b -> 0`); earlier report is singular. Neither is a Gibbs/bounded-density counterexample.
3. Averaged winding-loop variance upper bounds do not kill the ratio statement; they kill only the variance-lower-bound witness criterion.
4. Product Haar has exact `E'/Var = L_k/n_k -> infinity`; any product-measure counterexample claim is wrong.
5. Corrected constants/normalization: `E'_n(f) = n^{-4} sum_x E_mu Var_mu(f | F_{V_x^c})` (equals `(L/n)^4` times the cube average); temporal `E'` bound `4 n_0^2 2^{-k}` (not `2^{-k/2}`); sharp `n_0=2` values `32*2^{-k}`, `16*2^{-k/2}` (variance) and `16*2^{-k}`, `8*2^{-k/2}` (`E'`).
6. earlier report union-bound proof erratum: dependent pairs and `R=I` expected pairs in A4 are repaired with `E[#pairs] <= 2^{2K-M}+2^{f+K-M}+2*2^{K-M} <= 3*2^{K-M/2}`; the theorem survives; the original checks omitted the parametric A4 bound. earlier report line-14 `<3e-5` is corrected to `4.089e-5`; the needed rigorous `log2 V/M <= 2.098e-5 < 3e-5` holds. earlier report §2.6 cross-term exponent is corrected by an `L^6`/`L^4` factor (`7k-2+K+d-M` temporal, `4k-2+K+d-M` spatial at `n_0=2`); `E'/Var <= 2^{-4k}` survives.
7. earlier report Theorem 2 (operator class extremum) and Theorem 1 (fixed-point derivation algebra) are not actual-Wilson bounds and have no E4 implication.

## Open items

Actual 4D SU(2) Wilson E4, `(GC*_1)`, `(CD-poly-W)`, `(CD-subexp-subseq-W)`, `(SVG-W)`, full-range `(H2)_diag`, `(H1)`, `BP_loc`, Smith `E`, mass gap, existence, and Clay remain OPEN. The minimal missing lemma for actual Wilson is a uniform Wilson-specific lower bound `E'_{n_k}(\bar W_{j,k}) >= c Var(\bar W_{j,k})` (`j=0,1`) or an actual-Wilson ratio witness `E'/Var -> 0` (with the quoted conditional chain, a genuine `(GC*_1)` witness disqualifies full-range `(H2)_diag`).

## Checks

`cd the working archive/earlier report && python3 checks.py > checks.log 2>&1; echo $?` - pure Python 3 stdlib, deterministic, no network; SUMMARY PASS=275 FAIL=0 (exit 0). Covers card/errata structure, exact UV-wing/card arithmetic (including `d/M=(n_0/L_0)^4`, `K/M=4/b^4`, `L_k/n_k=2^{k/2}/n_0`, `168*2^72` density exponent), exhaustive product-Haar incidence counts for `(L,n)=(4,2),(5,2),(6,3)`, exact bounded-density boundary examples (`a=0` parity; tilted parity `a/b=1/3`, ratio `3/4`; 3-site parity `Cov=I_3` yet `lambda_1=0`), and a scope linter with 11 positive controls, 8 negative controls, 2 tamper controls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
