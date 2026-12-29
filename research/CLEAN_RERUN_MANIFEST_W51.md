# Independent clean-rerun manifest for the report key computations

## Summary

An independent, self-contained clean-room rerun of eleven load-bearing report computational certificates reproduces every claimed exit status, PASS/FAIL count, normalized output hash and generated-file hash on two fresh runs per certificate (22/22 runs, 0 FAIL). The eleven certificates span transfer-ceiling arithmetic, threshold/testbed certification, a consumer-card constant package, a reflection-positive spin separator, a coherence referee engine, quartic ordered-phase fibre-margin constants, an exact BP_loc/D8 audit, a six-leg localization coefficient, an exact degree-24 `N_chain` polynomial, a consumer-contract scope graph, and crossing-locus cascade coefficients. A separate, from-scratch arithmetic checker implements 78 independent derivations of the load-bearing exact constants (78 PASS / 0 FAIL). Six corruption controls (three semantic script tampering tests, a SHA-256 pin-gate test, a deleted-dependency test, and a stale-expected-count test) are all detected. All computations are pure Python 3 standard-library exact/rational or high-precision Decimal arithmetic. No third-party packages, network access, or author-code imports are used. The scope is finite/exact computation and reproducibility only: no moving-box, continuum, or 4D SU(2) Wilson mass-gap claim is proved or strengthened.

## What was rerun

| Computation | Exact reproduced result (scope) | Runs | Result |
|---|---|---|---:|
| Fixed spatial `(1,1,1)` slice at `beta=1`, `T=1` transfer ceiling | `L_lo=12.643831475... <= Tr T`, `lambda_max(T)<=U_hi=6.279606331...`, `X(1)>0.699862173314...=5733.2709...c` (`c=1/8192`); fixed slice only | 2 | 17 PASS / 0 FAIL |
| Threshold/testbed certification for `V_T`, `V_3^(3)`, asymptotic-freedom window and low-dimensional testbeds | `V_3=0.1101991896717749`; 2D `Z_2` corrected parameterization `x=(LT/2)log coth(beta)` flips the naive verdict; testbed tables regenerated | 2 | 248 PASS / 0 FAIL |
| Consumer-card constants and overclaim register | `L=(1/2)log(63/32)=0.338699411795903...`, `C_*=1708/25`, `1-q=9/3425`, direct-`c` rate `6.261158339363...`, generic rate `0.002631195788...`; conditional on open Wilson inputs | 2 | 59 PASS / 0 FAIL |
| Local reflection-positive 4D spin separator | `X_{N,T}=(2T)^3 log(1+(q-1)r_N^T)`, rational witness `216 log(5/4)>43.2>c`, `a_*/8=1.1263565389...`; separator not gauge theory/Wilson | 2 | 37 PASS / 0 FAIL |
| Independent coherence referee engine | Canonical first-order law `R_coh^(1)=n'(7n'^2+8)/(5n'+8)=4n(7n^2+2)/(5n+4)` (`120/7` at `n'=4`); corrected BASE touch count `n'^2(n'+1)(n'+3)` gives `L=1/80`, `W=3/224` at `n'=4`; dense/non-Wilson counterexamples and controls | 2 | 192 PASS / 0 FAIL |
| Quartic ordered-phase cap and corrected fibre-margin window | `A_ord(n0)=(2n0/(2n0-1))^4`, `lambda0 <= (1-1/(2n0))^4`; `n0=2`: `a0 in [256/81,4]`, `Gamma_bd=19648/19683`; `n0=4`: `Gamma_bd=1909504/17294403`; conditional consumer constants | 2 | 102 PASS / 0 FAIL |
| Exact audit of `BP_loc`, gauge compression and separators | D8 `Lambda^2=1/4` vs single-chain `beta_2^2=1/8`, `beta_4^2=1/32`; zero-coupling margin `1+2/n` with anchors `n^3(n+2)` (`32,135,384,5120`); `1+2/n` strictly below at positive coupling; separator coefficients `9/16,225/256,3969/4096` | 2 | 90 PASS / 0 FAIL |
| Six-leg tree-localization leading coefficient | `S_6(D,D,D,D)=e^{-4 delta D} D^24/373248000 (1+O_delta(1/D))`; exact 24th/23rd finite-difference certificates | 2 | 46 PASS / 0 FAIL |
| Exact `N_chain` polynomial and tables | `N_chain(D)=sum_{k=1}^6 k! S(6,k) sum_{j=1}^k (-1)^{k-j} C(k-1,j-1) C(D+j,j)^4`; `N_chain(1)=237686`, `N_chain(10)=2816112748762511231`, `N_chain(30)=10343429101678364757069195391`; leading coefficient `1/(6!)^3=1/373248000`; degree-23 coefficient `7/31104000` | 2 | 75 PASS / 0 FAIL |
| Consumer contract, scope graph and exit-gate algebra | 41-node/40-edge acyclic scope DAG, `E-GATE` floor `log(3425/3416)`, corrected `H2` pencil criterion and feasible frontier; no promotion of finite/model statements to actual Wilson | 2 | 68 PASS / 0 FAIL |
| Crossing-locus cascade coefficients | Additive coefficients `1507/6144, -167/384, 1/8` and coherent coefficients `6725/18432, -205/384, 1/8`; coherent `c_2(1/4)=4409/18432`, `c_2(7/2)=509/18432`, vertex `205/96`, minimum `-15125/73728`; additive ladder no-real-root certificate | 2 | 47 PASS / 0 FAIL |

