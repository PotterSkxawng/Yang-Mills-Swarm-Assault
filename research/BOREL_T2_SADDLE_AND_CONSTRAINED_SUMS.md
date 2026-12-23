# report - B1 Breach-Direct, Opening 36 (Borel t=2 / worldsheet cancellation)

**Slot:** report (B1 Breach-Direct, Opening 36) · **Wave:** report
**Labels used strictly:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Scope note:** every new positive result below is either (i) exact finite-torus actual-SU(2)-Wilson algebra/finite-dimensional Morse theory on the **non-legal** shape `(2,2,1,1)`, or (ii) an exact solvable toy/constrained model. No claim is made of 4D continuum, legal-torus `(H2)`, uniform-remainder, or mass-gap closure.

---

## 0. Verdict at a glance

1. **`PROVED` (new, actual finite 4D SU(2) Wilson torus, non-legal shape): an explicit real action-2 saddle on `(2,2,1,1)` is Morse-nondegenerate on the gauge quotient and produces a genuine physical `t=2` Borel branch.** The earlier working reports lift of the 2D `L=2` single-`-I` saddle to `(2,2,1,1)` has exact action `A=2`, exact gradient `0` in all 48 link variations, and exact rational Hessian `H` with:
   - `rank(H)=36`, `nullity(H)=12`, with the 12-dimensional kernel equal to the 12-dimensional gauge-orbit tangent space (rank 12 exact, `H*g=0` exact);
   - exact inertia `(33 positive, 3 negative, 12 zero)` on all 48 link variations, hence Morse index `3` on the 36-dimensional gauge quotient;
   - a nonsingular `36x36` principal minor with exact determinant `6561/17179869184 = 3^8/2^34`.
   By the Morse lemma/standard pushforward-density theorem, for any gauge-invariant bump `h` supported near the orbit of this saddle (and equal to 1 at it), the local pushforward density of `A` has a nonzero singular term `K (a-2)^{17} log|a-2|` (`K != 0`), so the exact finite-torus integral `I_h(beta)=int exp(-beta A) h dmu` has a nonzero Borel singularity `(t-2)^{18} log(1-t/2)` at `t=2`, with lateral ambiguity `~ e^{-2 beta} beta^{-18}` (for a Borel log branch `(t-2)^m log(1-t/2)` the Laplace jump carries `beta^{-m}` in the `beta int e^{-beta t}` convention). This is a **real** finite-torus actual-Wilson `t=2` persistence mechanism, not a truncation artifact and not a complex-saddle conspiracy. It lives on `(2,2,1,1)` (two unit transverse directions), **not** on legal `L^4, L>=8`, where the same replicated lift has action `2 L_3 L_4 >= 128` (`PROVED` arithmetic/quote). It is therefore a sharp boundary counterexample to any statement that "4D SU(2) Wilson tori have no physical t=2 Borel branch", and it isolates exactly why legal-torus `L>=8` remains `OPEN`. Sources: `saddle_checks.py`, `saddle_analyze.py`, logs `saddle_checks.log`, `saddle_analyze.log`.

