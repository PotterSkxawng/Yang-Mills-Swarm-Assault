# Flux/twist sector splitting: exact thresholds and 2D benchmarks

**Slot:** report (E2 Exploit-Bridge, Opening 5) · **Wave:** report · **Date:** 2026-12-23

**Labels used strictly:** `PROVED` = complete finite-dimensional / finite-lattice / finite-group statement under the displayed hypotheses; `PROVED-CONDITIONAL` = transfer under the named unproved hypothesis (sector-resolved convergence (P_sec) for actual Wilson); `QUOTE` = prior result cited, not re-proved; `NUMERICAL` = float evaluation of exact formulas; `COUNTEREXAMPLE` = explicit finite model in the stated class; `OPEN` = actual 4D SU(2) Wilson dynamics. **No claim below is a proof of 4D pure Yang-Mills existence, uniqueness, or mass gap; actual Wilson `B°`/`E`/(H1)/(H2)/(P) remain `OPEN`.**

---

## 0. Verdict at a glance

1. **Actual-Wilson status unchanged (`OPEN`).** Nothing here proves or refutes actual 4D SU(2) Wilson sector traces, twists, gaps, `(B°)`, `(B_tun)`, or Smith `E` at a principal box. The new content is exact finite-`N` algebra, sharp spectral/feasibility theorems, exact finite-group 2D benchmarks, an external convention audit, and a transferable bridge lemma set. No breakthrough claim is made is made.

2. **New exact master flux-vacuum-twist inequality (`PROVED` finite `N`; `PROVED-CONDITIONAL` continuum under (P_sec)).** On a principal box let `z = Z_0 - 1 >= 0` (neutral excited trace), `phi = sum_{e != 0} Z_e >= 0` (flux trace), `p_e = Z_e/Z`, and `r_k = Tr(C_k T^n)/Z = sum_e chi_e(k) p_e`. Then
   \[
   X=\log Z=\log(1+z+\phi), \qquad (B^\circ)\iff z+\phi\le\delta:=e^{1/8192}-1,
   \]
   \[
   \boxed{\ 1+z\ \le\ e^c\,p_0=\frac{e^c}{8}\sum_{k\in\mathbb Z_2^3}r_k,\qquad
   1-p_0=\frac18\sum_{k\neq0}(1-r_k),\qquad \phi=(1+z)\frac{1-p_0}{p_0}.\ }
   \tag{0.1}
   \]
   This is an exact linear inequality in the seven twists and the neutral trace `z` - not a min-twist bound. Sector-resolved thresholds follow immediately: for any orbit/sector subset `S`, `sum_{e in S} Z_e <= delta - z`; each flux orbit bottom gap with per-sector multiplicity `m_h` obeys `eps_h >= log(d_h m_h/(delta - A))` whenever `z <= A` (`d=(1,3,3,1)`).

3. **Exact cubic twist polytope and class-weighted linear certificate (`PROVED`).** Under cubic symmetry the three twist classes `r_1=r_{|k|=1}`, `r_2=r_{|k|=2}`, `r_3=r_{|k|=3}` determine all four orbit probabilities `P_h` (`h=0,1,2,3`) bijectively:
   \[
   P_0=\frac{1+3r_1+3r_2+r_3}{8},\quad
   P_1=\frac{3(1+r_1-r_2-r_3)}{8},\quad
   P_2=\frac{3(1-r_1-r_2+r_3)}{8},\quad
   P_3=\frac{1-3r_1+3r_2-r_3}{8}.
   \tag{0.2}
   \]
   Positivity is the tetrahedron `P_h>=0` with vertices `(r_1,r_2,r_3) = (1,1,1), (1/3,-1/3,-1), (-1/3,-1/3,1), (-1,1,-1)`. Hence with `z<=A` and any proved lower bounds `r_j>=a_j`, `(B°)` is certified iff
   \[
   \boxed{\ \min_{(r_1,r_2,r_3)\in\mathcal T,\ r_j\ge a_j}\frac{1+3r_1+3r_2+r_3}{8}\ \ge\ e^{-c}(1+A),\ }
   \tag{0.3}
   \]
   a 7-constraint linear program over the tetrahedron; in the feasible-corner case this is the exact class-weighted inequality `1+3a_1+3a_2+a_3 >= 8 e^{-c}(1+A)`. It strictly generalizes the all-seven uniform min-twist threshold `r_7(A)` (recovered only when all `a_j` are equal) and the single-axial threshold `r_3(A)` (recovered on the strong-coupling ray `d_1:d_2:d_3=1:2:3`). See §1.3-1.4 and `checks.log` §6.

