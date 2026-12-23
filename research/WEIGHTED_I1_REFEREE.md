# report - R2 Referee/Replication: Opening 32 (R10 weighted `(I1')_varpi`)

**Slot:** report (R2 Referee/Replication) · **Wave:** report · **Date:** 2026-12-23
**Scope:** independent replication of the strongest Opening-32 results (report, report, report, report), primary-source statement fidelity against Smith `sec05.tex`, `sec06.tex`, `sec07.tex`, and statement-fidelity triage of the report external comparators (`arhancanli`, da Silva Jr, Shoal/an external public claim OPE scope).
**Reproducibility:** pure Python stdlib, from scratch (not a rerun of prior checkers): `the working archive` -> `the working archive`, **509 passed, 0 failed**.

---

## 0. Verdict card

| # | Claim / target | Independent replication here | Verdict |
|---|---|---|---|
| 1 | Weighted pointwise `(I1')_varpi`: exact admissibility classification | Theorem 2.2 of report independently derived and exact-checked: for `H`-measurable nonnegative `w` on `F_j`-atoms (`H <= F_j`), `w` is `(C,j)`-admissible iff `w_Z <= C min{nu(A): A F_j-atom, A subset Z}` for every `H`-atom `Z`; optimal `C_opt = max_Z w_Z/min_{A subset Z} nu(A)`. For `H=F_j`: iff `w(A) <= C nu(A)`; maximal weight `w_*(A)=nu(A)` with `C=1`; all admissible weights satisfy `w <= C w_*`. | `PROVED` finite (exact brute-force checks) |
| 2 | Atom-mass density floor criterion for prescribed Smith history weight `w_geo` | `w_geo |G_j| <= C E|h|` pointwise for all admissible `G_j=E[h|F_j]` iff `w_geo <= C w_*`, i.e. cell-mass/density floor `nu(A_j(omega)) >= c w_geo(omega)` (with cell-to-point regularity in the continuum). This is exactly Smith's missing density/operator-representative input (`s06:rem:UVL`), not supplied by averaged UVL + tower. | `PROVED-CONDITIONAL` on the density floor; floor `OPEN` for Wilson |
| 3 | Sequential weight `w_j^*` and "sequential martingale" | `w_j^*(omega)=nu(A_j(omega))=prod_{i<=j} p_i(omega)` is admissible with `C=1`, unique maximal, mean `E_nu[w_j^*]=kappa_j=sum_A nu(A)^2`. Under refinement it is a **strict supermartingale**, `E_nu[w_{j+1}^*|F_j](A)=sum_{B subset A} nu(B)^2/nu(A) <= nu(A)`, equality iff the split is deterministic - **not** a martingale. A genuine `nu`-martingale `M_j` with `E_nu M_j=1` and `M_j<=C nu` obeys `C>=1/kappa_j`; on a uniform binary depth-`j` tree `C>=2^j`. A `mu`-likelihood `Z_j=dnu_j/dmu_j` is a `mu`-martingale admissible with `C=1/delta_min`, `delta_min=min_cells mu(cell)` (needs a reference cell floor). | `PROVED` finite; continuum reference-likelihood `PROOF SKETCH WITH GAPS` |
| 4 | No coarse/geometry/positive weight | Any `H`-weight with `H` strictly coarser than `F_j` has `C_opt = max_Z w_Z/min_{A subset Z} nu(A) -> infinity` under refinement (Model B). On a non-atomic conditional law no strictly positive weight is admissible; on `K` equal cells a positive constant weight needs `C>=K`. Event-wise domination `w(Z)<=C nu_j(Z)` on a coarse union is insufficient; the spike `g=1_B/nu(B)` on a fine atom `B subset Z` defeats it (exact Fractions). | `PROVED` / `COUNTEREXAMPLE` (finite; no actual-Wilson counterexample claimed) |
| 5 | Exact channel power `sigma` and `d_C<=5` subtraction | For residual starting at weighted order `w` and channel dimension `d_C`, `Raw(d_C,w)=a^{w-7} sum_{j=0}^{N-1} s_j^{d_C-w}` (`s_j=a L^j`, `a=L^{-N}`) with exact closed forms and `sigma(d_C,w)=7-min(d_C,w)` for all `d_C>=0`, `w>=4`. For `w>=6`, the channels with `sigma>=2` are exactly `d_C in {4,5}` among nonzero channels (`{0,...,5}` if the constant channel `d_C=0` is included); `{d_C<=5}` is the unique minimal downward-closed subtraction making `sigma_max<2` (`=1`); leaving `4` gives `sigma=3`, leaving `5` gives `sigma=2`; `w=5` gives `sigma=2` after any subtraction; `w=4` gives `sigma=3`. | `PROVED` algebra (exact rational sums, `L=2,3,5,7`, `N=1..8`, `w=4..10`, `d_C=0..12`) |
| 6 | Parity `w>=7` vs `w=6`; weight-6 correction | After exact `d_C<=5` subtraction, `w=6` already gives `sigma=1<2`: critical `d_C=6` gives lattice total `beta_N a N = beta_N a log(1/a)/log L` (log power `P+1` for `(log)^P`), raw `a^{-1}N`. `w>=7` removes only this critical log (`d_C=6`: `beta_N a L(1-a)/(L-1)`), not a power of `a`; first-order `w=6` carries `L^{j+1-N}` whose critical sum is `L(1-a)/(L-1)=O(1)`, log-free. So the true threshold is `w>=6`; parity `w>=7` is a `1/log` improvement only. | `PROVED` algebra; `ERRATUM` to Smith Remark `s07:rem:IB` parenthetical and old `OPE.md` `O(beta_N)` claim |
| 7 | Partial suppression thresholds | If a `d_C` channel carries an extra coefficient factor `a^theta`, `sigma_eff=7-d_C-theta`; `d_C=4` needs `theta>1`, `d_C=5` needs `theta>0`; `d_C=6` already has `sigma_eff=1-theta<2` for `theta>=0`. | `PROVED` algebra |
| 8 | Consumer tolerance window `eta` | Smith `(FT1)` is defined for `eta in (0,1)` (`sec07.tex:1988`); the proof uses `eta in (0,min(theta,1/2))` (`sec07.tex:2202`). With `d_C<=5` subtracted and `w>=6`, the per-step `d_C=6` ratio satisfies `a s_j^{-eta}(1+log(1/s_j))^P <= C_{eta,P} a^{(1-eta)/2}` for every `eta in (0,1)`, and `a sum_j s_j^{eta-1} <= (1-L^{eta-1})^{-1} a^eta`. `eta=1` is a boundary (ratio `1` at `j=0`, critical sum `N`); `eta>1` fails; `eta<0` grows. The assignment string `eta in (0,1-1kappa]` is not in Smith or any prior Opening-32 report; it occurs only in the report assignment/manifest generator and should be retired. | `PROVED` algebra (grid checks); assignment-string `ERRATUM` |
| 9 | `(I2)`/Ward/stress conditional chain | `(H-I1-ext) + (H-OPE-ext) + exact coincident subtraction of all d_C<=5 -> sigma=1<2 -> (IB_eta) all eta in (0,1) -> (FT1) -> (FT) -> Ward/stress -> F3 -> scalar E1 -> scalar Wightman reconstruction` conditional on `E` and existence. The extended `R_nu` OPE, exact subtraction/identification, extended `(I1)`, and Smith `E`/Hypothesis 10.16 remain absent from Smith and from external work. Actual Wilson `(I1)`, `(I1')_varpi`, `(I2)`, `E`, mass gap: **`OPEN`**. | `PROVED-CONDITIONAL`; premises `OPEN` |