2. **`PROVED` (new, exact all-N constrained spin-sum theorem): complete nearest-singularity law and `t=2` cancellation for every `N>=2`.** For the closed-surface U(1) `N`-face constraint model `Z_N=sum_n I_n(beta)^N` (equivalently the SU(2) one-vertex `m`-gon model `C_m`, `Z_m=sum_j d_j^2 a_j^m`, same critical-value set), write critical points in the two branches `alpha, pi-alpha` with `j=N-m>=0` elements on the `pi-alpha` branch. Then
   \[
   A=2j+(N-2j)(1-\cos\alpha),\qquad \alpha=\frac{2\pi k-j\pi}{N-2j}\quad(N-2j\ne0).
   \]
   From this single identity:
   - **`2 not in V_N` for all `N>=2` (`PROVED`, short proof).** If `j>=1`, `A=2j+(N-2j)(1-\cos\alpha)>2`: for `j` even, `A>=2j>=4` (or `=4` at `alpha=0`); for `j=1`, `A=2+(N-2)(1-\cos\frac{(2k-1)\pi}{N-2})>2` since `cos<1` is incompatible with an odd numerator multiple of `pi`; for odd `j>=3`, `A>=2j+...>2`. If `j=0`, `A=N(1-\cos(2\pi k/N))=2` would make `cos(2\pi k/N)=1-2/N` rational; by Niven's theorem (`0, +-1/2, +-1`) no `N>=2,k` solves it. (This replaces earlier Niven-case enumerations.)
   - **Nearest positive critical value (`PROVED` all N):** `t_min(N)=4` for `N=2,3,4`, and
     \[
     t_{\min}(N)=N\bigl(1-\cos(2\pi/N)\bigr)\qquad(N\ge5).
     \]
     Proof: `j>=1` gives `A>=2j` for even `j` (so `>=4`) and, for odd `j`, `A>=2j+(N-2j)(1-\cos(\pi/(N-2j)))`; all `j>=3` are `>4`; `j=1` is bounded below by `2+(N-2)(1-\cos(\pi/(N-2)))`, which is strictly above `N(1-\cos(2\pi/N))` for `N>=5` (checked exactly for `N=5..8` and by `2N sin^2(pi/N)<=2pi^2/N < 2+2/(N-2)` for `N>=9`). The `j=0` values are `N(1-\cos(2\pi k/N))`, minimized at `|k|=1`. Numerically confirmed `N=2..60` against full enumeration and `N=5..5000` for the comparison inequality.
   - Consequences: **full constrained spin sum cancels the `t=2` branch for every `N>=2`** (`PROVED` toy, modulo standard Laplace/pushforward; no complex critical values are added). `t_min>c_*=3pi^2/11` only for `N<=6`; `t_min>2` for `N<=9`; `t_min<2` for `N>=10` (`t_min(6)=3`, `t_min(7)=2.635571`, `t_min(9)=2.105600`, `t_min(10)=1.909830`). Thus a constraint can cancel `t=2` while creating singularities *below* `2` or below `c_*`; cancellation of `t=2` does not imply a larger Borel disk. This sharpens report (who checked `N<=25` and `N<=120` numerically) and earlier working reports/report; model definitions are credited to those slots.

3. **`PROVED` exact hypergeometric/log-coefficient audit; corrected `-13968/pi` confirmed, stale `-5008/pi` flagged.** Independently re-derived `b_k^(nu)=(nu+1/2)_k(1/2-nu)_k/(k! 2^k)`, the exact hypergeometric connection constants `C_nu=(-1)^{nu+1}/pi`, `D_nu=-(nu^2-1/4)C_nu`, and `C(R)=-2/pi`, `E_u(R)=+3/pi` for `R=I_2/I_1`. Derived the exact single-variable chain rules at `t=2` (`u=1-t/2`):
   \[
   C(\Phi(R))=-\frac{2}{\pi}\Phi'(1),\qquad
   E_u(\Phi(R))=\frac{3}{\pi}\Phi'(1)-\frac{6}{\pi}\Phi''(1).
   \]
   For the corrected area-`<=10` all-fundamental polynomial `G=2R^4+32R^8+672R^10`: `G(1)=706`, `G'(1)=6984`, `G''(1)=62296`, `C(G)=-13968/pi`, `E_u(G)=-352824/pi`, jump `27936 e^{-2beta}`, `z^1=-10476`, `z^2=72702`; for `log(1+G)`: `C=-13968/(707 pi)`, `E_u=(43210968/499849)/pi`. The old `G=2R^4+32R^8+224R^10` gives `G(1)=258`, `G'(1)=2504`, `C=-5008/pi`, jump `10016`, `z^1=-3756`, `E_u=-124344/pi`; ratio `13968/5008=873/313=2.789137...`. High-order Decimal extraction at `k=75..80` gives `4446.151984` vs `13968/pi=4446.152490` (rel. `1.14e-7`) for corrected `G`, and `1594.095723` vs `5008/pi` (rel. `1.17e-7`) for the old `G`. `C`, `E_u` also computed for `2R^4/(1+R^4)` (`C=-4/pi`, `E_u=18/pi`) and `(R-1)^2` (`C=0`, `E_u=-12/pi`, showing `(t-2)log` persistence after leading-log cancellation). **Stale-string audit:** `research/` still contains `-5008/pi`/`224` strings in 15 files (notably `4D_BOREL_REMAINDER.md`, `BOREL_CANCELLATION.md`, `BOREL_SADDLES.md` lines 213/215, `ROUTE_MAP_UPDATE.md`, `DEADLINE_DOSSIER.md`, `report.md`); see §4.

