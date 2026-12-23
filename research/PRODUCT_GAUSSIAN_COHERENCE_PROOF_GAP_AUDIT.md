# Product-Gaussian coherence proof-gap audit: cross-A Gram, corrected finite values, and transport consequences

**Scope / labels:** `PROVED`, `PROOF SKETCH WITH GAPS`, `COUNTEREXAMPLE`, `NUMERICAL`, `OPEN`; every actual 4D SU(2) Wilson target remains `OPEN`. All positive results below are exact finite-dimensional statements about the 4D product-Gaussian straight-path testbed, not actual Wilson.

## 0. Verdict

1. **The advertised "A-seam orthogonality" proof of `R_coh(g) <= n'^3` (`C=1`) is false as written.** For a fixed coarse Hermite multi-index `alpha`, the block vectors `W_{A,sigma}` with **different overlapping cut sets `A != A'`** are not orthogonal. The exact identity is
   \[
   \langle W_{A,\sigma},W_{A',\sigma'}\rangle
   =\alpha!\,\Big[L_{A\cup A'}\,\mathbf 1_{\{\sigma=\sigma'\text{ on }A\cap A'\}}-L_A L_{A'}\Big],
   \qquad L_A:=\prod_{e\in A}2^{-m_e}.
   \]
   For `alpha=(1,1)`, `A={e}`, `A'={e,f}` this gives **`1/8`** when the signs agree on `e` and **`-1/8`** when they disagree, never `0`. This is a `COUNTEREXAMPLE` to the lemma used in the report Opening-13 sign-Gram reports (and repeated in the report hostile syntheses claiming `C=1` restored). report's earlier warning was correct; the later "C=1 restored" adjudication missed the cross-`A` inner product.

2. **Status of the product-Gaussian constant:** the valid range is
   \[
   1\le C_*^{\rm prod.Gauss}:=\sup_{n',g}\frac{R_{\rm coh}(g)}{n'^3}\le 2.
   \]
   The lower bound `>=1` is `PROVED` exactly by adjacent collinear two-edge products (`R_coh=n'^3`); the upper bound `<=2` is `PROVED` by the independent monomial-support Cauchy-Schwarz argument (`2n'^3` cut anchors per coarse path). The sharper value `C_*=1` remains `PROOF SKETCH WITH GAPS`/`OPEN`: the published sign-Gram proof does not establish it. The refuted constants `C=2` (claimed sharp) and `C=10/9` remain refuted. No counterexample to the inequality `R_coh<=n'^3` itself was found.

3. **Finite multi-edge values in prior referee tables omitted the cross-`A` terms and are wrong except when the cross term vanishes identically (`m_1=m_2=1`).** Example: for an aligned transverse pair with `g=He_2(c_e)He_2(c_f)`, the exact values of `R_coh/n'^3` at `n'=4,6,8` are **`55/111, 92/189, 143/282`**, not `13/37, 20/63, 95/282`. The no-cross values are reproduced exactly by deleting the cross term, confirming the source of the error. The asymptotic limits `(2^{m_1+m_2}-2)/(2^{m_1+m_2}-1)` survive because cross terms are lower order in `n'`.

4. **Consumer consequence:** using only the `PROVED` upper bound `C=2`, the conditional coherence-to-SDPI transport is `kappa <= alpha_D C/n' = alpha_D/n_{j-1}` (with `n'=2n_{j-1}`), a factor 2 weaker than the unproved `C=1` headline `alpha_D/(2n_{j-1})`. Weighted coherence/fibre-factor equivalences and the nonlocal reflection-positive common-mode `Theta(n'^4)` counterexample are unaffected. Actual-Wilson `R_coh<=C n'^3` remains `OPEN`.

## 1. Exact Gram theorem (`PROVED`)

Per coarse path `e`, let `phi_{e,0},phi_{e,1}` be iid standard normals,
`c_e=(phi_0+phi_1)/sqrt(2)`, `d_e=(phi_1-phi_0)/sqrt(2)`, and `u_{e,\pm}=(c_e\pm d_e)/sqrt(2)` (the two exterior half-link variables). For a finite coarse multi-index `alpha=(m_e)_{e\in S}` put `He_alpha(c)=\prod_e He_{m_e}(c_e)`, `lambda_e=2^{-m_e/2}`, `L_A=\prod_{e\in A}\lambda_e^2=\prod_{e\in A}2^{-m_e}`.

