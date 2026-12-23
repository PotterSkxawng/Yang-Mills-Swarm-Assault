# Borel `t=2` / worldsheet cancellation: R2 referee replication, errata, and OPEN ledger

**Slot:** report (R2 Referee/Replication, Opening 36) · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `QUOTE`. Toy/model statements are never asserted as actual 4D SU(2) Wilson theorems.
**Reproduction:** pure-stdlib check script `research/code/report.py`, output `research/report.txt` (exit 0; `ALL report INDEPENDENT CHECKS PASSED`).

---

## 0. Verdict card

1. **Actual 4D SU(2) Wilson/H2 remains `OPEN`; no a breakthrough breakthrough.** Neither unconditional cancellation nor unconditional persistence of a `t=2` Borel branch in the exact finite-torus 4D SU(2) H2 forms is proved. The legal-torus (`L >= 8`) membership question `2 in V_crit(L)` - a complex or non-`{0,pi}` real critical value at action 2, atypical values at infinity, nonlinear H2 convolution/zero/accumulation at 2, and zero-mode/log separation - remains `OPEN` / `PROOF SKETCH WITH GAPS`.
2. **Finite-support Borel algebra independently certified (`PROVED`).** Exact hypergeometric log coefficients, higher-spin ratio coefficients, mixed cost-16 Cases A/B, and corrected area arithmetic through area 14 / cost 16 all reproduce. Every corrected leading coefficient is negative (same sign). Corrected values: `-13968/pi` through area 10, `-666704/pi` bulk through area 14 (`-663132/pi` on `4^4`), `-688976/pi` bulk / `-685404/pi` on `4^4` with mixed cost 16; **the old `-5008/pi` and `10016` are superseded**.
3. **Strongest toy/structural results replicated, with scope fixed.**
   - `PROVED` one-vertex `m`-gon worldsheet `C_m`: no critical value 2 for any `m>=2` (exact Niven-case scan `m=2..200`; nearest positive 4 for `m=2,3,4`, `>2` for `m<=9`, `<2` for `m>=10`); full spin sum cancels the `t=2` branch; for `m=2,3,4` no singularity in `|t|<4`. Exact normalization erratum below.
   - `PROVED`/exact 2D SU(2) torus full spin sum `Z_P=sum_{d>=1}[(2/beta)I_d(beta)]^P`: nonzero endpoint `t=2` coefficient `B_P=P 2^{P/2-1} pi^{-(P/2+1)}` and nonzero `D_P` for `P=1..6`; `P=1,2` exact; `P=3..6` bulk exclusion at 2 is `NUMERICAL`-supported.
   - `PROVED` exact U(1) cube-Bianchi toy: critical values `{0,3,4,6-2*sqrt2,6+2*sqrt2,8,9,12}` (2 absent); nearest 3 at all `pi/3`; two nondegenerate local minima; Hessian determinant `3/16` eliminated chart (`1/32` intrinsic); exact `Z=(2pi)^5 e^{-6 beta} sum_n I_n(beta)^6`.
   - `PROVED` exact U(1) two-holonomy family: singularity `t=4|cos(alpha/2)|`; `alpha=2pi/3` reproduces `t=2`; `alpha=pi` entire; `alpha>2pi/3` below 2. Constrained cancellation is not a generic `m faces -> t=2m` theorem.
   - `COUNTEREXAMPLE` (toy, `NUMERICAL` high precision): the degree-6 polynomial with complex critical pair at `A=2.000000000000-6.1e-15 i` has real critical values `0, 5.938471, 6.835023`; physical roots at `a=2` are real regular roots and Taylor coefficients decay (`n 2^n b_n`: `1.99e-5` at `n=8` to `8.30e-12` at `n=20`; effective radius `8.13 -> 7.22`, toward real saddle `6.835`). A complex critical value at 2 on a disconnected sheet does not by itself force a physical `t=2` branch; thimble/Stokes connectivity is needed.