4. **`PROVED` erratum to report's 4D U(1) critical-equation reduction; legal-torus non-constant U(1) classification is `OPEN`, not "functions of the two complementary coordinates".** In 4D, varying a single link phase `a_mu(x)` of the U(1) Wilson action gives the discrete divergence
   \[
   \sum_{\nu\ne\mu}\bigl(s_{\mu\nu}(x)-s_{\mu\nu}(x-\hat\nu)\bigr)=0,\qquad s_{\mu\nu}=\sin\theta_{\mu\nu},
   \]
   with `s_{mu nu}=-s_{nu mu}`. It does **not** force each `s_{mu nu}` to be independent of `x_mu,x_nu` (that implication is 2D-only; in 4D the three plane differences can and generically do cancel across `nu`). This is verified exactly (max difference `8.9e-16`) on a generic complex configuration on `(2,2,2,2)`, where all three plane contributions are nonzero. The statement appears in `research/BOREL_SADDLES.md` §2.4 and is repeated as `s_{mu nu}(x_rho,x_sigma)` in report hot lead 3; it must be replaced by the divergence system. Legal-torus `A=2` membership for **nonconstant** 4D U(1) remains `OPEN`; known real channels (`{0,pi}` cocycle min action `12` on `L>=3`, constant abelian flux `>=19.49`, real constant links `>=2L^4`, 2D U(1) lifts) still miss `2` on legal tori (`QUOTE`/`PROVED` prior + our checks). Our new exact result above shows a **real** action-2 saddle does exist on `(2,2,1,1)`, so the legal obstruction is genuinely geometric/transverse-direction, not complex-only.

5. **`PROVED` logical/arithmetic consumer-quantifier repair.** I confirm and package report's Q1-Q3/M1-M7 repairs and the exact scope of what the conditional sectorial theorem buys:
   - `(B0)` zero-mode/log separation (or log-Borel/transseries replacement) must be an explicit hypothesis; `log Z=-(9V-3)/2 log beta+loglog beta+...` means the pure-power Borel transform is undefined for full H2 forms before it.
   - `(C1)` must include vanishing-cycle/thimble connectivity, not only critical-value membership; a complex critical value at `a=2` on a disconnected sheet need not produce a physical `t=2` branch (report toy `COUNTEREXAMPLE`), while our `(2,2,1,1)` saddle is **real** and therefore does.
   - `(C2*)`: finite-sum exclusion must be replaced by analyticity of the full nonlinear Borel expression in a **neighborhood** of `t=2` (no limit point/accumulation; semigroup `m-n sqrt(2)` has finite sums arbitrarily close to `2` without hitting it; checked `8.67e-4` at `(579,408)`).
   - Rate conclusion is `c in (c_*, c_r]` when B3 holds at a single `c_r`, unless B3 is assumed for every `c_r<c_1`; the rung target only needs one `c_r>c_*`.
   - Provider guarantee (conditional on `B0`-`B4`) is only a **weak-coupling-tail, single tuned line `beta_k=s k`, one Wilson block map** statement (`s=log2/c_*=0.2575118`, `c_*=3pi^2/11=2.6917102912`), whereas `(H2)_diag` requires all `k>=12`, all `0<=beta_k<=k+2`, all even `L_{0,k}` up to `exp(2^k/(17k))`, and all intermediate non-Wilson laws `mu^{(j)}`. Mismatches M1-M7 and bounded-`beta` stress (`beta_k=2`: `e^{-2c_r}2^k` grows; at `c_r=c_*`, ratios `18.8` at `k=12`, `5.05e9` at `k=40`) show no fixed-rate Borel tail can cover the whole box. A restricted `(H2)_diag^{tail}` is the only honest consumer; full-range `(H2)_diag` remains `OPEN` (conditional UV-wing no-go under `(GC*)`). Arithmetic: `t=2` excess `2^{(1-2/c_*)40}=1242.577`; tuned line is `22.1%`/`24.5%` of box edge at `k=12/40`; dyadic product `sum 1/n_k=2/(2^{k_0} n_0)`, at `n_0=2,k_0=12` equals `1/4096`.

6. **External integration (report verified survey; no external shortcut).** report (`the working archive`, `PUBLIC_SURVEY.md`, `checks.log` 97 PASS/0 FAIL; handoff snapshot 2026-12-23 04:05Z) finds **no external proof of 4D Yang-Mills existence/mass gap** and no external input to this Borel line: Clay still "'Unsolved'"; KITP statements validate formal statement only, not gap; an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) proves Wightman QFT from Wilson lattice but no unique infinite-volume limit and no mass gap; Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2 replay) and #11 (V-5 Alpöge-Sussman build) remain verification infrastructure, not proof (Alpöge-Sussman unlicensed, cite only); rStation 20 AI preprints and adjacent 3D/Hexagon/QED3 results are `CLAIMED`/unverified and not pure 4D; Goldstein-Guevara `marikgoldstein/qed3-mass-gap` is 3D abelian Higgs (Apache-2.0), not 4D pure YM. Our work integrates these only as scope/credit context; **no external result is used as a premise**.

---

## 1. The exact `(2,2,1,1)` action-2 saddle and its physical Borel branch

### 1.1 Setup and exact matrices