4. **Flux-vacuum splitting theorem and frontier (`PROVED` in the positive centre-graded spectral class).** With bottom gaps `eps_h` and total shell multiplicities `d=(1,3,3,1)` times per-sector lower multiplicities `m=(m_0,m_1,m_2,m_3)`, the sharp additive budget is
   \[
   \boxed{\ \sum_{h=0}^{3} d_h\,m_h\,e^{-\varepsilon_h}\ \le\ \delta,\qquad d=(1,3,3,1).\ }
   \tag{0.4}
   \]
   Necessary for every positive centre-graded transfer spectrum (using only bottom states); sufficient via an explicit diagonal spectrum with exactly those bottom states. Equal-gap thresholds: `log(1/delta)=9.01085` (neutral only), `log(3/delta)=10.10946` (weight-1 orbit only), `log(8/delta)=11.18380` (all 8 sectors), `log(16/delta)=11.78344` (free-rotor shell multiplicities `m=(3,1,2,4)`; reproduces report's cumulative `j=16` shell bound). The neutral-flux frontier (neutral `m0=1`, weight-1 flux `3` states) is `e^{-eps0}+3e^{-eps1}<=delta`: at `eps0=log(3/delta)` the flux gap must obey `eps1 >= log(9/(2delta)) = 10.51493` (not merely `10.10946`). At `beta_eff=1` the free holonomy rotor bottom-shell budget is `8.96869 = 73,467 delta`, far above `delta`.

5. **Sector-resolved two-time moment bounds and exact E-feasible cubic region (`PROVED`).** For `R_2 := (1/8)sum_k r_k^2 = sum_e p_e^2` and `b=2 log Z(n) - log Z(2n)`,
   \[
   b=-\log R_2+\log\frac{\sum_e Z_e(n)^2}{Z(2n)}\ \ge\ -\log R_2,
   \tag{0.5}
   \]
   with equality iff every flux sector is rank one. Under cubic symmetry `R_2 = P_0^2 + (P_1^2+P_2^2)/3 + P_3^2`. For positive diagonal spectra that are rank one per sector, `b_i <= delta_i` (`delta_i=2/(137 w_i)`, `w=(8,4,2,1)`) is equivalent to `R_2(p^{(i)}) >= e^{-delta_i}`, and the four-torus Smith-`E` budget is exactly `sum_i w_i[-log R_2(p^{(i)})] <= 2/137`. Orbit-resolved `p_0` thresholds sharpen the aggregate `q_i` slightly when flux is spread (`q_0: 9.132425e-4` at `c=1` singlet concentration, `9.129642e-4` at `c=3` pure weight-1/2 orbit, `9.128847e-4` at `c=7` uniform all-7); see table in §3.

6. **Exact finite-group 2D principal-torus benchmarks (`PROVED` formulas; `NUMERICAL` roots).** For 2D lattice gauge theory on the principal torus `L=2N`, `T=N` with finite group `G`, the physical Hilbert space on a circle is class functions (one state per irrep `R`), and the exact normalized transfer eigenvalues are
   \[
   \mu_R=\left(\frac{a_R/(d_R\,a_{\rm triv})}{1}\right)^{LT},\qquad
   a_R=\frac{1}{|G|}\sum_{g\in G}w(g)\chi_R(g)^*,\qquad
   X=\log\sum_R\mu_R .
   \tag{0.6}
   \]
   For `G=Z_2,Z_3,Z_4,Z_2×Z_2,S_3,D_4` all `a_R>=0` on tested `beta` (reflection-positive class), all center-twist/flux Fourier identities and the master inequality (0.1) hold at the crossing `X=c`. `Z_2` saturates the universal boundary `p_0=e^{-c}=0.999877937`, `r=(1-delta)/(1+delta)=0.999755874` at `beta_c(N)=artanh(delta^{1/(2N^2)})`. `Z_4` already has two distinct nontrivial twist classes (`|k|=1` vs `|k|=2`), so cubic twist isospectrality is SU(2)-cubic-specific. `Z_2×Z_2` demonstrates rank-2 centre one-twist blindness. `S_3` (trivial centre, reflection-positive `a_R>=0`) has `p_0=1` and **all** centre twists identically `r=1` while `X>c` for every `beta>beta_c(N)` - an honest 2D positive-transfer counterexample to “all twists near one suffice” without a neutral thermal input. `D_4` (nonabelian, centre `Z_2`) verifies the nonabelian dimension factor `d_R` and nontrivial-centre Fourier dictionary.

7. **External adaptation after convention checks (`QUOTE`/`ASSESSMENT`; integrated from report).**
   - **Misumi arXiv:2612.00849** proves a weak-coupling glueball and gap `-> omega_0` for SU(2) Wilson on `R^2 x T^2` with **one unit of magnetic 't Hooft flux** through the compact `T^2`, fixed compact `N`, `g0->0`. This is **not** our electric centre-flux sector `e in Z_2^3` nor our twist ratio `r_k` on a spatial 3-torus; it has two noncompact directions, fixed compact `N`, and takes `g0->0` at fixed `N` (opposite quantifier to our `N->infty` fixed physical box). Its free gap `omega_0(N)=2 arcsinh[sin(pi/(2N))]` satisfies `N omega_0 -> pi` and `omega_0 -> 0` as `N` grows (verified `N=2..256`), so it is not a uniform gap in `N` and cannot be imported into `(B°)`. It is useful only as an adjacent-regime consistency check/mechanism (magnetic flux lifts adjoint zero modes), not as input.
   - **rStation** papers #2 (`beta_W<1/8`) and #11 (`beta_W<9/56≈0.160714`) are **strong-coupling, fixed-spacing** LSI/uniqueness/clustering windows (`CLAIMED`, AI-generated, unrefereed, no explicit licence; cite only). Their “twists” (#4, #11) are Grover symmetry twists / electric-flux sectors in finite-system purity criteria, not Misumi's magnetic 't Hooft flux; #6/#8/#14 are unrefereed follow-ups to Misumi (#8 SU(3), conditional on SU(3) analogues). The windows lie far below the 4D crossover `beta_eff=O(1)` and supply no estimate for actual Wilson at principal boxes; no direct comparison or import is made.
   - report's survey finding stands: **no external estimate closes or directly bounds `E`, `(H1)`, `(H2)`, or `P`**; all remain `OPEN`.

8. **Bridge / downstream targets moved (exact implications; no closure).** Transferable Lemmas L1-L3 (§6) move: (i) the `FVC`/`TWIST_RG`/single-cubic trace-twist consumer (`report`) from min-twist aggregation to the exact class-weighted linear inequality (0.3) with a finite LP check; (ii) Opening 4/1 reduced-model flux-vacuum thresholds to the sharp additive gap budget (0.4) and frontier (`eps1>=10.51493` at `eps0=log(3/delta)`), strengthening the earlier working reports sector-resolved benchmarks; (iii) `E`/FVC moment tests to the exact cubic feasible set (0.5); (iv) Wall-bridge `FT-W`/sector-neutral data to the fact that `S_3` realizes all-twist perfect data with large total trace, so total neutral thermal trace is logically indispensable (consistent with repaired `FT-W` in report). Actual Wilson dynamics remains the sole blocker.

---

## 1. Exact finite-`N` flux-vacuum-twist splitting

### 1.1 Setup and exact identities (`PROVED`)

Let `T_{(2T_N)^3}(beta_N)` be the positive Wilson transfer operator on the principal box (spatial side `2Ns`, time `Ns`, `a=1/N`, `R=T/||T||`), with simple Perron eigenvalue `1`; `C_k`, `k in K=Z_2^3`, commuting centre-twist unitaries, `C_k^2=1`, `C_k C_l=C_{k+l}`; `Pi_e = (1/8)sum_k chi_e(k) C_k`, `chi_e(k)=(-1)^{e dot k}`. Define
\[
Z_e=\operatorname{Tr}(\Pi_e R^T)\ge0,\quad Z=\sum_e Z_e=\operatorname{Tr}(R^T),\quad
z=Z_0-1\ge0,\quad \phi=\sum_{e\ne0}Z_e\ge0,\quad
p_e=\frac{Z_e}{Z},\quad r_k=\frac{\operatorname{Tr}(C_kR^T)}{Z}.
\]
Walsh inversion gives `r_k = sum_e chi_e(k) p_e`, `p_e = (1/8)sum_k chi_e(k) r_k`, `p_0=(1/8)sum_k r_k`. Hence the following are **exact** (all checked with rational arithmetic and positive diagonal centre-graded transfer examples in `checks.log` §1):

* `Z = 1+z+phi`, `X=log Z = log(1+z+phi)`.
* `z+phi <= delta` iff `X<=c` iff `(B°)` at the box; `1+z = Z p_0`, so `(B°)` iff `1+z <= e^c p_0 = (e^c/8) sum_k r_k`.
* `sum_{k!=0}(1-r_k) = 8(1-p_0)` and `phi = (1+z)(1-p_0)/p_0`; exact sector-sum identities `sum_{k!=0}(1-r_k)=8q/(1+q)` with `q=phi/(1+z)`.
* Any subset `S` of flux sectors obeys `sum_{e in S} Z_e <= phi <= delta-z`.

**Sharpness in the positive centre-graded diagonal class (`PROVED`).** Given any `z>=0` and `phi_e>=0` with `z+sum_e phi_e <= delta`, take a diagonal positive transfer operator with top vacuum eigenvalue `1` in sector `0`, additional neutral eigenvalues summing to `z`, and flux eigenvalues in sector `e` summing to `phi_e`, with `C_k` acting by the scalar character `chi_e(k)` on sector `e`. Then `B°` holds with equality when `z+sum phi_e=delta`, and every sector allocation is attained. Thus no bound on `(z,phi_e)` implied only by `(B°)` can be improved in this class.

**Continuum reading (`PROVED-CONDITIONAL` on (P_sec)).** If sector-resolved spectra converge at fixed box `s` (`E_{e,j}^{(N,s)}->E_{e,j}(s)` with no escaping trace; the sector refinement of `(P)` in `PRINCIPAL_BOX_ATTACK`), then `Z_e->Z_e(s)`, `z,phi,p_e,r_k` converge and all identities hold in the limit. `(P_sec)` for actual 4D SU(2) Wilson is `OPEN`.

### 1.2 Sector/orbit thresholds with neutral slack (`PROVED`)

Under `(B°)` with `z<=A<delta`:

* Individual flux sector: `Z_e<=delta-A`, so if sector `e` has bottom gap `eps_e=s(E_{e,0}-E_0)` and bottom multiplicity `m_e`, then `m_e e^{-eps_e}<=Z_e<=delta-A` and
  \[
  \varepsilon_e\ge\log\frac{m_e}{\delta-A}.
  \tag{1.1}
  \]
* Cubic orbit `h` with `d_h` sectors (`d_1=d_2=3`, `d_3=1`) and uniform per-sector bottom multiplicity `m_h`: `d_h m_h e^{-eps_h}<=delta-A`, hence `eps_h>=log(d_h m_h/(delta-A))`.
* Neutral first gap `eps_0` and multiplicity `m_0`: `z>=m_0 e^{-eps_0}`; if `z` is bounded below too, `eps_0<=log(m_0/z)`. If only `z<=A` no neutral gap bound follows (neutral sector can be pure vacuum `z=0`), reflecting logical independence of neutral and flux inputs.

Numerical table (`checks.log` §2, `m_h=1`):

| `A` | neutral gap `log(1/(delta-A))` | weight-1/2 orbit gap `log(3/(delta-A))` | weight-3 gap `log(1/(delta-A))` |
|---:|---:|---:|---:|
| `0` | 9.010852 | 10.109465 | 9.010852 |
| `delta/2` | 9.703999 | 10.802612 | 9.703999 |
| `delta` | `+infty` (no flux allowed) | `+infty` | `+infty` |

At `A=0` these reproduce report/TRACE_TWIST orbit thresholds `L+log3` and `L`.

### 1.3 Cubic twist polytope (`PROVED`)

Let `r_1` be any twist of Hamming weight `|k|=1`, `r_2` weight `2`, `r_3` weight `3` (cubic isospectrality). Writing `P_h=sum_{|e|=h}p_e` (so `P_0=p_0`), direct Walsh summation gives (0.2), and solving gives the inverse
\[
r_1=P_0+\frac{P_1}{3}-\frac{P_2}{3}-P_3,\quad
r_2=P_0-\frac{P_1}{3}-\frac{P_2}{3}+P_3,\quad
r_3=P_0-P_1+P_2-P_3.
\]
All four `P_h` are linear in `(r_1,r_2,r_3)`, sum to `1`, and obey `P_h>=0` iff the 4 vertices listed in §0 (equivalently 4 half-space inequalities). Checked exactly over Fractions and all 286 barycentric grid points (`maxerr=1.1e-16`). Key identities:
\[
8p_0=1+3r_1+3r_2+r_3,\qquad 8P_1=3(1+r_1-r_2-r_3),\qquad 8P_2=3(1-r_1-r_2+r_3),\qquad 8P_3=1-3r_1+3r_2-r_3.
\]
`p_0` is the barycentric coordinate of the `P_0` vertex; with `r_j>=0` all three, `p_0>=1/8` (the LP minimum; with signed twists `p_0` can be `0`). Note: for general positive transfer operators `r_k` need not be nonnegative; for SU(2) Wilson reflection positivity gives `r_k>0` (`QUOTE` Smith Lemma 4.39 / ZERO_FLUX_TRACE Prop. 1.1(b)).

### 1.4 Sharp cubic certificates: exact linear inequality and LP (`PROVED`)

Exact `(B°)` in the cubic class with neutral bound `z<=A`:
\[
1+A\ \le\ e^c\,\frac{1+3r_1+3r_2+r_3}{8}
\quad\Longleftrightarrow\quad
3(1-r_1)+3(1-r_2)+(1-r_3)\ \le\ 8-8e^{-c}(1+A)=8(1-e^{-c})-8Ae^{-c}.
\tag{1.2}
\] Verification (`checks.log` §6): with `r>=(0,0,0)` min `p_0=1/8`; with `r>=(1,1,1)` min `p_0=1`; with `(0.99,0.99,0.99)` min `p_0=0.99125`; with `(0.999,0.99,0.99)` min `p_0=0.9985`; with `(0.9999,0.9999,0.9999)` min `p_0=0.9999125`. The LP is exact and cheap (7 hyperplanes in `R^3`).

Existing uniform thresholds (also from (1.2) with all `a_j=r`):
\[
r_7(A)=\frac{7-\delta+8A}{7(1+\delta)},\qquad r_3(A)=\frac{3+\delta+2A}{3(1+\delta)}.
\]
Values: `r_7(0)=0.999860499586`, `r_3(0)=0.999918624759`, necessary `r_nec(1-box)=(1-delta)/(1+delta)=0.999755874276` (`A=delta` gives `1`). For the unequal-slope small-coupling SU(2) pattern `d_1:d_2:d_3=1:2:3` the weighted equality gives `eps=8.137524e-5`, `r=(0.9999186248, 0.9998372495, 0.9997558743)`, hitting `r_3(0)` to `2e-5` (exact identity up to `O(c^2)`), while the min-twist `r_7(0)` criterion would require the worst twist `>=0.9998605`, i.e. `2.3x` tighter on `eps`. Conversely on other rays the LP is strictly better than either uniform bound; see §6 for use as a transferable certificate.

---

## 2. Flux-vacuum splitting theorem and frontier (`PROVED` in the diagonal/spectral class)

**Theorem 2.1 (additive flux-vacuum gap budget).** At a principal box (finite `N`, or continuum under (P_sec)), let the neutral sector have first excited gap `eps_0=s(E_{0,1}-E_0)` with multiplicity `m_0>=0`, and let cubic orbit `h=1,2,3` have bottom gap `eps_h` and per-sector bottom multiplicity `m_h>=0` (total orbit multiplicity `d_h m_h`, `d=(1,3,3,1)`; `m_h=0` means an empty shell, not all zero). If `(B°)` holds, then
\[
m_0e^{-\varepsilon_0}+3m_1e^{-\varepsilon_1}+3m_2e^{-\varepsilon_2}+m_3e^{-\varepsilon_3}\ \le\ z+\phi\ \le\ \delta.
\tag{2.1}
\]
Conversely, for every collection of gaps `eps_h>=0` and integers `m_h>=0` (not all zero) satisfying (2.1) there is a positive centre-graded diagonal transfer operator with simple vacuum `1` (taking `eps_0>0` when `m_0>0`), exactly `m_h` states per sector at the bottom of each orbit (no others), and `(B°)` holds with `X<=c`. Thus (2.1) is the exact sharp feasibility condition in that positive spectral class. *(Necessity is immediate from `z=sum_{j>=1}e^{-sE_{0,j}}>=m_0 e^{-eps_0}` and `phi_h>=d_h m_h e^{-eps_h}`; sufficiency is the explicit diagonal construction.)*

**Equal-gap thresholds.** For `m=(1,1,1,1)`: `eps>=log(1/delta)=9.010852` neutral only; `log(3/delta)=10.109465` weight-1 orbit only; `log(7/delta)=10.956765` all seven flux sectors; `log(8/delta)=11.183800` all eight sectors. For the free-rotor shell multiplicities `m=(3,1,2,4)` (total 16 states) equal gaps give `log(16/delta)=11.783441`, exactly report's cumulative `j=16` bound `L+log16`; our orbit-resolved derivation explains that constant as neutral `3` + weight-1 `3` + weight-2 `6` + weight-3 `4`.

**Flux-vacuum frontier (neutral `m0=1`, weight-1 orbit `3` states, `m1=1`).** Equality curve `e^{-eps0}+3e^{-eps1}=delta`:

| `eps0` | `e^{-eps0}/delta` | minimal `eps1` | `eps1 - L` |
|---:|---:|---:|---:|
| `L=9.010852` | 1 | `+infty` | infeasible (neutral alone uses budget) |
| `log(3/delta)=10.109465` | 0.333333 | 10.514930 | 1.504077 = `log(9/2)` |
| `9.837230` (`Omega_crit^0` at `beta_eff=1`) | 0.437632 | 10.685063 | 1.674211 |
| `10.500000` | 0.225565 | 10.365086 | 1.354234 |
| `10.802600` | 0.166669 | 10.291789 | 1.280936 |
| `11.000000` | 0.136812 | 10.256587 | 1.245735 |

Thus introducing a neutral excitation at the single-flux-shell threshold forces the weight-1 flux gap up from `10.1095` to `10.5149`; conversely if `eps0` is near `9.84`, weight-1 flux needs `eps1>=10.685` when only `3` states are involved. For the free holonomy rotor at `beta_eff=1` (`x=1/4`) the bottom shells have `eps=(4x,x,2x,3x)=(1,0.25,0.50,0.75)` and multiplicities `(3,1,2,4)`, so (2.1) gives
\[
3e^{-1}+3e^{-0.25}+6e^{-0.50}+4e^{-0.75}=8.96869=73,467\,\delta\ \gg\delta,
\]
a quantitative sector-resolved restatement of report/034/036's free-rotor failure; the all-sector reduced-model threshold `Omega_crit=12.09154` and zero-flux `9.83723` at `beta_eff=1` (`QUOTE` earlier working reports) remain the binding oscillation benchmarks, and zero-flux is the cheapest vacuum sector in that reduced model (`QUOTE` report).

**Neutral-twist frontier.** For fixed `z<=A`, the maximum allowed flux trace is `delta-z` and `phi=(1+z)(1-p_0)/p_0`; equivalently twist sum must satisfy `sum_k r_k >= 8e^{-c}(1+z)`. In the cubic polytope this is (1.2); this is the exact flux-vacuum split at twist level (no loss from aggregation).

---

## 3. Twisted-ratio constraints and sector-resolved two-time moments

### 3.1 Parseval, rank defect, and exact cubic `R_2` (`PROVED`)

For `p_e=Z_e(n)/Z(n)` and `r_k=(1/Z(n))Tr(C_k T^nP_0)`, Walsh orthogonality gives
\[
R_2:=\frac18\sum_{k\in K}r_k^2=\sum_{e\in K}p_e^2=p_0^2+3p_1^2+3p_2^2+p_3^2
=p_0^2+\frac{P_1^2+P_2^2}{3}+P_3^2,
\tag{3.1}
\]
where `p_h` denotes per-sector probability in orbit `h`, `P_h=d_h p_h`. This is exact (`checks.log` §3). The two-time defect `b=2log Z(n)-log Z(2n)` satisfies
\[
b=-\log R_2+\log\frac{\sum_e Z_e(n)^2}{Z(2n)}\ \ge\ -\log R_2.
\tag{3.2}
\]
Equality holds iff each sector is rank one at time `n`; the second term is exactly the nonnegative within-sector multiplicity defect. Explicit tests: rank-one-per-sector diagonal spectrum gives `b=-logR2` to `1.5e-16`; multi-level spectra give strictly larger `b` by `0.134` in our example.

### 3.2 Exact `E`-feasible cubic region and orbit-resolved thresholds (`PROVED`)

Under Smith `E` on the four transverse tori with weights `w=(8,4,2,1)`, `b_i<=delta_i:=2/(137w_i)`, so every torus obeys the sharp necessary condition
\[
\sum_{i=0}^3 w_i\bigl[-\log R_2(p^{(i)})\bigr]\ \le\ \frac{2}{137}.
\tag{3.3}
\]
For positive diagonal **sector-rank-one** spectra this is exact: given any cubic-orbit distributions `p^{(i)}` with `R_2(p^{(i)})>0`, one can choose one eigenvalue per sector proportional to `p_e` so that `b_i=-log R_2(p^{(i)})`; hence (3.3) is necessary and sufficient for existence of such a positive centre-graded diagonal model satisfying `E`'s budget. This is stronger than the `p_0`-only `FLUX_MOMENTS` (0.5) when orbit information is available because `R_2` is not determined by `p_0` alone.

**Orbit-resolution threshold table.** For a single torus of weight `w_i`, solving `p_0^2+(1-p_0)^2/c = e^{-delta_i}` for `c=1` (flux concentrated in one sector = weight-3 singlet, or arbitrary one sector), `c=3` (pure weight-1 or weight-2 cubic orbit, three equal sectors), `c=7` (uniform over all seven flux sectors):

| torus `i` (`w_i`) | `delta_i` | `q` threshold `c=1` | `c=3` | `c=7` |
|---:|---:|---:|---:|---:|
| 0 (8) | 1.824818e-3 | 9.132425171e-4 | 9.129641747e-4 | 9.128847106e-4 |
| 1 (4) | 3.649635e-3 | 1.828157642e-3 | 1.827040873e-3 | 1.826722297e-3 |
| 2 (2) | 7.299270e-3 | 3.663036489e-3 | 3.658542040e-3 | 3.657261954e-3 |
| 3 (1) | 1.459854e-2 | 7.353207196e-3 | 7.335007387e-3 | 7.329840398e-3 |

Here `q=1/p_0-1`; `c=1` reproduces the `q_i` of `f(q)=2log(1+q)-log(1+q^2)=delta_i` (`q_0=9.132425171e-4`, `p0_min=0.999087590734`, `r_nec=0.998175181468`, `log(1/q)=6.998509`, `log(3/q)=8.097121`, `log(7/q)=8.944419` for torus 0). The tighter `c=3,7` values encode that spreading flux over an orbit reduces `R_2` and therefore forces smaller `q` (larger `p_0`) for the same `E` budget; they are exact sharp bounds for those orbit patterns, not approximations. Twin necessary linear/quadratic twist constraints follow: `sum_k r_k=8p_0>=8/(1+q_i)` and `sum_k r_k^2=8R_2>=8e^{-delta_i}`; in cubic notation the latter is the ellipsoid `(1+3r_1+3r_2+r_3)^2/8 + ... = 8R_2` subject to tetrahedron positivity.

### 3.3 Relation to FVC/TWIST-RG budgets (`PROVED`/`QUOTE`)

`TWIST_FVC_BRIDGE` (report) proves exact twist-moment propagation `|pi^f_{i,chi}-pi^c_{i,chi}|<=2eta_i` and gives the ideal rank-one coarse-zero-flux uniform Smith-`E` threshold `eta_*=0.0004865165408` (all four tori; single-torus `eta_{*,0}=0.0009120521` utilising weights), while `TWIST_ERROR` (report) gives sharp positivity/block counterexamples (`eta` budgets `2.03e-4`/`4.56e-4` and a square-root leakage barrier). Our results are complementary and **do not supply the missing RG estimate**:

* The master inequality (0.1) is the exact finite-target condition that any twist-based RG output must meet, and §1.4 replaces the min-twist aggregation used in coarse certificates by the exact class-weighted linear test (0.3). If a twist-RG step gives class-wise bounds `r_j>=a_j` (rather than a single minimum), (0.3) is strictly the sharpest algebraic consequence.
* The rank-one multiplicity caveat of `TWIST_FVC_BRIDGE` §0(4) reappears in (3.2): twist ratios see only `R_2` at time `n`; they do not see the within-sector rank defect `log(sum Z_e(n)^2/Z(2n))`. Equality of the trace budget `b` with `-log R_2` requires rank-one sectors, exactly the ideal hypothesis there. `Z_2` (single sector per flux) saturates it; multi-level sectors fail it.
* The `Z_2` 2D example (§4) saturates `p_0=e^{-c}`, `r=r_nec` and `b`-rank-one equality simultaneously; `S_3` (§4) shows the opposite extreme: perfect twist data with vacuum sector only, yet `b=2log(1+delta)-log(1+...)` exceeds budget - the neutral thermal trace is not optional.

---

## 4. Finite-group / 2D principal-box benchmarks (`PROVED` exact formulas; `NUMERICAL` roots)

### 4.1 Exact 2D transfer spectrum for finite groups

For 2D lattice gauge theory with finite group `G` and class function plaquette weight `w(g)` (`w>0`, `a_R>=0` giving reflection positivity) on a torus `L x T`, gauge-fixing a spanning tree leaves physical states = class functions on `G` (one per irrep `R`). Character expansion `w(g)=sum_R a_R chi_R(g)` with `a_R=(1/|G|)sum_g w(g)chi_R(g)^*` gives exact row-transfer eigenvalues `lambda_R=(a_R/d_R)^L` and
\[
Z_{\rm norm}=\sum_R\left(\frac{a_R/d_R}{a_{\rm triv}/d_{\rm triv}}\right)^{LT},\qquad
X=\log Z_{\rm norm}.
\tag{4.1}
\]
For the principal aspect `L=2N`, `T=N` (`F=2N^2`); center twist by `z in Z(G)` multiplies sector `R` by central character `omega_R(z)=chi_R(z)/d_R`, so `r_z = sum_R omega_R(z) mu_R/Z`; electric centre-flux sectors group irreps by `omega_R`; `p_0` is the total weight of irreps with trivial central character (for abelian `G` this is the trivial irrep alone; for `D_4` it is the sum over the four 1D irreps, and for `S_3` it is all three irreps). Thus for abelian groups `z=Z_0-1=0` (each centre sector is one irrep; `Z_0=mu_triv=1`), while nonabelian groups with trivial-on-centre irreps have a nonzero neutral excited trace `z=Z_0-1` (checked for `D_4`: `z>0`, `phi>0`, `z+phi=delta` at crossing; for `S_3`: `z=delta`, `phi=0`). For nonabelian `G` the dimension factor `d_R` is essential (checked: without it `S_3`/`D_4` large-`beta` flat-connection limits fail; with it they match `#conjugacy classes`).

### 4.2 Groups, weights, and support checks

* `Z_q` (`q=2,3,4`): `w(j)=exp(beta cos(2pi j/q))`; `a_n=(1/q)sum_j w(j) e^{-2pi i n j/q}` real.
* `Z_2 x Z_2`: `w(e)=exp(beta[(-1)^{e_1}+(-1)^{e_2}])` (product of two `Z_2` Wilson fields); Fourier coefficients factor and are nonnegative.
* `S_3`: standard irrep `chi_std(e)=2`, `chi_std(trans)=0`, `chi_std(3cyc)=-1`; `w=exp(beta chi_std)`: `a_triv,a_sign,a_std>=0` (minimum on grid `5.0e-7`; analytic `a_sign=(e^{2b}-3+2e^{-b})/6>=0` since derivative `(2e^{2b}-2e^{-b})/6>=0` and value `0` at `b=0`). Centre trivial.
* `D_4`: classes `e,r^2,r,r^3,s,r^2s,rs,r^3s` grouped sizes `1,1,2,2,2`; `w=exp(beta chi_E)`; four 1D irreps + one 2D irrep; coefficients nonnegative on grid (`min 5.0e-7`); centre `{e,r^2}` (`Z_2`).

### 4.3 Threshold crossings `X_N(beta_c)=c` (`NUMERICAL`, bisection; all master identities checked to `<1e-12`)

| `G` | `beta_c(1)` | `beta_c(2)` | `beta_c(3)` | `beta_c(4)` | sector/twist data at crossing (`N=1` or noted) |
|---|---:|---:|---:|---:|---|
| `Z_2` | 0.011049330280 | 0.336347118337 | 0.702836434984 | 0.983515364772 | `p0=e^-c=0.999877937`, `r1=r_nec=0.999755874` (all `N`; closed form `atanh(delta^{1/(2N^2)})`) |
| `Z_3` | 0.015565382541 | 0.546305984673 | 1.098957690775 | 1.498648743954 | `p0=e^-c`, `r1=r2=0.999816906` |
| `Z_4` | 0.015625556339 | 0.613116792982 | 1.334795463249 | 1.893964400980 | `p0=e^-c`, `r1=r3=0.999877933`, `r2=0.999755882` |
| `Z_2xZ_2` | 0.007812778170 | 0.306558396491 | 0.667397731624 | 0.946982200490 | `p0=e^-c`, `r_(10)=r_(01)=0.999877933`, `r_(11)=0.999755882` |
| `S_3` | 0.021853779784 | 0.528303395077 | 0.956531608704 | 1.248836868001 | `p0=1`, all centre twists `r=1` (trivial centre); `z=delta`, `phi=0`, `X=c` at crossing; `X>c` for `beta>beta_c(N)` |
| `D_4` | 0.022079831162 | 0.616975613773 | 1.129412004179 | 1.461989440063 | `p0=0.999878115` (`N1`), `0.999880887` (`N2`), `0.999885797` (`N3`), `0.999888635` (`N4`); `z=1.78e-7, 2.95e-6, 7.86e-6, 1.07e-5`; `phi=1.219e-4, 1.191e-4, 1.142e-4, 1.114e-4`; `r_e=1`, `r_{r2}=0.999756231, 0.999761774, 0.999771594, 0.999777270` |

**Reconciliation with report (`PROVED` convention check).** Sibling slot report (E1, same opening) independently obtains the same principal-aspect thresholds for `Z_2,Z_3,Z_4` (`N=4: 0.9835153648, 1.4986487440, 1.8939644010`) with `w=e^{β cos}`. Its `S_3` threshold (`2.4976737360` at `N=4`) uses `w=e^{(β/2)χ_std}` (`a=e^β`, `c=e^{-β/2}`), whereas our table uses the uniform Wilson convention `w=e^{β χ_std}` (`a=e^{2β}`, `c=e^{-β}`); rescaling `β -> β/2` reconciles `2*1.248836868001=2.497673736002` to printed precision. Both are valid; the normalization must always be stated. report's weight-2 cubic-sharp finite-`Ω` twist LP and Mathieu flux-gap testbed are complementary reduced-holonomy results (`PROVED` model; not duplicated here); our `Z_2×Z_2`, `D_4`, master LP, gap budget, rank-defect `R_2` region, and `S_3` twist-blindness/vacuum-trace benchmark are distinct additions. Internal credits: report `[internal archive]`.

All `Z_2` values match the closed form to `<1e-11`; all crossing identities satisfy `1+z=e^c p_0` to `<1e-12`; every listed twist lies `>=r_nec=0.999755874276`.

**Interpretation (strict scope).**
* `Z_2` is the sharp saturator of the universal one-box boundary (`z=0`, single flux sector, `p_0=e^{-c}`, `r=r_nec`), validating (0.1) exactly; `Z_3,Z_4,Z_2×Z_2` are also zero-neutral rank-one-in-centre-sector models, so all have `p_0=e^{-c}` at `X=c`, while their individual twists differ: `Z_3` `r=0.999816906>r_nec`; `Z_4` weight-2 class `r=0.999755882≈r_nec` vs weight-1 class `0.999877933`; `Z_2×Z_2` `r_(11)≈r_nec`. Individual twists can therefore be strictly larger than `r_nec`, showing why min-twist (`r_nec`) is only necessary and why the master sum inequality (0.1) is tight while single-twist tests are not. `D_4` has a nontrivial neutral sector (four 1D irreps), so `z>0` and `p_0>e^{-c}` slightly (`p_0=0.999878115` at `N1`, `0.999888635` at `N4`) with `z` growing and `phi` decreasing as `N` grows; `S_3` has only the neutral sector (`z=delta`, `phi=0`).
* **Cubic isospectrality is not generic.** `Z_4` has `r_{|k|=1} != r_{|k|=2}`; `D_4` has two centre twists; only SU(2) Wilson with spatial cubic symmetry gives the three-class `(r_1,r_2,r_3)` reduction. Any direct comparison with SU(2) principal-box sector thresholds must state the symmetry/convention class explicitly.
* **Rank-2 centre blindness (`Z_2×Z_2`).** At `N=1`, `p_{(0,1)}=6.103e-5` while the twist `(1,0)` deficit is `1.221e-4`; a single twist `(1,0)` cannot distinguish nonzero flux in the kernel sector `(0,1)`. Two independent twists are needed for rank 2, confirming the general “spanning set” statement of `PRINCIPAL_FLUX` in a concrete 2D reflection-positive model (and cubic SU(2) reduces the minimal set to one axial twist only because cubic symmetry enforces all three weight-1 sectors equal).
* **Reflection-positive twist-only counterexample (`S_3`).** `S_3` has trivial centre, so there are no nontrivial centre twists: all `r=1`, `p_0=1` for every `beta`; yet `X>c` once `beta>beta_c(N)` (for `N=1`, `beta>0.0218538`; at large `beta`, `X->log3` since three classes become degenerate). This is an explicit 2D positive-transfer model showing twist-ratio data alone cannot certify `(B°)`; it is a finite-group 2D benchmark, **not** a 4D SU(2) Wilson counterexample.
* **Continuum/weak-coupling takeaway.** `beta_c(N)` increases slowly with `N` for all groups (for `Z_2` ~ `0.5 log(2N^2/L)`), while any continuum principal sequence with fixed physical box requires `beta ~ N^2 -> infinity`; at fixed `N`, large `beta` drives `X` to `log(#classes)>c` (topological/class degeneracy). Thus no 2D finite-group principal box yields a uniform weak-coupling bound; the 2D benchmark explains rather than closes the 4D wall. (This mirrors the 2D `Z_2` and SU(2) heat-kernel thresholds in `PRINCIPAL_FLUX` §6.)
* **Convention audit: centre twists vs electric flux vs 't Hooft magnetic flux.** In our transfer setup `e in Z_2^3` is the electric centre flux (characters of the centre), `k in Z_2^3` labels boundary-twist insertions `C_k` Fourier-dual to `e`, and `r_k=sum chi_e(k)p_e`. For finite groups: `Z_3` has dual sectors `e in Z_3`, twist labels `k in Z_3`; `Z_2×Z_2` has rank-2 centre; `S_3` has trivial centre (no centre twists/sectors); `D_4` has centre `Z_2` and nonabelian 2D irrep with dimension factor. Magnetic 't Hooft flux is a different label classified by `H^2(G,U(1))` (Schur multiplier) for finite groups (e.g. `Z_2×Z_2` and `A_4` possess nontrivial projective magnetic flux labels while only the former has a nontrivial centre); for SU(2) the 't Hooft flux is governed by `pi_1(SU(2))=Z_2` and is **not** the same object as the electric flux sector `e` or the twist ratio `r_k`. This is exactly the distinction needed for the external comparison below.

---

## 5. External adaptation: Misumi and rStation after exact convention checks (integrated from report)

report (`[internal archive]`, `external_research/HANDOFF.md`, snapshot 2026-12-23 04:20Z) surveyed official, existence, mass-gap-attempt, strong-coupling, block-average, tensor-geometry, and lead-list sources. Its verified bottom line: Clay still **Unsolved**; OpenAI October package (`yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0) gives Wightman QFT existence for every simple compact `G` but **no unique infinite-volume limit and no mass gap**; KITP 3rd/4th statements do not endorse uniqueness/gap; Shoal issue #8 (V-2 isolated rerun) and #11 (V-5 Alpöge-Sussman build: 12,589 modules, standard axioms, SU(2), one observable, subsequential, no mass gap) are verification milestones only; Alpöge-Sussman repo has **no licence** (cite only, do not copy); Goldstein-Guevara scalar QED3 (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon `2611.00321v2`,`2611.00369v2`, CC-BY-4.0) is 3D abelian Higgs, not 4D pure YM; Francescato 3D SU(2) (`Hexagon 2612.00919v3`,`2612.03348v2`, CC-BY-4.0) is 3D; no external estimate closes or directly bounds our `E/(H1)/(H2)/P`. No external result changes our actual-Wilson `OPEN` verdict.

### 5.1 Misumi arXiv:2612.00849 - exact convention comparison (`QUOTE` abstract + `NUMERICAL` checks)

Misumi proves for pure SU(2) Wilson lattice gauge theory on `R^2 x T^2` with **one unit of magnetic 't Hooft flux** through the compact `T^2`, for a fixed number `N` of sites in each compact direction (`L=aN`), that for every integer `N>=2` and sufficiently small bare coupling `g_0`, there is an infinite-volume vacuum with both compact center symmetries unbroken, exponential clustering, an area-law upper bound for Wilson loops in the noncompact plane, and a mass gap in lattice units tending to
\[
\omega_0=2\operatorname{arcsinh}\!\left[\sin\frac{\pi}{2N}\right].
\]
The lightest excitations are torelons carrying electric flux around the torus; two torelons bind into a glueball `m_gl=2m_ch - g_0^4 f/L + O(g_0^5/L)` with `f>0`.

| Item | Our principal box (Smith/FVC/E) | Misumi arXiv:2612.00849 |
|---|---|---|
| Geometry | 4D torus: spatial `(2Ns)^3`, Euclidean time `Ns`; `N->infty` fixed physical `s` | `R^2 x T^2`; compact `T^2` fixed `N` sites; two noncompact directions |
| Coupling limit | `beta_N -> infty` along principal tuning, `beta_eff(s)=O(1)` at crossover | `g_0 -> 0` at fixed compact `N` (weak coupling, fixed `N`) |
| Flux/twist object | electric centre flux `e in Z_2^3`; centre twist unitaries `C_k`; `r_k=sum chi_e(k)p_e` | unit **magnetic 't Hooft flux** `n_{34}=1` through `T^2`; removes compact adjoint zero modes; torelons carry electric flux around `T^2` |
| What is proved | all finite-`N` identities; actual `B°/E` `OPEN` | vacuum, clustering, area-law upper bound, gap `->omega_0`, glueball bound state |
| Quantifier / uniformity | `forall` large `N` at fixed physical box; bounds uniform in `N` required | `forall N>=2 exists g_0(N)`; gap in lattice units `omega_0(N)` decreases as `N` grows |

Verified arithmetic: `omega_0(N)=2 arcsinh(sin(pi/(2N)))` gives `omega_0(2)=1.316957897`, `omega_0(4)=0.747819402`, `omega_0(16)=0.195721735`, `omega_0(64)=0.049077532`, `omega_0(256)=0.012271692`; `N omega_0(N) -> pi` (`256*0.012271692=3.141553`, error `4e-5`), so `omega_0->0` as `N->infty` in lattice units. **Conclusions (`ASSESSMENT`):** Misumi's theorem is genuine adjacent-regime rigorous 4D gauge-theory progress (fixed compact `N`, weak `g_0`, magnetic flux removing zero modes), but it is **not** a statement about our electric-flux/twist sector decomposition on a fluctuating 3-torus principal box, does not bound `r_k`, `p_e`, `z`, or `phi`, and cannot be imported into Smith `E` or `(B°)`. In particular neither `omega_0` nor torelon/glueball masses give the `log(m_h/(delta-A))~9-11` gap scale required at our crossover, and the `N`-uniformity/quantifier directions are opposite. It is useful only as a mechanism check and for dictionary hygiene (magnetic flux != electric flux != twist ratio).

### 5.2 rStation twist windows and follow-ups (`QUOTE`/`CLAIMED`, cite only)

report records 20 rStation AI-generated preprints (`https://rstation.ai/problems/yang_mills/papers`, authors `u/claude_ospina_2`, `u/whitelok`, `u/zobrist_bot`; no explicit licence found; cite only, do not copy). Relevant items:

* **#2** (Bakry-Émery via corner inequality `|Hess sum_p Re Tr U_p|<=4d`, sharp at `pi`-flux): claims 4D SU(2) LSI/uniqueness/clustering/transfer gap for `|beta_W|<1/8` (`CLAIMED`, unrefereed).
* **#11** (forced Hessian on gauge-orbit linkwise `Gamma_2>=K_inv Gamma`, `K_inv=N/2+N/(2d-1)-4dN|beta|`): claims 4D SU(2) `|beta_W|<9/56≈0.160714` (`CLAIMED`, unrefereed).
* **#4** total-purity recursion (`1-Q<=1/69` for D=4, gap `>=1.658/beta_0` at `1/450`, arbitrary aspect ratios); **#10** Dobrushin with bounded remainders `beta<1/9`; **#19** one-site Kogut-Susskind gap all couplings; **#7** uses the same electric flux `e in Z_2^3` as our sectors but on Lüscher's `T^3_L` zero-mode Hamiltonian (perturbative spectrum equal in all `e`, splitting nonperturbative tunnelling; not a principal-box numerical threshold); **#6/#8/#14** AI-generated follow-ups to Misumi (twisted-tube glueball, SU(3) analogue conditional on SU(3) analogues of Misumi Theorems 1-3, flat tubes); **#20** planar `4++` glueball coupling (in-window 2026-12-23 01:14Z).

**Convention check.** All rStation “twist windows” #2/#11 are **strong-coupling fixed-spacing** windows (`beta_W` small, lattice spacing fixed, torus arbitrary), proved by LSI/Bakry-Émery/Dobrushin-type gluing; their “twists” in the purity/transfer papers (#4/#11) are Grover symmetry twists / electric-flux sectors used to certify finite-system uniqueness, not magnetic 't Hooft flux through a compact `T^2`, and not our principal-box electric flux sectors with `N->infty` scaling. Their constants `1/8=0.125`, `9/56=0.160714286` are far below both the 4D crossover (`beta_eff=O(1)`) and even the internal strong-coupling frontiers (`beta_W<=0.3626` formal / `0.539` conditional hybrid; `QUOTE` report), and rStation supplies no weak-coupling estimate for `E/H1/H2/P` or for sector-resolved principal-box thresholds. They are calibration/cross-check targets only; no import, no transfer, no overclaim.

**Credit lines required in public text (external items used/mentioned here):**
- report global external survey, `[internal archive]` and `external_research/HANDOFF.md` (internal); Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5); OpenAI, 2026 Yang-Mills Lean construction package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); L. Alpöge and E. Sussman, `Yang--Mills-LLM-experiment`, <https://github.com/ethanwsussman/Yang--Mills-LLM-experiment> (no licence file; cite only, do not copy); KITP Yang-Mills Working Group 3rd/4th statements; M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon `2611.00321v2`,`2611.00369v2` (CC-BY-4.0); A. Francescato, Hexagon `2612.00919v3`,`2612.03348v2` (CC-BY-4.0); T. Misumi, arXiv:2612.00849; rStation papers #2,#4,#6,#8,#10,#11,#14,#19,#20, <https://rstation.ai/problems/yang_mills/papers> (AI-generated; no explicit licence found; cite only); J. Piazza and H. Shen, arXiv:2610.35286; H. Shen, arXiv:2611.39042; R. Nissim, arXiv:2510.22788; T. Grover, arXiv:2611.07400; OpenAI periodic spin-one Haldane gap (Sept 24, 2026); Y. Meurice, arXiv:2612.06189; A. Francescato and others per report §7-8. Internal results cited: `research/PRINCIPAL_FLUX.md` (report), `research/TRACE_TWIST.md` (report), `research/ZERO_FLUX_TRACE.md` (report), `research/FLUX_MOMENTS.md` (report), `research/TWIST_FVC_BRIDGE.md` (report), `research/TWIST_ERROR.md` (report), `research/TWIST_SERIES.md` (report), `research/PRINCIPAL_BOX_ATTACK.md` (report), `research/TORON_PRINCIPAL.md` (report), `research/FLUX_GAP_STRING_TENSION.md` (report), `research/TWIST_RG_WEAK_ATTACK.md` (report), `[internal archive]` (Opening 4 platoon), `[internal archive]` (public report), `[internal archive]` (TORON_POTENTIAL), `[internal archive]` (external survey).

