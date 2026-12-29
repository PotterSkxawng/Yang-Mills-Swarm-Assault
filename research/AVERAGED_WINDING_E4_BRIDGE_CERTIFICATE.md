# Exact bridge certificate and quantifier matrix for the averaged winding-loop E4 ratio statement

## Summary

This note records an exact rational interval certificate and a quantifier matrix relating the averaged winding-loop E4 ratio statement to block-averaging inequalities, Smith's fixed-box defect `E`, and mass-gap consumer chains. The certificate is finite arithmetic and exact logic only. Every actual 4D SU(2) Wilson target (`E`, mass gap, full-range split inequality `(H2)`, all-tori `(H1)`, `BP_loc`, the E4 ratio statement in either direction, existence/Wightman/stress, and the Clay problem) remains **OPEN**. No toy, finite, abstract, or conditional result is promoted to a Wilson theorem.

## Definitions and quantifiers

For even `k>=12` and fixed `n_0>=2` (certified at `n_0=2`):

`beta_k = k+2`, `b_k = 2^k`, `L_{0,k} = 2^{k/2}`, `L_k = 2^{3k/2}`, `n_k = 2^k n_0`, `d_k = floor(sqrt(n_k L_k))`.

With `E'_n(f) = n^{-4} sum_x E_mu Var_mu(f | F_{V_x^c})` and `lambda_n(mu) = inf_{f gi, Var(f)>0} E'_n(f)/Var(f)`, `BP_mu(n,vartheta)` means `E'_n(f) >= vartheta Var(f)` for every real gauge-invariant `f`.

The E4 ratio statement for actual Wilson asks whether there is a uniform `c>0` with

`E'_{n_k}(\bar W_{j,k}) >= c Var(\bar W_{j,k})` for all large even `k` and `j=0,1` (E4-positive),

or the opposite averaged-loop ratio witness `E'_{n_k}(\bar W_{j,k})/Var(\bar W_{j,k}) -> 0` (all-k or along an infinite subsequence). The all-k witness direction implies `lambda_{n_k} -> 0`; the subsequence direction does not by itself.

## Exact certified constants

Using pure rational interval arithmetic (exact `Fraction` arithmetic; deterministic, standard-library only):

- Interval foundations: `pi in (3.14159, 3.1416)`, `log 2 in (0.69314, 0.69315)`, `e in (2.71828, 2.71829)`, `e^2 in (7.38905, 7.38906)`, `exp(7/12) <= 1.792002`, `exp(-7/12) in (0.55803, 0.55805)`, `log(3425/3416) in (0.002631195, 0.002631196)`.
- Sequence legality for every even `k=12..60`: `2 n_0 + 4 <= L_{0,k}`, `17 k^2 log 2 <= 2^{k+1}`, `3 n_k - 2 <= d_k <= L_k/4`, and exact `n_k^4/L_k^4 = n_0^4 2^{-2k}`.
- Averaged-loop upper bounds (`n_0=2`): `E'_{n_k}(\bar W_{0,k}) <= 16*2^{-k}`, `E'_{n_k}(\bar W_{1,k}) <= 8*2^{-k/2}`, `Var(\bar W_{0,k}) <= 32*2^{-k}`, `Var(\bar W_{1,k}) <= 16*2^{-k/2}`. The time-winding exponent is `2^{-k}` (corrected from `2^{-k/2}`). At `beta=0` product Haar, the exact ratio is `L_k/n_k = 2^{k/2}/n_0` (`32, 512, 524288` at `k=12,20,40`).
- Block-averaging / Wall-II endpoint: `vartheta = min(1/2, 1/C_A)/Gamma`. Sample chain: `K_1=1/4 <= K_1^*=1/2`, `K_inf=1/2`, `log Gamma <= 7/12`, `Gamma <= exp(7/12) <= 1.792002`, `vartheta >= 0.279017`. Sample continuum gap constant `vartheta/(16 e^2 l)` with `l=4` is in `(5.90e-4, 5.91e-4)`.
- Smith `E` constants: `2/137 = 0.01459854...`; `C_* = 1708/25`; `C_*(2/137) = 3416/3425` exactly; `log(3425/3416) = 0.002631195787...`; `q_* = f^{-1}(1/548) in (0.000913242517, 0.000913242518)` for `f(q)=2 log(1+q)-log(1+q^2)`; `log(1/q_*) in (6.998509, 6.998510)`; twist `(1-q_*)/(1+q_*) in (0.99817518, 0.99817519)`; flux gap `log(7/(q_*(1+q_*))) > 8.9435`; single-mode threshold `x_15 in (0.0004868549, 0.0004868550)`; `15 f(e^{-7}) in (0.0273315, 0.0273316) > 2/137`; fixed-box/uniform-gap ratio in `(2659.8, 2659.9)`; `2/137` is `8194/137 = 59.8102...` times `1/4097`.
- Independent source-fidelity recomputation: for the abstract `Z_2` obstruction at `k=12`, `N=2^26`, `M=2^74`, `K=2^28`, `d=2^54`, `d/M=2^{-20}`, `K/M=2^{-46}`, density exponent `168*2^72`; its seed-2545 finite surrogate has 20 cyclic shifts with uniform coarse counts 8, minimum union Hamming distance `4>3`, exterior injectivity over 621 groups, `Var=1`, and conditional variance `E'_Q=0`. An intermediate source-proof audit flag on the infinite abstract theorem (dependent-pair/R=I step in A4) has been repaired elsewhere with an exact 36-parameter certificate; the theorem survives. The finite recomputation here is exact, and the Wilson bridge does not rely on the abstract theorem.