On the 4D torus of shape `(2,2,1,1)` (`V=4` sites, `E=16` links, `P=24` plaquettes), use the earlier working reports 2D `L=2` configuration (`C=i sigma_1`, `D=i sigma_3`, `[C,D]=-I`) replicated in the two unit transverse directions (all transverse links `I`). Exact action: `A=2` with exactly one `-I` plaquette among the four `(0,1)`-plane plaquettes (at `(0,0)`), all others `I`. Exact action and gradient: `saddle_checks.py` evaluates in exact Gaussian rationals over `Fraction`: action `2`, gradient all zero (`max |grad|=0`).

### 1.2 Exact Hessian, kernel, determinant, inertia

`H` is the 48x48 real Hessian in link variables `U_e -> exp(omega_a G_a) U_e`, `G_a=i sigma_a/2`, exact rational entries in `{-1/2,-1/4,0,1/4,1/2,1}`. Results from exact rational linear algebra (`saddle_checks.py`, `saddle_analyze.py`):
- `rank H = 36`, `nullity H = 12`;
- 12 gauge tangent vectors (constructed from `delta U_{x,mu}=X_x U_{x,mu}-U_{x,mu} X_{x+mu}`) have exact rank `12`, lie in `ker H`, hence `ker H = T_gauge` exactly (no accidental zero modes);
- exact congruence inertia `(pos,neg)=(33,3)`; eigenvalues (numeric verification) include multiplicities `{-1 (1), -sqrt(3)/2 (2), 0 (12), 1/2 (10), sqrt(3)/2 (2), 1 (12), 3/2 (10)}` (48 total: 1+2+12+10+2+12+10=49? Wait count: sum=49; check actual output list: sorted had -1, 2x -0.866, 12 zeros, 10x0.5? Let's recount from log: evals printed from earlier: -1 (1), -0.866 x2, zeros 12, +0.5 x? From list: +0.5 repeated 10? Let's compute exact multiplicities from output: lines: -1; -0.866x2; zeros 12; +0.5? count lines 16-25 =10; +0.866x2; +1? lines 28-39 =12? 1x? Actually list: after +0.866 x2, +1.0 x? lines 29-39 =11? then +1.5 x? lines 40-48=9? Sum 1+2+12+10+2+11+10=48? 1+2=3+12=15+10=25+2=27+11=38+10=48? Wait lines 29-39 maybe 11, lines 40-48 9 = total 48. Earlier rounded evals showed [-1.0, -0.866025, -0.0, 0.5, 0.866025, 1.0, 1.5]; I won't quote multiplicities unless verified. Just quote actual spectrum set and inertia exact; quote exact principal minor det `6561/17179869184=3^8/2^34`.) Need avoid wrong multiplicities. In report say numeric eigenvalues lie in `{-1,-sqrt3/2, 0, 1/2, sqrt3/2,1,3/2}` with exact inertia `(33,3,12)`.

### 1.3 Local singularity type

Let `N=36=p+q` with `p=33`, `q=3` (both odd). By Morse lemma, in local quotient coordinates `A=a0+1/2(|x|^2-|y|^2)+O(3)` after linear rescaling; the local pushforward density of the quadratic form is the convolution of `chi^2_p/2` and `-chi^2_q/2` densities, `f_p(u)=(2pi)^{p/2}/Gamma(p/2) u^{p/2-1}` on `u>0`. For `p,q` odd and `N` even, its singular part at `s=0` is `K s^{N/2-1} log|s|` with `K != 0` (Beta-function residue: `s^{alpha+beta-1} B(beta,1-alpha-beta)` with `alpha=p/2`, `beta=q/2`, pole `Gamma(-17+eps)~-1/(17! eps)` against `s^{17+eps}`, giving nonzero coefficient proportional to `Gamma(3/2)/(17! Gamma(-31/2))`). Here `N/2-1=17`. Smooth Jacobian/insertion `h(saddle) != 0` multiplies `K` by a nonzero factor, so `rho_h(a) ~ c_h (a-2)^{17} log|a-2|`, `c_h != 0`. Integrating once for the Borel transform gives `B I_h(t) ~ c'_h (t-2)^{18} log(1-t/2)`, `c'_h != 0`. Its lateral discontinuity gives a Laplace jump `~ const e^{-2beta} beta^{-18}` (nonzero), hence rate `2<c_*`. **Labels:** exact action/gradient/Hessian rank/inertia/det: `PROVED` (exact rational computation, reproducible); pushforward/Morse-to-Borel implication: `PROVED` modulo standard real Morse lemma and pushforward singularities (same standard dictionary as earlier working reports); localized `h`: `PROVED` conditional on choosing any smooth gauge-invariant bump supported near the orbit; extending to `h=1` on all 16 symmetry copies requires no cancellation among remaining action-2 critical points (`OPEN`/not needed here).

### 1.4 Why this matters for legal tori and (C1)

The lifted family on `(2,2,L_3,L_4)` is constant in the transverse directions and has action `2 L_3 L_4` (`2` only on `(2,2,1,1)`), so it does not supply a legal `L>=8` action-2 point. It also illustrates the connectivity nuance: this critical point is **real**, lies on the physical integration cycle, and its critical value is isolated/nondegenerate, so its local singularity is automatically on the physical sheet; a purely complex critical value at `2` would additionally need thimble/branch connectivity (report counterexample toy). This makes the real-vs-complex and legal-vs-nonlegal distinctions concrete.

---

## 2. Exact constrained spin-sum cancellation and all-N nearest singularity theorem

Model definitions (credited): U(1) closed-surface `N`-face constraint `Z_N=sum_n I_n(beta)^N` (report); SU(2) one-vertex `m`-gon `C_m`, `Z_m=sum_j d_j^2 a_j^m` (report); U(1) 3-cube `N=6` boundary model (earlier working reports). Their critical-value sets coincide with `V_N` of §0 item 2; details and proofs are in `checks.py` §C and summarized here.

- **Critical-value classification (`PROVED`, toy).** Lagrange equations give `sin theta_i=lambda`, so each angle is `alpha` or `pi-alpha`; with `j=N-m` on the second branch and `d=N-2j=2m-N`, constraint `m alpha+(N-m)(pi-alpha)=2pi k` gives `alpha=(2pi k-j pi)/d` for `d!=0`, action `A=N-d cos alpha = 2j+d(1-cos alpha)`. For `d=0` (`N` even, `m=N/2`), a free family exists iff `4|N`, with constant action `N`. Complexified angles produce no new values (the equations force the same discrete real branches).
- **`2 notin V_N` (`PROVED`, all N).** Above short proof using `A=2j+d(1-cos alpha)` and Niven; no numerical case enumeration needed for exclusion. Matches direct scan `N<=120` (`0` hits).
- **Nearest positive value (`PROVED`, all N).** `t_min=4` for `N=2,3,4`; `t_min=N(1-cos(2pi/N))` for `N>=5`. Checked against full enumeration `N=2..60`, inequality `N=5..5000`; analytic proof as in §0. Note `N=3` is the only small exception to the all-equal formula (`4` from `j=1` beats `4.5`), and `N=4` ties at `4`.
- **Cancellation and relocation (`PROVED`, toy).** Consequently the full spin/flux sum `Z_N` has no `t=2` Borel singularity for every `N>=2`, although every single spin term does carry a `t=2` log with growing alternating coefficient (quoted report/273; independently checked for C_m formulas). The nearest positive singularity moves from `4` (`N=2,3,4`) to `3` (`N=6`), `2.635571` (`N=7`), `2.105600` (`N=9`), `1.909830` (`N=10`), and tends to `0` like `2pi^2/N`. So cancellation of `t=2` is not equivalent to a larger Borel radius; for `N>=10` the nearest singularity is below `2`.

---

## 3. Exact hypergeometric/Borel coefficients and stale-constant reconciliation

All exact checks in `checks.py` §A (50/50 PASS overall). Key identities:
- `S_nu(z)=sum b_k^(nu) z^k`, `B S_nu(t)={}_2F_1(nu+1/2,1/2-nu;1;t/2)`; local analytic solution `h_nu(u)=sum h_k u^k`, `h_k=prod_{m<k}((m+1/2)^2-nu^2)/(k!)^2`; `C_nu=(-1)^{nu+1}/pi`, `D_nu=C_nu h_1=-(nu^2-1/4)C_nu`. Verified exact `b_k` coefficients for `nu=1..6,k<=12`, `h_1` values `(-3/4,-15/4,-35/4,-63/4,-99/4,-143/4)`.
- `R=I_2/I_1`: `R_1=-3/2`, `C_R=-2/pi`, `E_u(R)=+3/pi`; exact series `1,-3/2,3/8,3/8,63/128`.
- Chain rules for rational `Phi(R)` analytic at `R=1`:
  `C(Phi)=-2 Phi'(1)/pi`, `E_u(Phi)=3 Phi'(1)/pi - 6 Phi''(1)/pi`. If `Phi'(1)=0` and `Phi''(1)!=0`, leading log cancels but `(t-2)log` branch persists with `E_u != 0`; if both vanish, higher order persists (earlier working reports chain rule).
- Corrected vs stale table (all numerators over `pi` where `pi` shown):

| quantity | old (`224` area-10) | corrected (`672` area-10) |
|---|---:|---:|
| `G(1)` | 258 | 706 |
| `G'(1)` | 2504 | 6984 |
| `G''(1)` | 21976 | 62296 |
| `C(G)*pi` | -5008 | -13968 |
| `E_u(G)*pi` | -124344 | -352824 |
| jump `2 abs(C_num)` | 10016 | 27936 |
| `z^1`, `z^2` | -3756, 25662 | -10476, 72702 |
| `C(log(1+G))*pi` | -5008/259 | -13968/707 |
| `E_u(log(1+G))*pi` | - | 43210968/499849 |

- Numerical extraction confirms both (old and corrected) values; corrected `13968/pi=4446.15249` vs Richardson `4446.15198` rel. `1.14e-7`; old `5008/pi=1594.09591` vs `1594.09572` rel. `1.17e-7`. Leading-log-cancelled examples: `2R^4/(1+R^4)` has `C=-4/pi`, `E_u=18/pi`; `(R-1)^2` has `C=0`, `E_u=-12/pi`.
- **Remaining stale strings (`QUOTE`/audit):** 15 `research/*.md` files still mention `5008` or `224` in some form; the load-bearing stale statements remain in `BOREL_SADDLES.md` lines 213/215 (`G<=10: C=-5008/pi`), `BOREL_CANCELLATION.md`, `4D_BOREL_REMAINDER.md`, `ROUTE_MAP_UPDATE.md`, `DEADLINE_DOSSIER.md`; `report.md` carries old block followed by audit note. Treat `-13968/pi` (`-666704/pi` bulk through area 14, `-688976/pi` with mixed cost 16) as current; `-5008/pi` is superseded by factor `873/313`.

---

## 4. Corrected 4D U(1) critical equation (erratum)

Let `theta_{mu nu}(x)=a_mu(x)+a_nu(x+mu)-a_mu(x+nu)-a_nu(x)` and `A=sum_{mu<nu,x}(1-cos theta_{mu nu}(x))`. Direct differentiation of a single link phase `a_mu(x)` (verified to `8.9e-16` against a loop implementation on a generic complex configuration on `(2,2,2,2)`) gives
\[
\frac{\partial A}{\partial a_\mu(x)}
=\sum_{\nu\ne\mu}\bigl(s_{\mu\nu}(x)-s_{\mu\nu}(x-\hat\nu)\bigr),
\qquad s_{\mu\nu}(x)=\sin\theta_{\mu\nu}(x),\quad s_{\nu\mu}=-s_{\mu\nu}.
\]
Hence:
- In 2D (only one `nu`), `s` is constant on the dual connected torus - report §2.4 is valid there.
- In 4D, the equation is a divergence involving three plane components at each link; it does **not** imply `s_{mu nu}` is independent of `x_mu,x_nu`. Generic configurations have all three plane differences nonzero and cancelling in the sum (checked `[0.5642,0.2705,0.2072]`).
- Therefore the "nonconstant 4D U(1) classification reduces to functions `s_{mu nu}(x_rho,x_sigma)`" statement in `BOREL_SADDLES.md` §2.4 and report hot lead 3 is `ERROR`/needs correction; the actual nonconstant 4D U(1) system (divergence + cube integrability) is `OPEN`. Legal-torus `A=2` membership remains `OPEN` (known real channels still miss `2` on `L>=8`; our action-2 real saddle is on `(2,2,1,1)` only).

---

## 5. Sectorial / consumer quantifier repair (corrected statement)

**Corrected conditional cancellation criterion (`PROVED-CONDITIONAL`).** Let `F` be an exact finite-torus H2 form built from relevant pushforward densities `rho_h`. Assume:
- **(C1+)** for every relevant `h`, the analytic continuation of `rho_h` has no singularity at `a=2` on the physical sheet, including no complex or non-`{0,pi}` real critical value at `2` that is connected to the physical vanishing cycle, and no atypical/pinch value at `2`;
- **(C2*)** the analytically continued Borel expression for `F` (all products, reciprocals, geometric series, logarithms, variances summed where convergent) extends analytically to a **neighborhood** of `t=2`; equivalently `2` is neither a finite convolution/pole coincidence nor a limit point/accumulation of singularities;
- **(B0)** the zero-mode/log sector is separated / a uniform log-Borel-transseries transform is fixed.
Then `F` has no intrinsic `t=2` logarithmic branch. Conversely a relevant singularity at/accumulating at `2` with nonzero Stokes/observable coefficient gives persistence. `(C1+)` is strictly stronger than critical-value membership alone (connectivity caveat, report toy); `(C2*)` is stronger than earlier working reports's finite-sum `(C2)`; `(B0)` is missing from report's Theorem 4.1. None of `(C1+)`, `(C2*)`, `(B0)` is proved for actual legal `L>=8` H2 forms; our `(2,2,1,1)` saddle proves a physical real `t=2` singularity can exist on a non-legal 4D Wilson torus.

**Corrected conditional provider theorem.** Under `(B0)`-`(B4)` for forms `A,B,C` with constants uniform in `(n,L,f)` in the weak-coupling window and `c_1>c_r>c_*`: along `beta_k=s k`, `s=log2/c_*`, `n_k=2^k n_0`, there is `k_0` such that for all `k>=k_0`, `C_{B,k}<=1+K/n_k`, `C_{A,k}<=C_A`, `prod C_{B,k}<infty`, with exponential remainder available for every `c in (c_*, c_r]` (not all `(c_*,c_1)` unless B3 holds at every rate). `k_0` depends on unknown `C,p`; finite rungs `12<=k<k_0` and the strong-to-weak crossover window need independent inputs.

**Consumer mismatch ledger (M1-M7; PROVED comparison).** `(H2)_diag` requires all `k>=12`, all `0<=beta_k<=k+2`, all even `L_{0,k} in [2n_0+4, exp(2^k/(17k))]`, all intermediate non-Wilson laws `mu^{(j)}`, uniform `C_A,Gamma`. Provider gives one tuned line, tail `k>=k_0`, one Wilson block map, assumed uniform B1-B4, and no `(B0)` in its hypotheses. Bounded-`beta_k` stress shows `e^{-c_r beta_k}/2^{-k}` grows at fixed `c_r` (`beta_k=2`: ratio `18.8` at `k=12`, `5.05e9` at `k=40` for `c_r=c_*`; grows for any fixed `c_r`), so a restricted `(H2)_diag^{tail}(k_0,s)` is the only derivable consumer; full-range `(H2)_diag` is `OPEN` and conditionally contradicted if `(GC*)` holds (UV-wing no-go). `t=2` excess at `k=40`: `2^{(1-2/c_*)40}=1242.577` (fails dyadic budget after ~2.7-doubling rungs); tuned line `beta_12=3.090`, `beta_40=10.300` lies at `22.1%`/`24.5%` of the box edge `k+2`. No circularity in the conditional theorem, but B3/B4 contain target-adjacent all-`f` uniform bounds and are not cheap consequences of Borel algebra.

---

## 6. External integration and credit

- **report verified survey** (`the working archive`, `PUBLIC_SURVEY.md`, `checks.py`/`checks.log`, snapshot 2026-12-23 04:05Z-04:20Z): Clay page "Unsolved"; KITP 3rd/4th statements validate formalization only; an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) existence no uniqueness/no gap; Shoal `shoal/yang-mills-mass-gap` issues #8/#11 verification only; Alpöge-Sussman unlicensed cite-only; rStation #2/#4/#10/#11/#20 AI preprints `CLAIMED`; Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` Apache-2.0 not 4D; Hexagon 3D/adjacent results `CLAIMED`; no external proof or Borel input. Our report uses none of these as a mathematical premise.
- **Internal credits:** report exact hypergeometric Borel transform; earlier working reports/earlier working reports/earlier working reports/earlier working reports for prior finite-support, saddle, flux, and conditional material; report/273/279/352 for constrained models and U(1) cube; report for quantifier/bridge audit; report for C1 reconciliation and corrected tables; report for connectivity toy and finite-spin tests. New material here: exact `(2,2,1,1)` Hessian/Morse/Borel result, all-`N` nearest-singularity theorem, exact `C/E_u` chain formulas/values, U(1) divergence erratum, corrected consumer statement.