**Bottom line.** The Opening-32 record is mathematically sound in its exact finite/algebraic core: admissibility is exactly bounded atom-mass (likelihood) domination; a state-dependent sequential weight exists only as the maximal atom-mass weight (a supermartingale, not a martingale); no coarse/geometry weight or positive weight survives refinement; and exact `d_C<=5` subtraction is the unique minimal power-margin subtraction, with `sigma=1<2` for every residual order `w>=6` and `w>=7` buying only a log. The actual 4D Wilson inputs `(I1)`, `(I1')_varpi`, `(I2)`, `E` and the mass gap are unchanged and `OPEN`. No external comparator supplies them.

---

## 1. Primary-source anchors independently checked (`QUOTE`/`VERIFIED`)

Smith TeX read-only from `the working archive`; hashes: `sec06.tex` `adceb0c8a8dadf4a...`, `sec07.tex` `03aef63c632631cc...`.

- `sec06.tex:2574` `s06:thm:averaged-UVL`; `sec06.tex:2603`: “These are averaged bounds; no joining-scale conditional insertion norm is asserted here.”
- `sec06.tex:2852` `s06:rem:UVL`; `sec06.tex:2869-2870`: “...history-weighted local insertion norm of \eqref{s06:eq:joint-size}. The averaged estimate and the tower property do not imply it...” and “the original mass of a prescribed persistent component cannot be transferred to a normalized function after the fact.”
- `sec07.tex:1988` `(FT1)`: “There is `\eta\in(0,1)` such that...”; `sec07.tex:2098` `s07:prop:FT` assumes `(IB)` with `|\Cov_{\mu_a}(F_\pi,D_j)|\le C_{\pi,\eta}\norm\chi_{C^3} L^{(1+\eta)(j-N)}\norm{I_j}_j/\norm\chi_\infty`; `sec07.tex:2202` proof works with `\eta\in(0,\min(\theta,\frac12))`.
- `sec07.tex:2430` `s07:rem:IB`: channels of dimension at most `5` are the low parts `K_j` extracted by `P_{\le5}`; a remaining channel `d_C` contributes `\beta_N a^2 s_j^{d_C-7}` up to logs (`d_C=6`: `\beta_N a^2 s_j^{-1}`); “Summed over `j` this is `O(\beta_N a)` up to logarithms...”. `sec07.tex:2466-2468`: “This is not proved here: the dictionary of Theorem~\ref{s06:thm:ope} is closed under lower mixing with admissible components and does not contain `\mathcal R_\nu`, and that theorem itself takes the input (I1).”
- `sec05.tex:72-74` `s05:lem:low`: `\sFiveV_0=\R`, `\sFiveV_1=\sFiveV_2=\sFiveV_3=0` (confirmed by grep; constant channel `d_C=0` must be included in `d_C<=5` or killed by connectedness, `d_C=1,2,3` vanish).
- **ERRATUM (Smith remark, inherited by report/`research/OPE.md`):** `sec07.tex:2455-2456` says “had the residual started at weighted order `6`, the same count would give `O(\beta_N)` at the lattice scale and no margin.” The consistent count (`R_nu=a^6 W_6`, Ward prefactor `\beta_N a^{6-5}`, singularity `r^{d_C-10}`, shell volume `s_j^4`) gives per-step `\beta_N a s_j^{d_C-6}`; after `d_C<=5` subtraction the worst `d_C=6` total is `\beta_N a N = \beta_N a log(1/a)/log L = o(\beta_N)`, still with `sigma=1<2`. `O(\beta_N)` arises only if `d_C=5` is left unsubtracted (`\beta_N a \sum_j s_j^{-1}=\beta_N L(1-a)/(L-1)`) or by reusing the `w=7` singularity `s_j^{-1}` with prefactor `a` (double-counting the dimension shift). Smith's actual `w=7` theorem is unaffected. Independently agrees with report, report and our exact checks.

