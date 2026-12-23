# Exact `I1`/`I2` channel power margin `sigma=max(7-w,7-d)`, subtraction frontier, Ward/F3 and scalar reconstruction chain

**Labels (strict):** `QUOTE` = source text with locator; `PROVED` = complete elementary argument or exact finite algebra checked here; `PROVED-CONDITIONAL` = proved from explicitly named unproved/source inputs; `NUMERICAL` = finite sample arithmetic; `COUNTEREXAMPLE` = explicit finite/abstract model or kinematic identity against a proposed implication (not the actual Wilson theory unless stated); `OPEN`.

---

## 0. Scope and bottom line

1. **No actual 4D SU(2) Wilson theorem is proved or refuted here.** All exact results are finite rational algebra, source locators, or conditional reductions; `(I1)`, `(I2)`, `E` (Hypothesis `hyp:terminal`), the residual OPE/coincident subtraction and the mass gap remain `OPEN`.
2. **Exact power-margin law (`PROVED`; 1,872 exact rational cases).** For a residual `R_nu` of weighted order `w` and channel dimension `d_C`, with `s_j=aL^j=L^{j-N}`, `a=L^{-N}`, the raw pairing after removing the insertion factor is exactly
   ```
   R(w,d) = a^{w-7} sum_j s_j^{d-w} = a^{-sigma} Phi(w,d),   sigma = max(7-w, 7-d_C) = 7 - min(w,d_C),
   ```
   with `Phi = (1-a^{w-d})/(1-L^{d-w}) in [1, 1/(1-L^{d-w}))` if `d<w`, `Phi = N = log(1/a)/log L` if `d=w` (critical logarithm), and `Phi = (1-a^{d-w})/(L^{d-w}-1) in (0, 1/(L^{d-w}-1))` if `d>w`.
3. **Sharp subtraction frontier (`PROVED`).** After exact subtraction of all `d_C < d_min`, the worst remaining margin is `max(7-w, 7-d_min)`. For `w >= 6`:
   - `d_min <= 5`: `sigma >= 2` (`d_C=5` critical `sigma=2`, no margin; `d_C=4` gives `sigma=3`; `d_C=0` would give `sigma=7` if not killed by connectedness).
   - `d_min = 6` (exact `d_C <= 5` subtraction): **`sigma = 1` for every `w >= 6`** (worst channel `d_C=6`).
   - `d_min = 7` (if `d_C=6` also vanishes or becomes removable): **`sigma = 0` for every `w >= 7`**.
   Thus exact `d_C<=5` subtraction is the load-bearing input for `sigma<2`; parity `w>=7` removes only the critical `d_C=6` logarithm.
4. **Unified Taylor-order rule and first-order weight-6 term (`PROVED`; 5,616 cases).** For a term with bare coefficient `beta_N a^2`, Taylor order `m` in `chi` (extra factor `L^{m(j+1-N)}=(L s_j)^m`), weighted order `w`, the per-shell raw contribution is `(L s_j)^m s_j^{d_C-w}`, giving **`sigma_A(m;w,d)=max(0, w-m-d)`**. The actual first-order weight-6 term (`m=1,w=6`) has **`sigma_A = max(0, 5-d_C)`**: `d_C=5` logarithmic `sigma=0`, `d_C=4` gives `sigma=1`, `d_C=3` gives `sigma=2`, and all `d_C>=5` are harmless. Order-zero `R_nu` weight `w` is recovered by `raw_B = a^{w-7} raw_A(0,w,d)`, giving `sigma=max(7-w,7-d)`.
5. **Exponential vs polynomial weight losses (`PROVED` algebra; exact checks).**
   - Polynomial weight floor `w >= c s_j^kappa` (`kappa>=0`): worst `d_C=6` raw total `sum_j s_j^{-1-kappa} = a^{-1-kappa} G_N(L^{-(1+kappa)})`, `sigma=1+kappa`; `(IB_eta)`/`(FT1)` survives iff **`kappa<1`** (window `eta in (0,1-kappa]`). `kappa=1` is critical: lattice total `a^2 raw = G_N(L^{-2})=O(1)` (no `a` decay; logs shift only); `kappa>1` grows like `a^{1-kappa}`. Log floors `(log(1/s_j))^{-K}` are harmless at power level.
   - Exponential-in-cutoff floor `w >= c e^{-c'/s_j}` is catastrophic: unweighted bound gains `e^{c'/s_j}`, worse than every polynomial `a^{-K}` (`c'/a - K log(1/a) -> +infty`).
   - Exponential **separation decay** `e^{-delta d/s_k}` in `(I1)`/averaged UVL is helpful and needed: joining-scale terms `L^{n(d_A+d_B+8)} e^{-delta L^n/2}` converge geometrically. Replacing it by a polynomial separation loss `(d/s_k)^{-M}` converges iff **`M > d_A+d_B+8`** (`M>16` at `d_A=d_B=4`; `M=16` critical, `M<16` diverges).
   - Averaged UVL + tower alone gives only the tautological atom-mass weight `w^*=nu_j(A)` (`C=1`, `0` a.e. on non-atomic receiving laws), no uniform/polynomial floor: finite Model B (`Z=B u (Z\\B)`, `P(B)=q`, `h=2eps/q` on half the fine fibre) has `nu|h|=eps`, `E[h|V_j]=eps/q` on `B`, `w_Z eps/q -> infinity`; a floor `a^kappa` is defeated by `q=a^{2kappa}/(2C)`.