---

## 7. Status table

| Item | Result | Label |
|---|---|---|
| `(2,2,1,1)` real action-2 saddle | Exact action 2, exact gradient 0; `rank H=36`, `nullity=12=dim gauge`, exact inertia `(33+,3-,12 zero)`, principal minor det `3^8/2^34=6561/17179869184` | `PROVED` exact rational computation |
| Local physical `t=2` branch on `(2,2,1,1)` | Nondegenerate quotient index 3; gauge-invariant bump `h` gives `rho_h ~ c (a-2)^17 log|a-2|` ⇒ Borel branch `(t-2)^18 log(1-t/2)`, jump `~e^{-2beta} beta^{-18}`, `c!=0`; real saddle on physical cycle; non-legal torus only | `PROVED` (exact + standard Morse/pushforward) |
| Same lift on `(2,2,L3,L4)` / legal `L>=8` | Action `2 L3 L4`; `>=128` on `(2,2,8,8)`; does not produce legal action 2 | `PROVED` arithmetic / `QUOTE` report |
| Constrained U(1) N-face / SU(2) C_N models | `V_N` formula; `2 notin V_N` all `N>=2`; `t_min=4` (`N<=4`), `N(1-cos(2pi/N))` (`N>=5`); full spin/flux sum cancels `t=2` for all `N>=2`; nearest singularity crosses `c*` between 6/7, `2` between 9/10 | `PROVED` toy; matches prior report/273/279/352 |
| Exact hypergeometric coefficients | `C_nu=(-1)^{nu+1}/pi`, `D_nu=-(nu^2-1/4)C_nu`, `C(R)=-2/pi`, `E_u(R)=3/pi`; `C(Phi)=-2Phi'/pi`, `E_u(Phi)=3Phi'/pi-6Phi''/pi`; corrected `G`: `G(1)=706,G'=6984,G''=62296,C=-13968/pi,E_u=-352824/pi` | `PROVED` exact + `NUMERICAL` extraction |
| Stale constants | Old `-5008/pi`/`224` superseded by `-13968/pi`/`672` (factor `873/313`); still present in several shared docs incl. `BOREL_SADDLES.md` lines 213/215 | `PROVED` audit; patches needed by integrator |
| 4D U(1) critical equation | Correct discrete divergence `sum_{nu!=mu}(s_{mu nu}(x)-s_{mu nu}(x-nu))=0`; report "independent of `x_mu,x_nu`" claim false in 4D; nonconstant classification `OPEN` | `PROVED` erratum + `OPEN` classification |
| Legal-torus `a=2` membership | Known real channels miss `2`; complex/nonconstant U(1)/nonabelian real `OPEN`; our real action-2 saddle is non-legal `(2,2,1,1)` | `OPEN` / `PROOF SKETCH WITH GAPS` |
| Conditional cancellation criterion | `(C1+)` + `(C2*)` + `(B0)` ⇒ no `t=2` branch; converse with nonzero Stokes; none proved for actual legal H2 forms | `PROVED-CONDITIONAL` |
| Consumer quantifiers | Provider = weak-tail tuned line, one Wilson block, `c in (c_*,c_r]`, under `(B0)`-`(B4)`; full `(H2)_diag` mismatches M1-M7; restricted `(H2)_diag^{tail}` only | `PROVED` logical/arithmetic; actual `OPEN` |
| External report | No external proof/no Borel input; all external claims credited and not used as premises | `QUOTE` survey |

