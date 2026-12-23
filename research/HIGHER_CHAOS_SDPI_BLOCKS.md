# Higher-chaos SDPI exact blocks in product-Gaussian and reflection-positive testbeds

**Scope and labels.** This note gives exact finite-dimensional results for two non-Wilson testbeds: (i) the 1D product-Gaussian block-averaging model (`M=2L` iid `N(0,1)` sites, blocks `{2y,2y+1}`, `b=2`, fine cube `n'=2n`, coarse cube `n`, `a=L/n`), and (ii) the 1D Ising block-product channel (reflection-positive, non-Gaussian). Labels `PROVED`, `COUNTEREXAMPLE`, `NUMERICAL`, `CONJECTURE`, `OPEN` are used strictly. **No actual 4D SU(2) Wilson `(H2)` or mass-gap statement is proved or refuted here.** External context is from the report external survey (`[internal archive]`, `external_research/HANDOFF.md`): Shoal issues #8/#11, OpenAI October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0), Alpoge-Sussman (cite-only), Cohen one-phase hierarchy; none enters the finite theorems below.

## 1. Exact mode-resolved product-Hermite blocks (`PROVED`)

On Wiener chaos `m`, decompose by coarse occupation sectors `ms=(m_0,...,m_{L-1})`, `sum m_y=m`. With site occupations `k_y in {0,...,m_y}` on block `y` and
\[
P_{ms}(k)=\prod_y \binom{m_y}{k_y}2^{-m_y},\qquad
t_0(k)=\frac{C(k)}{M},\qquad t_B(ms)=\frac{B(ms)}{L},
\]
where `C(k)` is the number of length-`n'` fine cubes meeting the occupied fine sites and `B(ms)` is the number of length-`n` coarse cubes meeting `supp(ms)`, the coarse space `H_c` of every sector is one-dimensional in the Wick occupation basis. Hence `T_B` is rank-one and `T_0` is diagonal with values `t_0(k)`. Writing `E[.]` for expectation under `P_{ms}`:

\[
\beta_0(ms)=\frac{t_B}{\mathbb E[t_0]},\qquad
\kappa(ms)=1-\frac1{\mathbb E[t_0]\,\mathbb E[1/t_0]},\qquad
\beta(ms)=t_B\,\mathbb E[1/t_0]=\frac{\beta_0(ms)}{1-\kappa(ms)},
\]
\[
\delta^2(ms)=\frac{t_B}{a}\operatorname{Var}(1/t_0),\qquad
\ell(ms)=\frac{a}{t_B}\operatorname{Var}(t_0),\qquad
\varepsilon_D(ms)=1-\frac{\mathbb E[t_0]}{t_B}=1-\frac1{\beta_0(ms)},
\]
\[
\alpha(ms)=\frac1{a\,\lambda_*(ms)},\qquad
\sum_{t}\frac{P(t)}{t-\lambda_*(ms)}=0,\quad \lambda_*(ms)\text{ smallest root}.
\]
All are `PROVED` finite identities (the first four were known in sector form in report; the compressed `kappa`, `beta_0`, `alpha` secular formula and rank-one decomposition are added here). They reproduce the certified exact rationals `15/14, 1/100, 1/16, 1/48` at `L=4,n=2` and the `L=8,n=2` product anchors `29/28, 23/22, 299/280` (`PROVED`, exact `Fraction` verification in `product_blocks.py`).

## 2. First chaos trivial; sharp chaos-2 leakage (`PROVED` for `m=2`)