---

## 1. Exact channel tables (`PROVED` algebra)

Order-zero residual `R_nu` margin `sigma=max(7-w,7-d_C)` (`log` = critical `d_C=w`; negative `sigma` means raw decays):
| `w` \\ `d_C` | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| 6 | 7 | 6 | 5 | 4 | 3 | 2 | 1 log | 1 | 1 | 1 | 1 |
| 7 | 7 | 6 | 5 | 4 | 3 | 2 | **1** | 0 log | 0 | 0 | 0 |
| 8 | 7 | 6 | 5 | 4 | 3 | 2 | 1 | 0 | -1 log | -1 | -1 |

Subtraction frontier (worst `sigma` after removing `d_C < d_min`):
| subtraction | `d_min` | `w=6` | `w=7` | `w=8` |
|---|---:|---:|---:|---:|
| none | 0 | 7 | 7 | 7 |
| `d_C <= 4` | 5 | 2 | 2 | 2 |
| `d_C <= 5` (Smith's low parts `K_j`) | 6 | 1 | 1 | 1 |
| `d_C <= 6` (not proved) | 7 | 1 | 0 | 0 |

First-order weight-6 term (`m=1,w=6`, extra factor `L^{j+1-N}=L s_j`):
| `d_C` | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `sigma_A(1;6,d)` | 5 | 4 | 3 | 2 | 1 | **0 log** | 0 | 0 | 0 |

Exact constants: `(w=7,d=6)` raw `a^{-1} L(1-a)/(L-1)` with factor in `[1, L/(L-1))`; `(w=6,d=6)` raw `a^{-1} N = a^{-1} log(1/a)/log L`; `(w=7,d=5)` raw `a^{-2}(1-a^2)/(1-L^{-2})`; `(w=7,d=4)` raw `a^{-3}(1-a^3)/(1-L^{-3})`.

---

## 2. Ward/F3 and scalar reconstruction chain (`QUOTE`/`PROVED-CONDITIONAL`)

| Statement | Exact hypotheses | Conclusions | Uses `E`? | Locator |
|---|---|---|---|---|
| `s07:prop:FT` | `(SD)`, `(LF)`, `h>=h_F`, **`(IB)` = `(I2)`** | `(FT1)`,`(FT2)` | No | `sec07.tex:2098-2109` |
| `s07:thm:ward` | `thm:local-fields(ii)` + **`(I2)`** | `T=xA+y delta D+z delta S` symmetric dim-4 frame tensor; Ward identity on every **scalar-sector** probe; conservation; canonical normalization; `T!=0` | **No** | `sec07.tex:2690-2737` |
| `F3` (`s08:F3`) | `thm:ward(1)` (`local-fields(ii)+(I2)`) | `T` symmetric in frame span; Ward `(W_{K,Q})` on scalar lists with `B_4`-equivariant `K`, `K|_{so(4)}` annihilates scalars, preserves `V19`, `Q=0` | **No** | `sec08.tex` F1-F5 preamble, F3 |
| `F4` scalar-sector gap | **`E` = Hypothesis `hyp:terminal`**, dictionary contains `S=O_s` | `||e^{-tH}(1-P_Omega)|| <= e^{-mt}` on scalar closure `H_0` | **Yes (only here)** | `sec08.tex:967-976`; `sec09.tex:834-840, 905-946` |
| Clustering / `(AN)` on scalar lists | `E` via `F4`, `F1-F3`, `s08:rem:singleT` | `|S_{k+n}(tau_z g otimes f)-S_k S_n| <= C e^{-m|z|/2}`; `(AN)` on scalar lists | Yes (`F4`) | `sec08.tex` `thm:euclidean(iv)` proof, `rem:singleT` |
| `s08:annulus` | translation invariance + `(W_{K,Q})` + `(AN)` | twisted identity `S_n((L_X-K^{(n)}(X))f)=0` on `C_c^infty(E_n\\Delta_n)` | indirectly | `sec08.tex` Thm `s08:annulus`, `s08:density` |
| scalar `E1` (`thm:euclidean(ii)`, `s10:os-axioms(E1)`) | `E` + `I2` (through `F3`) + local-fields framework; scalar `D_0`, tests `S_{n,ne}` | `S_n(tau_y(R cdot f))=S_n(f)` for all `R in O(4)` | **Yes** (`E+I2`) | `sec08.tex:981-997, 1096-1105`; `sec10.tex:194-198` |
| nonscalar `E1` (`thm:euclidean(iii)`) | above + **extra** `(SD)` for two frame insertions + scalar spectators; Ward `(W_{K,Q})` and `(AN)` on lists of one frame insertion + copies of `S`; full-frame also `N=0` and all-list extension | invertible `Ghat` on `V19` commuting `D(B_4)`; covariance for one normalized frame + scalars | Yes | `sec08.tex:998-1014` |
| reconstruction `s10:reconstruction-thm` | `E` + `(SD),(LF),(FT),(CAL)` (hence `I2`) + `E0',E2,E3` | Wightman QFT on `H_0`, scalar `D_0`; unique translation-invariant vacuum; analytic continuations; equal-time restriction away from spatial coincidences | **Yes** (`E+I2`) | `sec10.tex:446-471`; `sec01.tex` usage table |
| sharp-time fields / contacts | not proved; sufficient extra: equal-time extension across spatial coincidences + time-restriction/domain estimate | `S_2=sum_mu partial_mu^2 delta^4` has no sharp-time restriction (`PROVED` no-go) | - | `sec10.tex:560-583` |

**Key answers.** (i) `F3` needs **no `E`**: it is `thm:ward(1)` from `local-fields(ii)+(I2)`; `E` enters `sec08` only through `F4`. (ii) `E+I2` gives **scalar** `E1`: `F3` + `annulus` (using `(AN)` from scalar-sector clustering under `E`) → twisted identity → `K=0=dD` on scalars → `s08:spin-form` → `SO(4)` covariance → with `B_4`/translations `O(4)` covariance. (iii) `E+I2` does **not** give nonscalar `E1` without the extra two-frame/Ward/`(AN)` hypotheses. (iv) `(I2)` alone does not give reconstruction (`E` is independent and open); `E` alone does not give `F3`/scalar `E1` (a `B_4`-not-`O(4)` reflection-positive Gaussian generalized free field with gap and all-direction clustering fails `E1`). (v) No circularity in `(H-I1-ext)+(H-OPE-ext) => (IB) => (FT1) => (FT) => Ward/F3 => scalar E1 => reconstruction` provided both open hypotheses are kept separate; `(I1)` is used only for the OPE part of `thm:main(c)` and `(I2)` only through `(FT)` into `thm:main(d)`.

**Missing inputs (all `OPEN`):** `(H-I1-ext)` pointwise joining-scale local norm for extended dictionary containing `W_7=a^{-7}R_nu` and lower partners (or density/operator-representative lower bound); `(H-OPE-ext)(i)` remainder `g(r)^n r^{-11}`; `(ii)` coefficient singularity `r^{d_C-11}`; `(iii)` exact coincident subtraction of all `d_C<=5` channels (including `d_C=0` or its connectedness vanishing); `(IB)`/`(I2)`; `E=Hypothesis hyp:terminal`; nonscalar extra `(SD)`/Ward/`(AN)`; sharp-time extension.

**Minor erratum (non-load-bearing):** report `research/I1I2_OPE.md` §3.2 proof for `d_C>=8` prints `a^2 sum_j s_j^p = (1-a^p)/(L^p-1)`; the exact identity is `a^2 sum_j s_j^p = a^2(1-a^p)/(L^p-1)`. The subsequent bound `<= 1/(L^p-1)` and conclusion `O(beta_N a^2 (log)^Q)` are unaffected (the corrected form appears in report).

---

## 3. External statement fidelity (credit; no transfer)

- **OpenAI October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0): committee assessment says Wightman QFT from Wilson lattice for every compact simple `G`, **not unique infinite volume and no mass gap**; its formal OPE/Ward/reconstruction live in its own construction/dictionary and do not prove Smith's `(I1)`, `(I2)`, `E`, `F3` or scalar `E1`. OpenAI November 15 informal package (`OpenAI-informal-20261115`) covers the three November constructions; unchanged since Nov 25.
- **Shoal** `shoal/yang-mills-mass-gap` issues #8 (V-2 isolated rerun) and #11 (V-5 Alpöge-Sussman build, 12,589 modules, standard axioms, no mass gap) both closed; no new decisive public result (report survey snapshot 2026-12-23).
- **Cohen, "One phase or many?"** (Nov 27, 2026): Lean-checked equivalences inside OpenAI hierarchy (one phase ↔ clustering limit ↔ unique heat-invariant vector ↔ character space ≤1 point); does not settle uniqueness and does not discharge any Smith input.
- **humanise-yang-mills** `hairer/humanise-yang-mills` (CC-BY-4.0), PR #339: `YangMills.JointExistence` from a scalar generalized free field; free-field control, not a discharge of interacting `(I1)/(I2)/E`.
- **Alpöge-Sussman** `ethanwsussman/Yang--Mills--LLM-experiment` (license **None**, cite only; no files copied): SU(2) only, subsequential, one observable.
- Adjacent lower-dimensional/numerical results (Goldstein-Guevara `marikgoldstein/qed3-mass-gap` Apache-2.0, 3D abelian Higgs; Francescato 3D SU(2) Wilson Hexagon 2612.00919v3/2612.03348v2; Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; rStation AI preprints; `arhancanli/yang-mills-mass-gap` WIP threshold 0.058; Yi Yu Zenodo 25530047) are comparators only; none is 4D pure Yang-Mills or supplies the missing inputs. Citing external OPE/Ward/reconstruction as discharging Smith's inputs is a red flag.