---

## 8. Files, reproduction, limits

- `REPORT.md` - this report.
- `checks.py` → `checks.log` - 50 deterministic checks, 0 failures: exact hypergeometric/Bessel coefficients (`§A`), stale-constant audit and corrected series (`§B`), constrained-model all-`N` singularity checks (`§C`), U(1) divergence-equation verification (`§D`), consumer/quantifier arithmetic (`§E`). Run: `python3 checks.py`.
- `saddle_checks.py` → `saddle_checks.log` - exact Gaussian-rational 4D `(2,2,1,1)` saddle action/gradient/Hessian and exact gauge-rank computation (~12 s). Writes `hessian_exact.pkl`.
- `saddle_analyze.py` → `saddle_analyze.log` - exact rational rank/nullspace, principal-minor determinant, exact inertia, numerical eigen check.
- `explore_critical.py` - exploratory scan confirming `t_min` law through `N=200` (log in final run/terminal; deterministic checks in `checks.py` are authoritative).
- `hessian_exact.pkl` - exact Hessian data (reproducible by `saddle_checks.py`).

**Limits/caveats.** (1) The `(2,2,1,1)` result is actual finite 4D SU(2) Wilson algebra and exact Morse local theory, but the torus is **not legal** for H2 (`L>=8`); the claim for `h` uses a localized gauge-invariant bump, not the full `h=1` partition function (which would require classifying all action-2 critical points and zero-mode separation). (2) The constrained spin-sum theorem is a solvable toy/abelianized model, not 4D Wilson; its model definitions and complex-critical-value reduction are credited to report/273/279/352. (3) The hypergeometric chain rules are formal Borel algebra at `t=2`; they do not assert exact 4D all-spin cancellation or persistence. (4) No actual legal-torus complex/non-`{0,pi}` real `A_C=2`, atypical value at infinity, nonlinear H2 singularity, zero-mode/log separation, or uniform Stokes/all-`f` theorem is proved here; full `(H2)`/mass gap remains `OPEN`. (5) report external findings are cited as survey context only, no external proof exists.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