- Every chaos-1 sector has `kappa=beta_0-1=beta-1=delta^2=eps_D=ell=0` (`PROVED`: one occupied site gives deterministic `C=2n`). All SDPI defects start at chaos 2.
- Two chaos-2 quanta in the **same block**: `C in {2n,2n+1}` with probabilities `(1/2,1/2)`, so `kappa=1/(16n^2+8n+1)`.
- Two chaos-2 quanta in **distinct blocks** at cyclic block gap `d`: the four splits give site separations `delta in {2d-1,2d,2d+1}`. For `1<=d<=n-1` (`n>=2`) all `C=2n+delta<=2n`, so
  \[
  \kappa_{\rm gap}(n,d)=\frac{1}{8(n+d)^2-1},\qquad
  \boxed{\ \max_{m=2}\kappa=\frac{1}{8(n+1)^2-1}=\frac{1}{8n^2+16n+7}\ }
  \]
  attained at adjacent blocks `d=1`, with `beta= [8(n+1)^2-1]/[8(n+1)^2-2]`. For `d>=n` plateau configurations give strictly smaller values. (`n=1` is an explicit discrete exception: `1/65` at adjacent gap.) Verified exact for `n=2..8` and all gaps: `n=2:1/71, n=3:1/127, n=4:1/199, n=5:1/287, n=6:1/391, n=7:1/511, n=8:1/647`.

**All-chaos conjecture (`CONJECTURE`; finite exact evidence).** Exhaustive exact `Fraction` scans `L=4,5,6,8` (`n=2`) through `m=6,5,5,5` and `L=6,n=3` through `m=4` give cumulative maxima attained at `m=2` adjacent blocks: `max kappa=1/71` (`n=2`, all four L) and `1/127` (`n=3`), while `beta,eps_D` continue to peak at degree `ceil(L/n)` (confirming report). We conjecture
\[
\sup_{m,L,ms}\kappa(ms)=\frac{1}{8(n+1)^2-1}\quad(n\ge2),
\]
i.e. sharp product-class leakage scale `n^2 kappa -> 1/8`, controlled by chaos 2. The `m=2` case is `PROVED`; the all-`m` upper bound is `OPEN`.

Selected exact sector table (`L=8,n=2,n'=4,a=4`; ratio `delta^2/[alpha beta kappa/(1-kappa)]`):
| sector `ms` | m | `kappa` | `beta` | `delta^2` | `ell` | `alpha` | ratio |
|---|---:|---:|---:|---:|---:|---:|---:|
| `(2,0,0,0,0,0,0,0)` | 2 | `1/81` | 9/10 | `1/100` | 1/64 | `8/9` | 1.000000 |
| `(1,1,0,0,0,0,0,0)` | 2 | `1/71` | 71/70 | 73/7350 | 1/48 | 0.7557303… | 0.906998 |
| `(1,0,1,0,0,0,0,0)` | 2 | `3/899` | 29/28 | 3/1568 | 3/512 | `16/29` | 1.000000 |
| `(2,2,0,0,0,0,0,0)` | 4 | `11/1131` | 261/280 | 1/160 | 1/64 | 0.7860767… | 0.868476 |
| `(4,1,0,0,0,0,0,0)` | 5 | `209/27089` | 263/280 | 559/117600 | 79/6144 | 0.7934808… | 0.820263 |

## 3. Compressed SDPI bounds: sharpness and a counterexample