---

## 4. Top three concrete attacks

1. **Decide the `d_C=6` channel and try exact subtraction through `d_C=6`.** Compute `B_4`/`SO(4)`-equivariant coefficient maps from the residual `R_nu` components (high `C_nu`: amplitude order ≥3, weighted order ≥7; lattice divergence `-2 sum_alpha D^-_alpha hat J_{alpha nu}`: amplitude order 2, weighted order ≥7) and frame fields (dim 4) into `fiveV_6`. If all vanish or are absorbable into a total-difference/low-telescope identity, `d_min=7` and `sigma=0` for `w>=7` (raw `O((log)^Q)`), a strict one-power improvement; if a nonzero witness exists, `sigma=1` is sharp and Smith's `d_C=6` worst case is verified. Kill test: explicit nonzero `B_4`-equivariant map at `d_C=6` (or proof no total-difference representation exists).
2. **Construct or refute a consumer-useful density/weight floor for `(I1')_varpi`.** Seek a lower density bound on bad receiving states giving `w >= c s_j^kappa` with `kappa<1` (or log loss) from Smith's one-step chart law / small-field cavity estimates; such a floor yields `sigma=1+kappa<2`, `(IB_eta)` for `eta in (0,1-kappa]`, and the conditional Ward/stress chain. Kill test: an explicit Wilson-allowed persistent-component spike, or degeneration faster than any polynomial (`e^{-c'/s_j}` fails every polynomial margin per §0.5).
3. **Close or obstruct the nonscalar `E1` gate; audit scalar reconstruction for hidden hypotheses.** Determine whether `(SD)` for two frame insertions + scalar spectators, the Ward identity on lists of one frame insertion + copies of `S`, and `(AN)` on those lists follow from existing `s07:prop:SD`/averaged UVL/FT2, or construct a finite-dimensional `B_4`-equivariant obstruction to the `V19` contact `K` on one-frame lists. If proved, `E+I2` upgrades from scalar `E1` to frame `E1` (`thm:euclidean(iii)`), leaving `N=0`/all-lists and sharp-time open; if obstructed, record the exact extra hypothesis/obstruction. Keep report no-go checks (`E0'+E2+E3+...` do not imply `E1`; `S_2` has no sharp-time restriction) in scope.

---

## 5. Reproducibility

- Companion script `margin_checks.py` (pure Python 3 stdlib, self-contained, no external files): **13 passed / 0 failed**, covering the exact channel identity over 1,872 `(L,N,w,d)` cases, the worst-channel frontier, Rule A over 5,616 cases (`sigma_A=max(0,w-m-d)`), the first-order weight-6 table, exact polynomial-weight-loss sums (`kappa=0,1/4,...,3/2` at `L=16`), and the separation-loss threshold `M>16`.
- All claims are finite exact rational algebra or quoted/verified source locators; no actual 4D SU(2) Wilson theorem is proved or refuted.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