For a cube anchor `x` whose cut set among `S` is `A` with sign vector `sigma` (and no edge of `S` has both halves inside), exterior conditional expectation gives
\[
F_x:=P'_x He_\alpha(c)
 =\Big(\prod_{e\in A}\lambda_e He_{m_e}(u_{e,\sigma_e})\Big)\prod_{f\in S\setminus A}He_{m_f}(c_f),
\qquad QF_x=L_A\,He_\alpha(c),
\]
and `W_{A,sigma}:=w_x(He_alpha)=P F_x=F_x-L_A He_alpha(c)`. Since `F_x` factorizes over edges, and the one-edge Hermite inner products are
\[
\langle He_m(c),He_m(u_\pm)\rangle=\lambda_e\,m!,\quad
\langle He_m(u_\pm),He_m(u_{\pm'})\rangle=\delta_{\pm,\pm'}\,m!,\quad
\|He_m(c)\|^2=m!,
\]
a factor-by-factor expansion gives the exact Gram identity
\[
\boxed{\ \langle W_{A,\sigma},W_{A',\sigma'}\rangle
=\alpha!\Big[L_{A\cup A'}\,\delta_{\sigma|_{A\cap A'},\,\sigma'|_{A\cap A'}}-L_A L_{A'}\Big].\ }
\]
In particular:
- `A=A'`, same signs: `alpha!(L_A-L_A^2)`; opposite signs: `-alpha!L_A^2`;
- disjoint nonempty `A,A'`: `L_{A\cup A'}=L_A L_{A'}` and agreement is vacuous, so the entry is `0`;
- overlapping `A != A'`: generally **nonzero**; for `alpha=(1,1)`, `A={e}`, `A'={e,f}`, same sign on `e` gives `1/4-1/8=1/8`, opposite sign gives `-1/8`.

This proves the `COUNTEREXAMPLE` to `A`-seam orthogonality and explains why `alpha=(1,1)` transverse pair values can agree accidentally with no-cross computations: its cross coefficient is proportional to `1-L_e-L_f=1-1/2-1/2=0`.

## 2. Corrected aligned transverse pair theorem (`PROVED`)

Take two parallel coarse paths in the same longitudinal layer along one direction, separated by `d=2` fine sites (one coarse unit) in one transverse axis, with degrees `m_1,m_2`. On a legal no-wrap torus with cube side `n'=N`, exact anchor counting gives:
- shared cut cubes (sign pairs `++` and `--` only): `S=(N-2)N^2` each;
- single-edge-only cut cubes (`A={e}` or `A={f}`, both signs `+` and `-`): `P=2N^2` for each sign of each edge;
- no other contributing patterns.

Putting `L_e=2^{-m_1}`, `L_f=2^{-m_2}`, `L_{ef}=L_eL_f`, the Gram identity yields
\[
R_{\rm pair}(N)=\frac{2S^2(L_{ef}-2L_{ef}^2)+2P^2(L_e-2L_e^2)+2P^2(L_f-2L_f^2)+8PSL_{ef}(1-L_e-L_f)}
{2S(L_{ef}-L_{ef}^2)+2P\big[(L_e-L_e^2)+(L_f-L_f^2)\big]}.
\]
The cross term `8PSL_{ef}(1-L_e-L_f)` is exactly the term omitted in the prior referee computations. As `N->infinity` (`P/S -> 0`):
\[
R_{\rm pair}(N)/N^3\ \longrightarrow\ \frac{1-2L_{ef}}{1-L_{ef}}
=\frac{2^{m_1+m_2}-2}{2^{m_1+m_2}-1}.
\]
Exact full values versus the published no-cross values:

| `(m_1,m_2)` | `n'=4` full / no-cross | `n'=6` full / no-cross | `n'=8` full / no-cross | limit |
|---|---|---|---|---|
| `(1,1)` | `1/11` / `1/11` | `4/21` / `4/21` | `9/34` / `9/34` | `2/3` |
| `(2,2)` | `55/111` / `13/37` | `92/189` / `20/63` | `143/282` / `95/282` | `14/15` |
| `(1,2)` | `11/35` / `1/5` | `8/21` / `16/63` | `43/98` / `31/98` | `6/7` |
| `(3,3)` | `73/137` / `415/959` | `100/219` / `508/1533` | `951/2170` / `663/2170` | `62/63` |

All full values remain `<1`. The general limit `1+rho_1 rho_2` printed in one report construction is also wrong for unequal degrees (it gives `4/3` for `(1,2)` versus the correct `6/7`).

## 3. Other exact geometries, sharpness, and survival tests

Exact enumeration of all `16^4=65536` cube anchors at `n'=4` (pure stdlib) confirms the corrected Gram formula and gives:
- **Adjacent collinear pair** (two edges along the same axis separated by one coarse step): contributing cubes cut only `e` with one sign (`N^3=64` cubes) or only `f` with the opposite sign (`64`), disjoint cut sets; `R_coh/n'^3=1` exactly for all tested `(m_1,m_2)=(1,1),(2,2),(3,3)`. Hence `C_* >= 1` is `PROVED` and attained.
- **Perpendicular corner pair** sharing a base: counts are one sign-`64` single block per edge and one shared `++` block of `16`; cross terms are negative. `R_coh/n'^3=99/140` for `(1,1)` and `1487/1596` for `(2,2)` (approaches `1` from below for large degrees).
- **Opposite-face pair** (bases separated `n` coarse steps along the edge direction): cut slabs coincide with opposite signs and saturate `N^3=64` per pattern; `R_coh/n'^3=95/111` for `(2,2)` (below `1`, approaching `1` from below for high degrees).
- Single-edge Hermite modes reproduce `(2^m-2)/(2^m-1)uarr1` (for `m=1` exactly `0`).

A finite search over several thousand multi-edge configurations at `n'=4` found no value `>1`; the maximum `1` is attained by collinear adjacent pairs. This is `NUMERICAL` evidence only, not a proof of `C_*=1`.

## 4. Weighted coherence, seam offsets, common modes, and M2 transport

- **Common-mode counterexample (unaffected):** in the nonlocal reflection-positive block Gaussian with covariance `I+J/N`, the constant coarse mode has exact `R_coh=M*3(N-V)/(3N-V)`, giving `Theta(n'^4)` on fixed-aspect tori. This direct calculation does not use `A`-orthogonality and survives; it shows seam incidence + reflection positivity + bounded covariance cannot imply `O(n'^3)`.
- **Seam offsets:** the closed-link fixed-cube row sum `W_actual=64n'^3-216n'^2+248n'-97` and `R_w=4n'^3-18n'^2+28n'-15` remain exact; seam overlap row sums alone cannot replace the missing signed Gram control.
- **Weighted coherence/fibre factors:** `Lambda/lambda_max(D) <= kappa <= alpha_D Lambda` (`Lambda=||C^*A^{-1/2}||^2`) and the `(W)`/M2 equivalence up to `(alpha_D, lambda_max(D))` are independent of the error here. They remain conditional on the fibre margin.
- **Certified transport:** because the standalone proof of `C=1` is invalid, the certified product-Gaussian input for the coherence consumer is `C<=2`, giving `kappa <= alpha_D C/n' = alpha_D/n_{j-1}` (with `n'=2n_{j-1}`). If and only if a corrected proof of `R_coh<=n'^3` is supplied does the factor improve to `alpha_D/(2n_{j-1})`. Actual-Wilson `R_coh<=C n'^3`, uniform `alpha_D`, and the quoted M2/SDPI bridge remain `OPEN`.

## 5. Reproducibility, labels, credits

- `checks.py` (pure Python 3 stdlib, deterministic, reads no files) runs exact Gram, pair-formula, exact-anchor-enumeration, and single-edge checks: **57 PASS / 0 FAIL**, log `checks.log`. Run: `python3 checks.py`.
- Additional pure-stdlib scripts in the same working directory (probe/search) record the exploratory finite tests; none is used as a proof.
- Internal credits: prior report Opening-13 sign-Gram, pair, and referee/synthesis reports; report hostile warning; report external survey and report watch for status/credit lines (Clay unsolved; external packages lower-dimensional/conditional; no external 4D weak-coupling input). External credits (context only, no code copied): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October 2026 `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only, no unique limit/mass gap); Alpoge-Sussman (cite only, no licence); KITP statements 3/4; Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2, CC-BY-4.0); Francescato 3D SU(2) Hexagon 2612.00919v3/2612.03348v2 (CC-BY-4.0, unrefereed); Piazza-Shen arXiv:2610.35286 (2D); all external claims are context only.

**Final status:** `PROVED`: exact cross-`A` Gram formula, corrected aligned-pair formula, exact `C_* >=1` (collinear) and `C_* <=2` (monomial support), exact `n'=4` enumerations. `COUNTEREXAMPLE`: `A`-seam orthogonality and the corrected no-cross finite tables. `PROOF SKETCH WITH GAPS`/`OPEN`: product-Gaussian sharp `C_*=1`; `OPEN`: actual 4D SU(2) Wilson all-`g`/all-order coherence and all mass-gap route/II targets. Clay remains unsolved.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