For `T=[[A,C],[C*,D]]` on `H_c⊕H_v`, `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `beta_0=lambda_max(B_c,A)`, the general Hilbert-space bounds `beta<=beta_0/(1-kappa)` and `delta^2<=alpha beta kappa/(1-kappa)` hold (report Lemma 2). In rank-one product-Gaussian sectors the first is an **exact identity** (`PROVED`). For the second:

- If `t_0` takes at most two values `a<b` with probabilities `p,1-p`, the secular root is `lambda_*=pb+(1-p)a` and `delta^2=alpha(ms) beta kappa/(1-kappa)` **exactly** (`PROVED` rational algebra; verified in all two-level sectors).
- On 3+-level sectors the ratio is `<1` (selected values above; random rational 3-6-level tests show no violation and no equality at 1).
- The simplified inequality `delta^2 <= alpha beta kappa` **without** `1/(1-kappa)` is **false** (`COUNTEREXAMPLE`, exact): `L=4,n=2` sector `(0,1,0,1)` has `alpha=8/15, beta=15/14, kappa=1/225, delta^2=1/392`, while `alpha beta kappa=4/1575` and `1/392-4/1575=1/88200>0`; with the `1/(1-kappa)` factor equality holds.

Thus the compressed Schur factor `1/(1-kappa)` is necessary but the corrected compressed bounds are consistent/sharp in the product class; no counterexample to the report criterion `(B1)+(B2)+fixed alpha margin` was found. Actual Wilson `(B1),(B2)` remain `OPEN`.

## 4. Non-Gaussian reflection-positive leakage

For the 1D Ising block-product channel (`sigma_i in {+1,-1}`, weight `exp(beta sum sigma_i sigma_{i+1})`, coarse `c_j=sigma_{2j}sigma_{2j+1}`; ferromagnetic, reflection-positive, non-Gaussian) on `M=8,L=4,n=2,n'=4` (full fine `L^2` dimension 256, double precision; SDPI_H2 testbed):
| `beta` | `alpha` | `beta_SDPI` | `beta0` | `kappa` | `L*` | `eps_D` | `ell` | ratio |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.00 | 1.000000 | 1.000000 | 1.000000 | 0 | 0 | 0 | 0 | 0.5207 |
| 0.10 | 1.058587 | 1.000058 | 1.000050 | 7.78e-6 | 1.3e-5 | 0.000050 | 1.3e-5 | 0.5640 |
| 0.25 | 1.192541 | 1.002277 | 1.001874 | 4.07e-4 | 6.23e-4 | 0.001871 | 6.23e-4 | 0.5630 |
| 0.50 | 1.670895 | 1.031148 | 1.023509 | 8.55e-3 | 0.011666 | 0.022969 | 0.011823 | 0.4350 |
| 0.75 | 2.945460 | 1.101612 | 1.073334 | 3.65e-2 | 0.046715 | 0.068324 | 0.048648 | 0.2467 |
| 1.00 | 6.398656 | 1.174643 | 1.123104 | 7.15e-2 | 0.088203 | 0.109611 | 0.093089 | 0.1132 |

Here `beta=0` is iid `Z_2` Haar with exact zero leakage (consistent with the product-Haar theorem of report); every `beta>0` gives strictly positive `kappa`. The compressed Schur bound `beta<=beta0/(1-kappa)` holds strictly (slack ~3% at `beta=1`) and the Gram/compressed ratio is `<1`, so this non-Gaussian RP model satisfies compressed bounds without saturating them. This torus is outside the legal window `L>=2n+4=8`; legal-window scaling is `OPEN`.

**Exact rational non-Gaussian witness (`PROVED`).** For the rational Ising model `M=6,L=3,n=2,n'=4`, `beta=ln2/2` (weights `2^{E/2}`), exact `Fraction` computation of the 64-dimensional fine Hilbert space and 56-dimensional vertical form yields for an explicit coarse test vector
\[
\kappa\ \ge\ \frac{368409743819069544513}{1263552391033660387009}=0.2915666548\ldots>0.
\]
This is an exact rational certificate of positive compressed leakage in a non-Gaussian reflection-positive model (small outside-legal torus; not Wilson).

## 5. Status and reproducibility

`PROVED`: all product-Gaussian sector identities; chaos-1 triviality; the `m=2` classification and exact `kappa` formulas; two-level compressed equality; exact rational non-Gaussian RP `kappa>0` witness. `CONJECTURE`: all-chaos product-Gaussian `sup kappa=1/[8(n+1)^2-1]` (exact finite-range verified). `COUNTEREXAMPLE`: `delta^2<=alpha beta kappa` without `1/(1-kappa)`. `NUMERICAL`: M=8 Ising full-space table. `OPEN`: all-m product-Gaussian `kappa` upper bound; legal-window reflection-positive non-Gaussian scaling; actual 4D SU(2) Wilson `(H2)`/mass gap.

Pure-stdlib reproducible scripts in this slot: `product_blocks.py` (exact `Fraction` sector tables/scans; ~20 s), `block_criterion.py` (two-level equality, counterexample, random checks), `ising_leak.py` (M=8 Ising full space; uses read-only copies of report `sdpi_ising.py`/`sdpi_lib.py`), `ising_exact_m6.py` (exact rational Ising witness). Logs: `product_blocks.log`, `block_criterion.log`, `ising_leak.log`, `ising_exact_m6.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