## Bridge quantifier matrix

Labels: arithmetic/logic certificates are `PROVED`; rules depending on unrefereed quoted block-averaging inputs (Cor. 166/102, Theorem 64) or Smith's interface are `PROVED-CONDITIONAL`.

| Rule | Premises | Conclusion | Label | Constant / missing hypotheses |
|---|---|---|---|---|
| B1 | `(H1)` coarse `BP(n_0,1/2)` + full-range `(H2)_diag` (uniform `C_A<infinity`, `Gamma>=1`) + quoted Cor. 166/102 | `BP(n_k,vartheta)` for all even `k>=12` | `PROVED-CONDITIONAL` on quote | `vartheta = min(1/2, 1/C_A)/Gamma`; `(H1)/(H2)` actual Wilson `OPEN` |
| B2 | `BP(n_k,vartheta)` | E4-positive | `PROVED` | restrict to `f = \bar W_{j,k}`; same `vartheta` |
| B3 | `uniform_BP_nk` (uniform `BP(n_k,vartheta)` all even `k>=12`; NOT Def.83 `BP_loc`) | E4-positive | `PROVED` | same `vartheta`; uniform `BP(n_k)` `OPEN` |
| B4 | B1 + B2 | E4-positive | `PROVED-CONDITIONAL` | `c=vartheta`; B1 hypotheses `OPEN` |
| B5 | E4-witness all-k (`Var>0`) | `lambda_{n_k} -> 0` | `PROVED` | `lambda <= E'/Var -> 0`; witness `OPEN` |
| B6 | E4-witness subsequence (`Var>0`) | fixed-`vartheta` `BP` fails for every `vartheta>0` along subsequence | `PROVED` | does not imply all-k `lambda -> 0` |
| B7 | B6 + `(H1)` + quoted Cor. 166/102 | `not (H2)_diag` | `PROVED-CONDITIONAL` on quote | contradicts B1/B4; quote unrefereed |
| B8 | E4-witness all-k + `(H1)` + quoted Cor. 166/102 | `not (H2)_diag` and `not uniform_BP_nk` (NOT `not BP_loc` Def.83) | `PROVED-CONDITIONAL` on quote | contradicts B4/uniform `BP(n_k,vartheta)`; no Def.83 inference |
| B9 | `E` + Smith Lemma 10.75/Prop. 10.76/Hyp. 10.16 + interface | Wall-I mass gap/clustering | `PROVED-CONDITIONAL` | `m_{l_0} >= log(3425/3416)/l_0`; `E`/interface `OPEN` |
| B10 | `(H2)_diag`+`H1`+quote + diagonal Def.-44 limit (existence/nontriviality) + regularity + repaired Theorem A'/B2 | Wall-II continuum gap | `PROVED-CONDITIONAL` | `m_*^{imp} = vartheta/(16 e^2 l)`, `l=n_0 a_0` |
| B11 | `(CD-poly-W)` | `(CD-subexp-subseq-W)` | `PROVED` | `r_k=d_k`, `c_k=k^{-A}d_k^{-B}` |
| B12 | `(CD-subexp-subseq-W)` + quoted Theorem 64 + Cor. 166/102 | `not (H2)_diag` | `PROVED-CONDITIONAL` on quote | fixed-`vartheta` failure along subsequence |
| B13 | `uniform_BP_nk` + quoted Cor. 166/102 | `not E4-witness` | `PROVED` | ratio `>= vartheta > 0` (NOT Def.83 `BP_loc`) |