## Independent constant re-derivation

The from-scratch checker does not import any author script and reads no author output. It re-derives 78 checks from exact rational or high-precision Decimal formulas, including: `c=1/8192`; the fixed-slice `L_lo`, `U_hi`, `e^c`, margin, log-ratio `X(1)` and `5733.27c` ratio; quartic `A_ord`, `Gamma_bd`, `K_W` caps and `a_max` for `n0=2,3,4,5,8`; anchor counts, `1+2/n` margins, SU(2) rates `63/64`, `15/16`, and separator coefficients; `V_3=0.1101991896717749` and the corrected 2D `Z_2` verdict flip; `L=(1/2)log(63/32)`, `1-q=9/3425`, direct-`c` and generic rates, and the `8(32/63)^{19/2}<2/137` inequality; the `216 log(5/4)` witness and `a_*/8`; `R_coh^(1)` two forms and corrected BASE `L,W`; the `N_chain` formula, values at `1,10,30`, exact degree-24/23 coefficients and finite differences; and the additive/coherent cascade coefficients, vertices, minima and root sums. Result: 78 PASS / 0 FAIL.

## Reproducibility controls and dependencies

- Exact Python pin: CPython 3.9.6; pure standard library only (no third-party packages, no network, no git).
- Inputs are isolated copies of each authoritative script; originals and copies are both SHA-256 pinned in the manifest. Every run executes from a fresh directory with `PYTHONHASHSEED=0`, `LC_ALL=C`, `LANG=C`, `TZ=UTC`, `PYTHONDONTWRITEBYTECODE=1`.
- Normalization: CRLF to LF and decimal-second timing tokens normalized to `<TIME>s`; everything else is hash-compared verbatim, including regenerated `checks.log`, CSV tables, `consumer_contract.json` and output text.
- Determinism: each certificate is run twice from fresh copies; normalized stdout hashes and generated-file hashes must match both runs and the pinned manifest.
- Six corruption controls all fail loudly: semantic tampering of three independent checks makes the checks themselves report failure; a one-line modified script is rejected by the SHA-256 pin gate; deleting a required script from its isolated copy makes execution fail; injecting a stale expected pass count is rejected by the comparison logic.

## Scope statement

All included statements are finite, exact, model-class, testbed, or conditional results. In particular, the fixed-slice ceiling applies only at `beta=1` on the fixed spatial `(1,1,1)` slice; the separators and coherence engines are not actual 4D SU(2) Wilson proofs; the consumer constants are conditional on open Wilson inputs. Actual 4D SU(2) Wilson existence, the moving-box transfer criterion, the continuum limit, and the mass gap remain open. This report packages reproducibility evidence only and makes no new mathematical claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