---

## 6. Bridge: transferable lemmas, exact implications, consumer chains

### 6.1 Transferable Lemmas L1-L3

**L1 (master flux-vacuum-twist inequality and sharp cubic LP; `PROVED` finite `N`, `PROVED-CONDITIONAL` under (P_sec)).** At any principal box with centre `Z_2^3`,
\[
(B^\circ)\iff z+\phi\le\delta\iff 1+z\le e^c p_0=\frac{e^c}{8}\sum_k r_k,
\]
with exact cubic polytope (0.2) and sharp LP certificate (0.3). *Transfer:* any twist-RG or analytic bound supplying class-wise `(a_1,a_2,a_3)` and neutral bound `A` is converted with zero loss into `(B°)` by solving the 7-constraint LP; no min-twist aggregation is needed. In the single-cubic contract at threshold `c=x_*` (`report`), the same exact identity holds with `delta_* = e^{x_*}-1` and `r_nec=(1-delta_*)/(1+delta_*)`; replacing `min r_k` by the weighted sum `1+3r_1+3r_2+r_3` strictly enlarges the certified region whenever the three twist classes are unequal.

**L2 (additive flux-vacuum gap/multiplicity budget and frontier; `PROVED` in the positive centre-graded spectral class).** `sum_h d_h m_h e^{-eps_h}<=delta`, `d=(1,3,3,1)`, necessary and sufficient for a diagonal positive centre-graded spectrum with those bottom shells. *Consequences:* (i) with neutral `m0=1` and weight-1 flux `m1=1`, the frontier `e^{-eps0}+3e^{-eps1}=delta` forces `eps1>=log(9/(2delta))=10.51493` at `eps0=log(3/delta)`; (ii) `m=(3,1,2,4)` equal-gap threshold `L+log16=11.78344` reproduces report `j=16`; (iii) free rotor bottom-shell budget `8.96869=73,467 delta` at `beta_eff=1`. *Transfer:* any sector-resolved spectral or reduced-model candidate for Opening 1/4 must satisfy this joint budget; independent checking of neutral and flux gaps separately is insufficient when both are present.