4. **Legal-torus real-sector exclusions (`PROVED` for listed channels).** Cube parity forbids a single `-I` plaquette on `L>=2`; link-star weight 6 action 12 valid; wrapping-plane cocycle weight `L^2` action `2L^2` (`8` at `L=2`, `18` at `L=3`, `128` at `L=8`); no valid cocycle weight `<=4` on `(3,3,3,3)` (weight-5 exclusion is `QUOTE` connected-set census `<=5`, 291,786 sets). Real constant-link Gram stationary values `f in {0,2,4,9/2,6,8,10,21/2,32/3}`; non-flat real constant-link on `L^4`,`L>=2` has `A>=2L^4` (`>=8192` at `L=8`), action 2 only on `(1,1,1,1)`. Every positive rational 2D U(1) critical action on a torus with both sides `>=2` is `>=3`; none is `2/Q`, so no lift to 4D action 2. Constant abelian flux never equals 2 exactly on any anisotropic torus (Niven); square flux `16, 19.4868, 19.7234, 19.7382` for `L=2,4,8,16`; thin `(16,2,2,2)` `2.4595<c_*`, `(32,2,2,2)` `1.2327<2`.
5. **Quantifier/consumer repairs valid; one supplied example repaired.** Q1 rate range `c in (c_*,c_r]` (not all `(c_*,c_1)`); Q2 requires analyticity in a neighborhood of `t=2` (no accumulation of nonlinear singularities); Q3 requires explicit zero-mode/log separation `(B0)`; consumer mismatch M1-M7 stands (provider covers only weak-coupling tail `beta_k=sk`,`k>=k0`, one Wilson block map; not full `(H2)_diag`). The `S={1,-sqrt2}` accumulation example is invalid because `1+1=2` is an exact finite hit (`m=2,n=0`); repaired example `S={sqrt2,-1}` has no exact solution to `m sqrt2-n=2` but is dense near 2 (best error `8.67e-4` at `(408,575)` for `m<=500`). Conclusion stands.
6. **External survey integration.** The verified external survey (`research/GLOBAL_EXTERNAL_SURVEY.md`, 97 PASS/0 FAIL) confirms Clay is unsolved, OpenAI `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) proves existence only (no unique infinite-volume limit, no mass gap), Alpoge-Sussman (cite only; no licence) is SU(2), subsequential, one observable, no gap, Shoal issues #8/#11 closed with no gap, and all external mass-gap work is conditional/unrefereed/adjacent-dimension. **No external result supplies a `t=2`, complex-saddle, or legal-torus `a=2` estimate for 4D SU(2) Wilson.**

---

## 1. Exact algebra replicated (`PROVED` via Fractions)

- `B S_nu(t)=2F1(nu+1/2,1/2-nu;1;t/2)`; coefficients `b_k^(nu)=((nu+1/2)_k(1/2-nu)_k)/(k!2^k)` match `k![t^k]2F1` for `nu=1..6, k<=12`.
- Zero-balanced connection: `C_nu=-1/(Gamma(nu+1/2)Gamma(1/2-nu))=-cos(pi nu)/pi=(-1)^(nu+1)/pi`; `D_nu=(1/4-nu^2)C_nu=-(nu^2-1/4)C_nu`. `pi D_nu` for `nu=1..6`: `-3/4, 15/4, -35/4, 63/4, -99/4, 143/4`.
- `R_j=S_(2j+1)/S_1=I_(2j+1)/I_1`: `pi C(R_j)=(-1)^(2j)-1` (`-2` half-integer spin, `0` integer); `pi E_u(R_j)=+3` half-integer, `-8j(j+1)` integer. Verified exact product/ratio algebra for `j=1/2..5/2`; high-order extraction at `k=60` approaches slowly for `j=3/2,5/2` (exact algebra fixes the limit).
- Multi-spin: `R_{1/2}-R_{3/2}` cancels `C` and `u log u`, leaves higher branch (`k^2 E_k ~ -66` at `k=60`); `5R_{1/2}-6R_{3/2}+R_{5/2}` cancels four leading logs, leaves `u^4 log` (`k^4 E_k ~ 2.39e4` at `k=60`); `S_1+S_2` has `C=0`, `D=3/pi` (`k E_k`: `0.9993,0.9917 -> 0.95493`). Mixed A/B unscaled `pi C=-93312,-917504`; scaled `-11520,-10752`.

---

## 2. Corrected finite-support arithmetic and dyadic budget (`PROVED` arithmetic; enumeration counts `QUOTE`)

| object | old (superseded) | corrected |
|---|---:|---:|
| `G<=10` | `2R^4+32R^8+224R^10` | `2R^4+32R^8+672R^10` |
| `G(1)` | `258` | `706` |
| `G'(1)` | `2504` | `6984` |
| `pi*C(G)` | `-5008` | `-13968` |
| lateral `2|C_num|` | `10016` | `27936` |
| `pi*C(log(1+G))` | `-5008/259` | `-13968/707` |
| `[z^1]G` | `-3756` | `-10476` |

- Bulk `C_num` at areas `4,8,10,12,14`: `-16,-512,-13440,-14784,-637952`; cumulative `-16,-528,-13968,-28752,-666704`. `4^4` cumulative at 14 `-663132`. Mixed16 adds `-22272`: totals `-688976/pi` bulk, `-685404/pi` on `4^4`; lateral `1,377,952` / `1,370,808`. Full `G<=14`: `G(1)=24106, G'(1)=333352`, `pi*C(log(1+G))=-666704/24107`.
- `c_*=3pi^2/11=2.6917102912`, `s=log2/c_*=0.2575118068`, `1-2/c_*=0.2569779866`; endpoint `t=2` excess `k=5,10,20,40` (`n0=2,K=1/4,p=0,c=1`): `19.4931, 47.4975, 282.0016, 9940.6155`.