---

## 2. Independent replication: weights, density floor, sequential martingale

### 2.1 Exact admissibility duality (`PROVED`, finite)

Let `(Omega,F,nu)` be a finite filtered probability space `F_0 subset ... subset F_N`, `H subset F_j`. By Lemma 2.1, `C_eps={E[h|F_j]: E|h|<=eps}` equals all `F_j`-measurable `g` with `E|g|<=eps` (the good/bad split `h'=g 1_{|g|<=eps}`, `h''=g 1_{|g|>eps}` covers the whole ball). For an `H`-measurable weight `w>=0` (constant `w_Z` on `H`-atoms `Z`), admissible iff for every `g` in that ball `w|g|<=C` pointwise, iff
```
w_Z <= C * min_{A F_j-atom, A subset Z} nu(A)   for every H-atom Z,
C_opt(w) = max_Z w_Z / min_{A subset Z} nu(A).
```
Necessity by the spike `g=1_A/nu(A)` on the least-mass `F_j`-atom `A subset Z`; sufficiency by `w_Z|g(A)| <= C nu(A)|g(A)| <= C int_A |g| dnu`. For `H=F_j`, admissible iff `w(A)<=C nu(A)`; maximal `w_*(A)=nu(A)`, `C=1`; every admissible weight obeys `w<=C w_*`. Thus the class is exactly bounded atom-mass/likelihood weights (bounded densities over the atom-mass weight), not only the maximal one; the maximal admissible weight is unique up to constant. (`PROVED`; exact brute-force checks over rational grids in `checks.log` §1.)