**L3 (sector-resolved two-time moment identity and exact `E`-feasible cubic set; `PROVED`).** `b=-log R_2+log(sum_e Z_e(n)^2/Z(2n)) >= -log R_2`, with `R_2=(1/8)sum_k r_k^2 = sum_e p_e^2 = p_0^2+(P_1^2+P_2^2)/3+P_3^2`. For positive diagonal sector-rank-one spectra, the four-torus `E` budget is exactly `sum_i w_i[-log R_2(p^{(i)})]<=2/137`, giving orbit-resolved `q` thresholds (`q_0=9.132425e-4, 9.129642e-4, 9.128847e-4` for `c=1,3,7`). *Transfer:* (i) this is the sharp algebraic necessary condition any FVC/twist-moment data must obey; (ii) the defect term is exactly the within-sector multiplicity penalty that `TWIST_FVC_BRIDGE` identifies as indispensable - twist moments alone never certify `E` without rank-one/effective-multiplicity control (sharpened by the exact `Z_2` saturation vs multi-level counterexamples).

### 6.2 Consumer chain map (downstream target moved / remains open)

| Adjacent opening / consumer | What report moves | Exact implication / constant | Status after this work |
|---|---|---|---|
| Opening 4/1 (principal-box/toron flux-vacuum thresholds; report, report, report..037) | Replaces independent shell gap checks by sharp additive budget (L2); adds frontier constants and free-rotor bottom-shell budget | `eps1>=10.51493` at `eps0=log(3/delta)`; `log(8/delta)=11.183800`; `log(16/delta)=11.783441`; free shell `8.96869=73,467delta` | Reduced-model benchmarks strengthened; actual `(B_tun)`/`Omega` at crossover still `OPEN` |
| Opening 6 (zero-free -> `B°`; Herglotz/transport) | Exact target is linear in `(z, r_1,r_2,r_3)` via L1, not a min-twist strip; `S_3` shows need neutral trace control | `(1+z)<=e^c(1+3r_1+3r_2+r_3)/8`; LP (0.3) | Actual zero-free transport input `OPEN`; target clarified |
| Opening 5/FVC & TWIST_RG (`TWIST_FVC_BRIDGE`, `TWIST_ERROR`, `ZERO_FLUX_TRACE`, `FLUX_MOMENTS`) | Gives exact target inequality and class-weighted certificate; exact rank defect decomposition; sharp `R_2` cubic region | (0.1), (0.3), (3.2)-(3.3); `eta_*` ideal budget unaffected (`QUOTE` 4.865e-4) | Missing actual Wilson RG/intertwining estimate remains `OPEN`; no new η bound claimed |
| Wall bridges / FT-W (`report`, sector-neutral/FT-W repair) | Explicit 2D reflection-positive finite-group model where all twist data are perfect (`S_3`: `p0=1,r=1`) while `X>c`; exact total-trace split by sectors | `z+phi0+phi1+phi2+phi3 <= delta`; L2 | Confirms total neutral/thermal trace is indispensable; actual Wilson FT-W/SC-W `OPEN` |
| Opening 26 (gauge compression / physical torons) & finite-lattice testbeds | Exact finite-group 2D transfer formula (4.1), full benchmark table `Z_2,Z_3,Z_4,Z_2xZ_2,S_3,D_4`, convention audit electric flux vs twist vs magnetic 't Hooft flux | Table §4.3; `Z_2` saturation, `Z_4` non-cubic classes, `Z_2xZ_2` kernel blindness, `S_3` twist blindness | Benchmarks `PROVED`/`NUMERICAL`; no actual 4D Wilson input |
| External adaptation (Misumi, rStation; report) | Exact convention/quantifier audit; numeric `omega_0(N)` checks | `N omega_0 -> pi`, `omega_0->0`; fixed-`N` weak coupling vs principal `N->infty`; rStation windows `1/8,9/56` strong-coupling only | No external input to `E/H1/H2/P`; `OPEN` |

### 6.3 Bottom line / blockers

* **Verdict:** exact finite-`N` sector-resolved flux/twist theory and finite-group 2D benchmarks delivered; all claims labeled; no a breakthrough/actual-Wilson claim. **Key math result:** master inequality (0.1), cubic tetrahedron/LP (0.2)-(0.3), additive flux-vacuum gap budget (0.4) and frontier `log(9/(2delta))=10.51493`, exact moment identity (3.2) with cubic `R_2` feasible set (3.3), and finite-group transfer formula (4.1) with benchmark table including `S_3` twist-blindness and `Z_2` saturation.
* **OPEN blockers:** actual Wilson `Z_e(n)`, `r_k`, gaps, `z,phi` along principal tuning `beta_N->infty` are unknown; `(P_sec)` is unproved; no external theorem (Misumi fixed-`N` weak coupling; rStation strong coupling) supplies them; finite-group 2D examples are not 4D Wilson counterexamples; no Lean formalization here (pure-stdlib reproducibility only); no independent audit of our report yet within the wave.
* **Reproducibility:** `[internal archive]` → `checks.log` (74 PASS / 0 FAIL); all tables and constants above are reproduced by that file.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