---

## 3. Toys replicated (`PROVED` where exact; `NUMERICAL` where noted)

- **`C_m` one-vertex worldsheet**: `V_m` exact table matches (m=2 `{0,4}`, m=3 `{0,4,4.5}`, m=5 `{0,3.4549,3.5,4}`, m=6 `{0,3,3.1716,4}`, m=9 nearest `2.1056`, m=10 nearest `1.9098`); exact Niven-case scan `m=2..200` finds no critical value 2; numeric scan `|V-2|<1e-8` none. Literal identity `sum_d d^2 a_d(beta)^2=I_1(2 beta)/beta` verified as exact power series through `beta^14`; true constrained `Z_m=e^{-m beta}` times literal (erratum E1).
- **2D SU(2) torus full spin sum**: exact `S_0^P` rational coefficients `P=1..6`; `A_2(z)=S_0(z/2)` coefficients `1/16, 9/512, 75/8192, 3675/524288`; `B_P,D_P` reproduced (P=1 `B=0.1269872719,D=-0.3001054387`; ... P=6 `B=0.2463835741,D=-0.0003476311`). `P=1,2` exact; `P=3..6` bulk leading-singularity exclusion `NUMERICAL`.
- **U(1) cube Bianchi**: exact `Q(sqrt2)` enumeration gives the 8-value set with 2 absent; Hessian at `pi/3`: `3/16` eliminated chart (`1/32` intrinsic); two nondegenerate local minima.
- **Complex-saddle degree-6 toy**: real critical values `0, 5.9384711437, 6.8350227240`; complex pair `1.9214412187 +/- 1.3552390500 i` at `A=2.000000000000-6.1e-15 i`; tracked physical roots at `a=2` are `-1.276738,-0.597895`; `n 2^n b_n` decays to `8.30e-12` at `n=20`, effective radius `7.22` (toward `6.835`), not 2.
- **GF(2)/real/flux**: `(3,3,3,3)` rank 240, no valid weight `<=4`, star weight 6 valid, wrap weight 9 valid; `(2,2,2,2)` rank 45, wrap weight 4, star 6 valid. Constant-link positive `f`: m=2 `{2}`; m=3 `{4,9/2,6}`; m=4 `{6,8,10,21/2,32/3}`. 2D U(1) rational positive actions min 3, values `<4.5` `{3,4}`, no `2/Q`. Flux exact-2 scan none; anisotropy numbers match.

---

## 4. Errata and statement-fidelity flags

| # | Issue | Repair / label |
|---|---|---|
| E1 | `C_m` partition written `Z_m=sum d_j^2 a_j^m` and `Z_2=I_1(2 beta)/beta`, "m=1 gives e^beta" - missing global `e^{-m beta}` from action `sum(1-cos theta)`. | True `Z_m=e^{-m beta} sum_j d_j^2 a_j^m`; `Z_1=1`, `Z_2=e^{-2 beta}I_1(2 beta)/beta`; literal sum equals `I_1(2 beta)/beta` exactly. Borel critical-value conclusion unaffected (same residual series), fix exact identities/normalization. `ERRATUM` (`PROVED`). |
| E2 | Top coefficient of `[z^k]S_nu^m` stated as `m b_k^(nu)`. | Correct leading coefficient `(-1)^k m^k nu^(2k)/(k!2^k)` (all compositions); degree `2k`, nonzero, termwise `nu^(2k+2)` divergence unchanged. `ERRATUM` (`PROVED`). |
| E3 | `P=6` factor labeled `(-2)^9/9!=-1/2835`. | Correct `-512/362880=-4/2835`; `D_P=-0.0003476311` already matches correct factor. `ERRATUM` arithmetic label (`PROVED`). |
| E4 | GF(2) min weight 6 table claim. | Code checks weights `<=4` plus star 6; weight-5 exclusion is `QUOTE` connected census `<=5` (291,786 sets). Cite it or mark `QUOTE`. |
| E5 | Complex-saddle toy labeled `PROVED` for polynomial. | `p,q` decimals (`A(z)=2` to `6e-15`), root tracking/Taylor series numerical; label `COUNTEREXAMPLE (toy, NUMERICAL)` unless exact algebraic `p,q` and certified bounds supplied. |
| E6 | Q2 example `S={1,-sqrt2}`. | Invalid: `1+1=2` exact hit (`m=2,n=0`). Repair `S={sqrt2,-1}`: no exact solution, dense near 2 (`8.67e-4` at `(408,575)` for `m<=500`). Q2 conclusion (need neighborhood analyticity) stands. `ERRATUM` example. |
| E7 | U(1) cube "two nondegenerate saddles"; Hessian determinant convention. | They are nondegenerate local **minima**; `3/16` eliminated chart vs `1/32` intrinsic both consistent in stated charts. Clarify terminology. |
| E8 | Public `research/BOREL_CANCELLATION.md` still quotes `224`/`-5008/pi`/`10016`/`258`/`2504`/`-3756` as current; line 14 overbroad "real-saddle sector t=2 branch absent/cancels"; finite-sum `(C2)` and missing `(B0)`. | `ERRATA.md` already carries correction; add inline supersession note, narrow scope to classified real channels (`{0,pi}`, abelian flux, constant-link real after Gram repair, 2D U(1) lifts), and apply Q1-Q3/neighborhood `(C2*)`. Integrator owns public edit. |
| E9 | `research/BOREL_WORLDSHEET.md` stale placeholder wording "pending report final report". | Low-priority wording cleanup. |