### 2.2 Density floor for `(I1')_varpi` (`PROVED-CONDITIONAL` / `OPEN`)

For prescribed history weight `w_geo(omega)=prod_i varpi(g_i)`, the weighted pointwise bound `w_geo|G_j|<=C E|h|` for all admissible `G_j` holds iff `w_geo <= C w_*`, i.e.
```
nu(A_j(omega)) >= c * w_geo(omega)  on all F_j-atoms
```
(cell-mass/density floor; in the continuum, plus cell-to-point regularity/analyticity). This is precisely Smith's missing “density/operator representative and its scalar cavities” (`s06:rem:UVL`), and is not implied by averaged UVL + tower. Actual Wilson `(I1')_varpi`: `OPEN`.

### 2.3 Sequential weights: supermartingale, not martingale (`PROVED` finite; `ERRATUM` to report)

`w_j^*(omega)=nu(A_j(omega))=prod_{i<=j} p_i(omega)` (chain rule) is `F_j`-measurable, admissible with `C=1` for every state (`w_*(omega)|E[h|F_j](omega)| = |int_{A_j}h dnu| <= E|h|`), and unique-maximal. Its mean is the collision probability `kappa_j=sum_A nu_j(A)^2`; under refinement
```
E_nu[w_{j+1}^* | F_j](A) = (1/nu(A)) sum_{B subset A} nu(B)^2 <= nu(A) = w_j^*(A),
```
with strict inequality whenever `A` splits non-deterministically (checked exact: `A=1/3 -> 1/12+1/4` gives `E=5/24<1/3`; uniform split `1/2 -> 1/4+1/4` gives `E=1/4<1/2`; equality only for deterministic split). Hence `w_*` is a **supermartingale**, not a martingale; `kappa_{j+1}<kappa_j` under every non-degenerate split.

- **ERRATUM to report** (`the working archive` rows 5, §2.3 item 3, verdict paragraph, §4 row report): it calls the atom-mass weight `w_i=nu(A_i)` “a martingale under refinement (`sum_{B subset A} nu(B)=nu(A)`).” The partition identity `sum_{B subset A} nu(B)=nu(A)` is not the martingale condition; the correct identity is `sum_{B subset A} nu(B)^2/nu(A)<=nu(A)`, strict for any non-deterministic split. report (`the working archive` lines 22, 66, 98) states this correctly. report's conclusions (trivial weight only; no uniform admissible weight; `OPEN` for Wilson) are unaffected.
- **Genuine martingale no-go (`PROVED`):** if `M_j` is a `nu`-martingale with `E_nu[M_j]=1` and is admissible (`M_j(A)<=C nu(A)`), then `1=E_nu[M_j]=sum_A nu(A) M_j(A) <= C sum_A nu(A)^2 = C kappa_j`, so `C>=1/kappa_j`. On the uniform `2^j`-atom level `kappa_j=2^{-j}` and `C>=2^j`; `M_j=1` attains `C=2^j=1/kappa_j` (every atom mass `2^{-j}`). Thus no tower-normalized martingale with bounded WPD constant exists as `j->infinity`. The only martingale is the likelihood `Z_j=dnu_j/dmu_j` under a reference measure `mu`, admissible with `C=1/delta_min` (`delta_min=min_cells mu(cell)`); in the continuum `delta_min->0`, leaving only a density floor (`PROOF SKETCH WITH GAPS` for the literal continuum sup norm, finite case `PROVED/verified exact`).
- Model B event-wise counterexample (`COUNTEREXAMPLE`, exact Fractions): `p_Z=1/2`, `q=10^{-5}`, `eps=1/1000`, `C=10`; `h=(eps/q)1_B` has `E|h|=eps`, `E[h|F_j]=eps/q` on `B`, and `w(Z)=p_Z=nu_j(Z)` gives `w(Z) sup_Z |E[h|F_j]|=p_Z eps/q = 50 >> C eps=10^{-2}` (`checks.log` §1f). Atom-wise domination is required.

---

## 3. Independent replication: exact `d_C<=5` subtraction and channel power

### 3.1 Exact sums and corrected `Q` range (`PROVED`; `ERRATUM` to report range)

For residual `R_nu=a^w W_w+...`, Ward prefactor `beta_N a^{w-5}`, `W_w`-frame coefficient singularity `r^{d_C-w-4}`, shell volume `s_j^4`, per-step term `B_j=beta_N a^{w-5}s_j^{d_C-w}`; raw pairing `Raw=a^{w-7} sum_j s_j^{d_C-w}` (`S_{d_C,w}`), with exact closed forms:
```
d_C<w:  Raw = a^{d_C-7}(1-a^{w-d_C})/(1-L^{d_C-w})
d_C=w:  Raw = a^{w-7} N                         (critical, log factor N^{P+1})
d_C>w:  Raw = a^{w-7}(1-a^{d_C-w})/(L^{d_C-w}-1)
```
and `sigma(d_C,w)=7-min(d_C,w)` uniformly for `d_C>=0,w>=4`. Exact Fraction checks: 5,824 cases (`L=2,3,5,7`, `N=1..8`, `w=4..10`, `d_C=0..12`; `checks.log` §2). Critical log sums: for `(1+log(1/s_j))^P`, `P=1` is exactly `N+N(N+1)/2 log L`, and the critical `P=2` sum grows as `N^3` (numeric slope 2.75-2.79 over `N=8..32`, `NUMERICAL`); so log exponent `P+1` at `d_C=w`, `P` at `d_C<w`, and no `N`-growth at `d_C>w`.

- **ERRATUM to report §3.2 (`Q` lower bound):** report writes `Raw=a^{-sigma}Q_{d_C,w}(a)` with “`Q in [1, 1/(1-L^{-|d_C-w|})]` (or `N` at critical).” For `d_C<w` and `d_C=w`, `Q>=1` is correct; for **`d_C>w`, `Q=(1-a^{d_C-w})/(L^{d_C-w}-1)` can be `<1`** (e.g. odd `L=3,N=5,w=7,d_C=9`: `Q=7381/59049≈0.1250<1`; 1,120 cases with `Q<1` in the grid; `Q<=1/(1-L^{-|d_C-w|})` still holds). This strengthens rather than weakens the power margin and does not affect `sigma`; prior checks.py only tested the exact prefactor, not `Q>=1`, so the bad lower bound was untested. Correct range: `0<Q<=1/(1-L^{-|d_C-w|})`, with `Q>=1` only for `d_C<=w`.

### 3.2 Minimal subtraction and table (`PROVED`)

`sigma` table (`*` critical, extra `N^{P+1}`):
| `w\ d_C` | 4 | 5 | 6 | 7 | 8 | 9 |
|---|---|---|---|---|---|---|
| 4 | 3* | 3 | 3 | 3 | 3 | 3 |
| 5 | 3 | 2* | 2 | 2 | 2 | 2 |
| 6 | 3 | 2 | 1* | 1 | 1 | 1 |
| 7 | 3 | 2 | 1 | 0* | 0 | 0 |
| 8 | 3 | 2 | 1 | 0 | -1* | -1 |

- Exhaustive subset enumeration over `d_C=0..10` plus tail: for every `w in {6,7,8}`, channels with `sigma>=2` are exactly `{0,1,2,3,4,5}`, and `{0..5}` is the **unique minimal** subtraction set giving `sigma_max<2`; `sigma_max=1` after it. Among nonzero channels `d_C>=4`, the unique minimal set is `{4,5}`. Leaving `d_C=5` gives `sigma=2`; leaving `d_C=4` gives `sigma=3`. `d_C=0` (constant word, `\sFiveV_0=\R`) alone gives `sigma=7` if unsubtracted. For `w=5`, even removing all channels through `10` leaves tail `d_C>10` with `sigma=2`, so no finite subtraction gives `sigma<2`; `w=4` tail has `sigma=3`. Subtracting `d_C<=6` too gives `sigma_max=0` for `w>=7`, but still `1` for `w=6`.
- Partial suppression: exact threshold checks for `theta in {0,1/2,1,3/2,2}` confirm `sigma_eff=7-d_C-theta`, `<2` iff `theta>5-d_C` (`d_C=4: theta>1`; `d_C=5: theta>0`).

### 3.3 Weight-6 correction and `eta` window (`PROVED`; `ERRATUM` to Smith parenthetical)

- `w=6,d_C=6`: correct lattice total `beta_N a N = beta_N a log(1/a)/log L` (`raw a^{-1}N`); wrong double-counted `beta_N a sum_j s_j^{-1} = beta_N L(1-a)/(L-1)=O(beta_N)`; exact check `correct<wrong` for `N>=2`, `aN<1e-15` at `N=50` (`L=3,5,7`), while `w=6` unremoved `d_C=5` gives `beta_N L(1-a)/(L-1)=Theta(beta_N)`. First-order `L^{j+1-N}`: `sum_j L^{j+1-N}=L(1-a)/(L-1)=O(1)`, total `beta_N a L(1-a)/(L-1)`, log-free. So `w>=6` is the true threshold; `w>=7` only removes the critical log.
- `eta` transfer: for every `eta in (0,1)` and `P=0,1,2` (grid `eta=0.1,0.25,0.5,0.75,0.9`, `L=3,5,7`, `N=2,5,10,16`), per-step ratio `a s_j^{-eta}(1+log(1/s_j))^P <= C_{eta,P} a^{(1-eta)/2}`, and `a sum_j s_j^{eta-1} <= (1-L^{eta-1})^{-1} a^eta`; `eta=1` gives ratio `1` at `j=0` and sum `N`; `eta=1.2` gives ratio `a^{-0.2}>1`; `eta=0` gives `a sum s_j^{-1}=L(1-a)/(L-1)=Theta(1)`. Smith's `(FT1)` definition asks `eta in (0,1)`; proof uses `eta in (0,min(theta,1/2))`; any `eta<1` works from the `sigma=1` log bound, so the earlier report “`eta=1` interior” wording is inaccurate (corrected by report Theorem 4.1 and confirmed here). **The assignment phrase `eta in (0,1-1kappa]` has no counterpart in Smith (`sec07.tex`) or prior Opening-32 reports; it appears only in an earlier working report manifest/build script text and should be corrected to `eta in (0,1)` (Smith proof `eta in (0,min(theta,1/2))`).**

---

## 4. External comparator statement-fidelity triage (from report snapshot)

All external items are `CLAIMED`/unrefereed and **not** inputs to Smith `(I1)`, `(I1')_varpi`, `(I2)`, `E`, or the mass gap.

- **arhancanli/yang-mills-mass-gap** (created 2026-12-22T14:12:53Z, pushed 2026-12-23T02:16:50Z, latest commit `8e41987218c676a0c99f61e3ac99aa1f57d3f68e` 02:16:47Z; **no LICENSE file**, GitHub `license: null` → cite only, do not copy). Latest `paper/SUMMARY.md` (23 Dec 2026) states: “The mass gap is not proved. No outside mathematician has checked this work. It was written with AI systems.” Conditional on an external public claim 15 Nov construction; open inequality `limsup_N max_{|b-bbar|<=eps(R0)} [2 log Z(n;(2n)^3) - log Z(2n;(2n)^3)] < 0.058`, conclusion gap at least `0.035/R0`; Lean step-a one-box threshold `1/46`; threshold `0.058` not proved in Lean; transport open `0<d<=0.2575`; length bound `sigma<=4.037` (summary; older README says `sigma<4.03`), “We have no method for any of them.” Internal AI referees only. Credit: arhancanli; prior art SYLforge 0.058, an external public claim Haldane, Grover arXiv:2611.07400, Bhattacharjee et al. v4, Maloney, da Silva Jr, Francescato, Misumi.
- **J. C. da Silva Jr** Zenodo `25508176` (created 2026-12-21T23:58:47Z; DOI `10.5281/zenodo.25508176`; code MIT, docs CC-BY-4.0) and `JoseClaudioSJr/yang-mills-mass-gap-lean` (GitHub MIT): title “Yang-Mills mass gap: a Lean 4 reduction to one finite-volume inequality (seed D_ret <= 0.058)”; description states conditional Lean 4 reduction over an external public claim construction commit `c1bb5a5`; seed `D_ret(L)=2 log Z(L×(2L)^3) − log Z((2L)^4) <= 0.058` for **some even `L>=256`** at a physically bounded scale; “Open. The seed itself is not proved on the weak-coupling trajectory”; uses SYLforge purity theorem; 10,172 modules built, standard axioms; “Nobody outside the project has read the proofs yet.”
- **Statement-fidelity warning (`CLAIMED` comparators, not interchangeable):** the two “0.058” thresholds are different one-box seeds with different observables and quantifiers: arhancanli uses `2 log Z(n;(2n)^3) - log Z(2n;(2n)^3)` uniformly over a coupling window at `n=R0/a_N` along all fine lattices; da Silva uses `D_ret(L)=2 log Z(L×(2L)^3) - log Z((2L)^4)` for some even `L>=256`. Same numerical constant does not make them the same theorem; neither is proved; neither implies Smith's residual-OPE/coincident-subtraction inputs.
- **Shoal/an external public claim OPE scope:** Shoal `shoal/yang-mills-mass-gap` issues #8/#11 and an external public claim October package `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) verify an existence construction (Wightman QFT from Wilson lattice) with **no unique infinite-volume limit, no mass gap, and no residual `R_nu` OPE/stress theorem**; Alpöge-Sussman (no licence, cite only) SU(2), subsequential, one observable, no gap. None discharges Smith's `(I1)`/`(I2)` or the `d_C<=5` subtraction (also report §7). These external works are different constructions/targets and are not inputs to Opening 32.

---

## 5. Files, checks and explicit OPEN items

**Files in `the working archive`:** `REPORT.md` (this verdict card); `checks.py` (pure stdlib, from-scratch checker); `checks.log` (`509 passed, 0 failed`). Coverage: source hashes/anchors/lines and assignment-string absence; exact admissibility duality over rational grids; chain rule and supermartingale strictness; martingale `C>=1/kappa_j`; likelihood martingale; Model B spike; exact channel sums (`5,824` rational cases), `Q` range + explicit counterexample; exhaustive minimal subtraction; suppression thresholds; weight-6/7 exact totals and logs; `eta` transfer and boundary; external comparator raw metadata/phrases.

**Explicit `OPEN` items (unchanged):**
1. Actual 4D Wilson `(I1)` (joining-scale history-weighted local insertion norm) and `(I1')_varpi` for prescribed history weight `w_geo`; equivalent to a cell-mass/density floor `nu(cell)>=c w_geo`, absent from averaged UVL + tower.
2. Extended dictionary `(H-I1-ext)` containing `W_7=a^{-7}R_nu` and lower-mixing partners, with `(I1)` for the extended dictionary.
3. `R_nu`-frame-field OPE `(H-OPE-ext)`, with exact coincident subtraction/identification of all `d_C<=5` channels (`d_C=0` included or killed by connectedness, `d_C=1,2,3` zero via `s05:lem:low`) and no contact residue.
4. Smith `(I2)`/`(IB)`, Ward/stress/F3, scalar `E1`, `E`/Hypothesis 10.16 and scalar Wightman reconstruction; actual mass gap.
5. External seeds (`arhancanli`, da Silva/SYLforge, or any other) remain unproved conditional comparators; no claim of 4D SU(2) Wilson proof is made here.

**Errata issued:** (i) report calls `w_*` a martingale - it is a strict supermartingale; only reference-`mu` likelihood `Z_j` is a martingale (`C>=1/kappa_j` for normalized `nu`-martingales). (ii) report §3.2 `Q>=1` claim fails for `d_C>w` (`Q=7381/59049` at `L=3,N=5,w=7,d_C=9`); upper bound `Q<=1/(1-L^{-|d_C-w|})` remains true. (iii) Smith `sec07.tex:2455-2456` parenthetical `O(beta_N)` for hypothetical `w=6` double-counts the dimension shift; correct post-subtraction total is `beta_N a N=o(beta_N)` (`sigma=1<2`), matching earlier working reports. (iv) report assignment/manifest string `eta in (0,1-1kappa]` is a generator artifact; Smith is `eta in (0,1)` (proof `eta in (0,min(theta,1/2))`).

**Credits:** A. T. Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap, and a formal companion in Lean* (2026-11-09; Zenodo 24094979, CC-BY-4.0), TeX `sec05-07`; internal report/228/233/234 and earlier working reports/earlier working reports lineage; report external survey (`the working archive` and raw snapshot `arhancanli_summary.md`, `gh_arhancanli_*`, `zenodo_25508176.json`, `shoal_*`); arhancanli/yang-mills-mass-gap (no licence; cite only); J. C. da Silva Jr Zenodo 25508176 (code MIT, docs CC-BY-4.0); SYLforge (`yang-mills-spectral-tests`); Shoal `shoal/yang-mills-mass-gap` issues #8/#11, `yang-mills-group/YM` commit `319ecd5274...` (Apache-2.0), Alpöge-Sussman (cite only, no licence), T. Grover arXiv:2611.07400, an external public claim Haldane gap, A. Francescato Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0), T. Misumi arXiv:2612.00849, Bhattacharjee et al. v4 / `anaxia-research/4Y-M` (MIT), Maloney Zenodo 24628312 (CC-BY-4.0), Rémondière Zenodo 24287758 (CC-BY-4.0), George Zenodo 23227070 (CC-BY-4.0). No unlicensed files copied.

**Public submission:** prepared via `the release process/submit_public.py --wave report --slot report` (theme `existence`, private inbox only; integrator owns review/commit/push; `the public repository` untouched).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