**Non-edges (checked):** E4-positive does **not** imply `BP(n_k,vartheta)`, `(H2)_diag`, uniform `BP(n_k)`, Def.83 `BP_loc`, `lambda_{n_k} -> 0`, `E`, or mass gap; it controls two averaged observables only. Conversely Def.83 `BP_loc` (One Cube cyclic/local Poincare; `BP=>BP_loc` only one way and `BP_loc` does not imply `BP` by the flat-connection law) does **not** imply E4-positive or `BP`/`(H2)_diag`; the nonlocal averaged loops are not known to lie in the Def.83 test class, so Def.83 `BP_loc` is an independent disconnected leaf. An abstract conditional-expectation countermodel has ratio `1` for one observable and ratio `0` for another, so no formal inference to `lambda > 0` exists without additional structure. `(H1)`+translation+variance/coset bounds do not imply E4-positive (the abstract `Z_2` model and finite surrogate have coarse product `BP(n,1)`, `E'_Q=0`, `Var=1`). There is no edge in either direction between E4 and Smith `E`/FVC/`B°`; `E` does not bound `lambda_{n_k}`. An E4-witness kills the `(H2)_diag` route conditional on the quoted inputs, but does not refute `E`, the Wall-I mass gap, or a mass gap via Wall-I.

## Scope, missing hypotheses, and reproducibility

All actual-Wilson consumer targets remain `OPEN`. Missing inputs are: uniform E4 ratio bound or a Wilson-specific non-degeneracy excluding singular/small-density support; extension from two loops to all gauge-invariant `f` (for `BP`/uniform `BP(n_k)`); uniform split constants `C_A<infinity`, `Gamma>=1` on all rungs including intermediate laws for `(H2)_diag`; Def.-44 diagonal limit with existence/nontriviality and uniform `Z`/AC regularity for the Wall-II gap; a new bridge theorem to connect the UV-wing `lambda`/E4 data to the fixed-box defect `E` for Wall-I; and the independent Smith interface and existence/Wightman/stress inputs for the Clay problem. Def.83 `BP_loc` is an independent local/cyclic leaf, not known to contain the nonlocal averaged loops or imply `BP`; it has no E4 edge. Actual Wilson relative to product Haar has global density ratio `exp(-12 beta L^4)` (`168*2^72` at `k=12`), so it is outside uniform bounded-density comparison; any full-support Gibbs ratio witness must be density-degenerate.

The companion standard-library script prints every check and terminates with `SUMMARY PASS=115 FAIL=0`; it includes exact interval arithmetic, sequence legality, constant identities, quantifier-matrix validation, the finite-surrogate recomputation, and corruption controls rejecting tampered bounds, wrong exponents, wrong quantifiers, threshold misuses, and injected forbidden matrix edges.

## Erratum and correction addendum (independent audit X3-E05, X3-E06)

Two corrections from the independent adversarial audit are applied here and in the companion script and report:

1. **Definitional separation (X3-E05).** One Cube Definition 83 `BP_loc` is the cyclic-subspace/local Poincare condition for local gauge-invariant observables (`BP(n,vartheta) => BP_loc(n,vartheta)` one way only; `BP_loc` does not imply `BP` by the flat-connection law). It is not the same as the hypothesis `uniform_BP_nk`: existence of a fixed `vartheta>0` with `BP(n_k,vartheta)` for all even `k>=12` and all real gauge-invariant `f`. The three quantifier-matrix rules previously labelled B3/B8/B13 with a `BP_loc` premise/conclusion are restated for `uniform_BP_nk` only; Definition 83 `BP_loc` is kept as an independent, disconnected leaf with no edge to or from E4 (the nonlocal averaged winding loops are not known to lie in its test class). All non-edge and missing-hypothesis statements are updated accordingly.
2. **Repaired A4 certificate (X3-E06; erratum E-C11-04).** The old invalid A4 exponent using `2K-M` is removed. It is replaced by the repaired dependent-pair/`R=I` bound `E[#pairs] <= 2^{2K-M} + 2^{f+K-M} + 2*2^{K-M} <= 3*2^{K-M/2}` with `f=dim ker(I+R) <= M/2`, and variance-enumeration bound `V(M,d) <= 2^{bit_length(d+1)+d(2k-2)}`; hence `e4 = 2 + 12k + bit_length(d+1) + d(2k-2) + K - floor(M/2) <= -4` for all 36 combinations `k in {12,20,40,100}`, `n0=2..10` (worst value about `-9.197e21`; at `k=12,n0=2` about `-9.444e21`). The original finite check omitted the parametric A4 union bound; this corrected certificate is exact integer arithmetic and is independently confirmed.

The rerun companion script terminates with `SUMMARY PASS=115 FAIL=0`, validates 13 rules and 18 forbidden non-edges, and includes the repaired 36-combination A4 certificate. No actual 4D SU(2) Wilson target changes status: all remain **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