No other mathematical error found in corrected finite-support arithmetic, constrained-Bessel formulas, U(1) cube set, real constant-link classification, 2D U(1) rational-action proof, or flux exact-2 exclusion.

---

## 5. Explicit OPEN items

1. Legal-torus `L>=8`: complex or non-`{0,pi}` real critical value at `A_C=2`; constant-link complex classification `f=2/L^4`; complex `A_C=-2L^4` and non-flat `A_C=0` witnesses are numerical only.
2. Atypical values at infinity at `a=2` (affine toy `f=2+x+x^2y` shows finite critical values alone insufficient); Borel zeros/poles; nonlinear H2 convolution/accumulation at 2 under `(C2*)` neighborhood analyticity.
3. Zero-mode/log separation `(B0)`; pure-power Borel undefined before separation; residual `4n_k/log beta_k ~ 2^k/log k` cannot decay like `2^{-k}` without exact cancellation.
4. Uniform Stokes/all-chaos/all-`f`/large-cube hypotheses `(B1)-(B4)`; consumer mismatch M1-M7; bounded-beta stress proves no fixed-rate exponential Borel remainder covers full box.
5. Full-spin-sum tail signs/non-termwise cancellation; all finite-support signs negative through cost 16, but formal log weight grows as `-beta^{3/2}/sqrt(2 pi}`.
6. Toy residuals: `P=3..6` bulk exclusion numerical; complex-saddle toy uncertified; complex `A_C=0` witness needs exact certificate; Debye cutoff asymptotic not fully rigorous; constant-link complex scan non-exhaustive.
7. External: no external proof/estimate for any item above (verified survey).

---

## 6. External credit (verified survey; no bearing on `t=2`)

- Clay Mathematics Institute Yang-Mills page ("Unsolved"); KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25).
- OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit, no mass gap).
- L. Alpoge and E. Sussman, `https://github.com/ethanwsussman/Yang--Mills--LLM-experiment` (no licence file; cite only, do not copy; SU(2), subsequential, one observable, no gap).
- Shoal `https://shoal.club/shoal/yang-mills-mass-gap`, issues #8 (V-2) and #11 (V-5).
- Adjacent/conditional external work (not 4D input): Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0) + Hexagon `2611.00321v2`,`2611.00369v2` (CC-BY-4.0); Francescato Hexagon `2612.00919v3`,`2612.03348v2` (CC-BY-4.0); Aronow-Lopatto Hexagon `2610.00512v1`; Misumi arXiv:2612.00849; Piazza-Shen arXiv:2610.35286; Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Grover arXiv:2611.07400; OpenAI Haldane gap; rStation AI preprints (no explicit licence; cite only); Smith Zenodo 24094979; One Cube Hexagon `2610.00341v7`; v4 six-author Preprints 202611.1282.v4; da Silva Jr Zenodo 25508176 (MIT); Maloney Zenodo 24628312 (CC-BY-4.0); Remondiere Zenodo 24287758 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Yi Yu Zenodo 25530047 (no licence; cite only); bharathsrivats `fisher-lorentz-formalization` (Apache-2.0); ColinBundschu `mass-gap` (Apache-2.0); Armstrong informalization/informalise (Apache-2.0 / CC-BY-4.0); Cohen "One phase or many?"; AIdevsmartdata `yang-mills-lean-statement` (Apache-2.0). All external full-claim flood items are not evidence.

**Bottom line:** Opening 36 remains OPEN on actual 4D SU(2) Wilson/H2. This referee audit certifies exact finite-support/Borel and toy algebra, repairs the listed errata, and confirms no external input closes the legal-torus `a=2` complex-saddle gap. No a breakthrough/Clay claim is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
