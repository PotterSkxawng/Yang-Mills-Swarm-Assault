# Multi-plaquette SU(2) Wilson block density: a sharp Hölder improvement of the bounded-action floor

## Integrator card

- **Exact claims/labels:**
  1. `PROVED` (finite volume, exact; 4D periodic torus of side length `>=2`, any block `B`, any fixed boundary configuration): for `N_P=N_P(B)` plaquettes touching the block links and any product-Haar block integral, every plaquette character `x_p=1/2 Tr U_p` is marginally Haar; generalized Hölder with `N_P` exponents gives `e^{-beta N_P} <= Z_B <= Z_single(beta N_P) < 1`, where `Z_single(s)=e^{-s} 2 I_1(s)/s`. Consequently the exact worst-case conditional density ratio obeys
     `rho_min(B) >= e^{-2 beta N_P}/Z_single(beta N_P) = e^{-beta N_P} (beta N_P)/(2 I_1(beta N_P)) =: rho_imp > e^{-2 beta N_P}`.
     The bounded-action floor `e^{-2 beta N_P}` is therefore **never sharp**; the universal improvement factor `R(s)=rho_imp/e^{-2s}=e^s s/(2I_1(s))=1/Z_single(s)` satisfies `R(s)>1` for all `s>0`, `R(s)->1+` as `s->0+` (`1+s+3s^2/8+...`), and `R(s)~sqrt(pi/2) s^{3/2}` as `s->infinity`.
  2. `PROVED` (marginal sharpness): the bound `Z_B<=Z_single(beta N_P)` is equality in the abstract perfectly-correlated (comonotonic) plaquette model with all `N_P` plaquette holonomies equal to one Haar variable, and is strict for independent plaquettes (`Z_single(beta)^{N_P}<Z_single(beta N_P)` for `N_P>=2`). Thus the improvement is optimal using only one-plaquette Haar marginals.
  3. `PROVED` (finite-volume corollary): exact cube count `N_P(n)=6 n^2(n+1)^2 <= 24 n^4` gives, for every cube block, `rho_min(B) >= e^{-beta N_P} beta N_P/(2 I_1(beta N_P))`; the worst-case exponent improves only by a negative logarithmic prefactor, `log(1/rho_min) <= 2 beta N_P + log Z_single(beta N_P) < 2 beta N_P` (asymptotically `2 beta N_P - (3/2)log(beta N_P)+ (1/2)log(pi/2)+o(1)`), so the inverse-scale exponential `kappa=infinity` worst-case consequence is unchanged.
  4. `OPEN` (actual 4D SU(2) Wilson): actual quantile/density floor `(Q-floor)`, `(LF-mass)`, `(GC)+(CC)`, `(I1)`, `(H-OPE-ext)`, exact coincident subtraction, `(I2)`, `E`, Ward/F3, scalar/frame Wightman reconstruction and mass gap remain unproved. This is a finite-volume worst-case lower-bound refinement, not a Wilson density-floor theorem.
- **Scope:** finite-volume SU(2) Wilson action on a 4D periodic torus with side length at least 2 in every direction (so every plaquette has four distinct oriented links); arbitrary block of vertices (in particular an `n'^4` cube); arbitrary fixed boundary links; product Haar on the block links. The abstract comonotonic/independent plaquette couplings are model-level sharpness statements, not actual Wilson block geometries.
- **Constants:** `Z_single(s)=e^{-s} 2I_1(s)/s = e^{-s} sum_{k>=0} (s/2)^{2k}/(k!(k+1)!)`; `rho_imp = e^{-beta N_P} beta N_P/(2 I_1(beta N_P)) = e^{-2 beta N_P} R(beta N_P)`; `R(s)=e^s s/(2I_1(s))`; `e^{-beta N_P} <= Z_B <= Z_single(beta N_P) < 1`; `R(s)~sqrt(pi/2)s^{3/2}`; `N_P(n)=6n^2(n+1)^2`: `N_P(1)=24, N_P(2)=216, N_P(3)=864, N_P(4)=2400`; `N_P(n)<=24n^4` with equality iff `n=1`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (this package).
- **One-line public summary:** A generalized Hölder inequality on plaquette marginals strictly improves the finite-volume SU(2) Wilson block density floor from `e^{-2 beta N_P}` to `e^{-beta N_P} beta N_P/(2 I_1(beta N_P))`, with exact sharpness in the comonotonic plaquette coupling and unchanged worst-case exponential exponent.
- **Opening exploited:** the exact single-plaquette finite-volume audit (`Z(beta)=e^{-beta}2I_1(beta)/beta`, exact worst conditional density `rho_min=e^{-beta}beta/(2I_1(beta))`, `e^{-2beta}<rho_min<e^{-beta}`) and the open multi-plaquette/Haar-mean refinement question left by the campaign scout; the inherited block count `N_P=6n^2(n+1)^2` and bounded-action floor `rho_B>=e^{-2beta N_P}`.
- **Ledger item moved:** C14-L6 (exact finite-volume density/OPE tests and free-QFT counterexamples), adding a new exact multi-plaquette density theorem and resolving the open "does any multi-plaquette/Haar-mean refinement beat `e^{-2beta N_P}`?" test; only a finite-volume constant/prefactor refinement for C14-L1, no change to its actual-Wilson `OPEN` leaves.

---

## 1. Opening exploited -> result -> ledger status change

The campaign's finite-volume density test had an exact single-plaquette computation: for an isolated Wilson plaquette with `x=1/2 Tr U`, Haar `U`, and `S=beta(1-x)`, `Z(beta)=e^{-beta}2I_1(beta)/beta`, and the worst conditional density is `rho_min=e^{-2beta}/Z(beta)=e^{-beta}beta/(2I_1(beta))`, which satisfies `e^{-2beta}<rho_min<e^{-beta}`. The block-level finite-volume theorem used the cruder action-range bound `e^{-2beta N_P}<=rho_B<=e^{2beta N_P}`, where `N_P` is the number of plaquettes touching the integrated block links, and the scout left open whether any multi-plaquette or Haar-mean refinement could beat `e^{-2beta N_P}`.

This report answers that question affirmatively with a universal exact bound. For any block with `N_P` plaquettes, the product of `e^{beta x_p}` over touching plaquettes is bounded by generalized Hölder using only the one-plaquette Haar marginals. The resulting partition-function bound `Z_B<=Z_single(beta N_P)` is strict (`<1`) and yields `rho_min(B)>e^{-2beta N_P}` with an explicit factor `R(beta N_P)=1/Z_single(beta N_P)>1`. The bound is sharp in the abstract comonotonic coupling and is strict for independent plaquettes. The leading exponential `2beta N_P` is unchanged, so the finite-volume `kappa=infinity` worst-case consequence remains intact. Ledger C14-L6 gains a new exact finite-volume theorem and the open multi-plaquette refinement test is resolved; C14-L1's actual-Wilson leaves remain `OPEN`.

## 2. Theorem (multi-plaquette Hölder density floor)

Let `T_4=(Z/MZ)^4` with `M>=2` in each coordinate, `beta>=0`, and let `B` be any subset of vertices. Let `U_B` be the set of fine links with at least one endpoint in `B`, with all complement links fixed. Let `P_B` be the set of plaquettes containing at least one link of `U_B`, put `N_P=|P_B|` (for a nonempty block, `N_P>=1`), and let `U_B` be distributed by product Haar over the links in `U_B`. Write `x_p(U_B)=1/2 Tr U_p in [-1,1]` and `S_B=beta sum_{p in P_B}(1-x_p)`. Define
`Z_B = integral exp(-S_B(U_B')) dU_B'`, and `rho_B(U_B)=exp(-S_B(U_B))/Z_B`.

**Theorem (PROVED, finite volume).**
1. Each `x_p`, `p in P_B`, is marginally Haar on SU(2) under the product-Haar law of `U_B`, for every fixed boundary condition. In particular `E[x_p]=0`.
2. `e^{-beta N_P} <= Z_B <= Z_single(beta N_P) < 1`, where `Z_single(s)=e^{-s}2I_1(s)/s`.
3. For every `U_B`,
`rho_B(U_B) >= e^{-2beta N_P}/Z_B >= e^{-2beta N_P}/Z_single(beta N_P) = e^{-beta N_P} (beta N_P)/(2 I_1(beta N_P)) =: rho_imp(beta,N_P) > e^{-2beta N_P}`.
4. The improvement factor `R(s)=rho_imp/e^{-2s}=e^s s/(2I_1(s))=1/Z_single(s)` satisfies `R(s)>1` for all `s>0`, `R(s)=1+s+3s^2/8+O(s^3)` as `s->0+`, and `R(s)~sqrt(pi/2)s^{3/2}` as `s->infinity`.
5. The upper bound `Z_B<=Z_single(beta N_P)` is sharp in the class of joint laws with Haar plaquette marginals: it is an equality when all `N_P` plaquette holonomies equal one Haar variable; for independent plaquettes it is strict (`Z_single(beta)^{N_P}<Z_single(beta N_P)` for `N_P>=2`).

**Proof.**
(1) Pick a plaquette `p in P_B` and a link `e in p` with `e in U_B` (exists by definition of `P_B`). The plaquette holonomy is `U_p=A U_e^{s} B` with `s in {+1,-1}` and `A,B` fixed SU(2) matrices depending on the other links (the four oriented links of a plaquette are distinct because `M>=2`; in particular `U_e` occurs exactly once). Conditioning on all links in `U_B` except `U_e`, the map `U_e -> A U_e^{s} B` pushes Haar measure on SU(2) to Haar measure on SU(2) (left/right translation and inversion preserve Haar). Hence `U_p` is Haar, so `x_p` has the single-plaquette law.

(2) First, `S_B>=0`, so `Z_B<=1`; Jensen with `E[S_B]=beta sum_p (1-E[x_p])=beta N_P` gives `Z_B>=e^{-beta N_P}`. For the upper bound, write
`Z_B=e^{-beta N_P} E[prod_{p in P_B} e^{beta x_p}]`.
Apply generalized Hölder with `N_P` exponents to the `N_P` nonnegative functions `e^{beta x_p}`:
`E[prod_p e^{beta x_p}] <= prod_p (E[e^{N_P beta x_p}])^{1/N_P}`.
By (1), every factor `E[e^{N_P beta x_p}]=E[e^{N_P beta x}]` with `x` one Haar plaquette character, so the product is `E[e^{N_P beta x}]=e^{N_P beta}Z_single(beta N_P)`. Multiplying by `e^{-beta N_P}=e^{-N_P beta}` gives `Z_B<=Z_single(beta N_P)`. Finally `Z_single(s)=E[e^{-s(1-x)}]<1` because `x<=1` a.e. and `x<1` on a set of positive Haar measure.

(3) From `Z_B<=Z_single(beta N_P)` and positivity, `rho_B(U_B)>=e^{-2beta N_P}/Z_B>=e^{-2beta N_P}/Z_single(beta N_P)`. Since `Z_single(s)=e^{-s}2I_1(s)/s`, the middle expression equals `e^{-beta N_P} beta N_P/(2I_1(beta N_P))`, and `Z_single(s)<1` gives the strict inequality over `e^{-2beta N_P}`.

(4) `R(s)=1/Z_single(s)>1`. The series `2I_1(s)/s=sum_{k>=0}(s/2)^{2k}/(k!(k+1)!)=1+s^2/8+O(s^4)` and `e^{-s}=1-s+s^2/2+O(s^3)` give `Z_single(s)=1-s+5s^2/8+O(s^3)` and hence `R(s)=1+s+3s^2/8+O(s^3)`. The large-`s` asymptotic `I_1(s)~e^s/sqrt(2pi s)` gives `Z_single(s)~sqrt(2/pi)s^{-3/2}` and `R(s)~sqrt(pi/2)s^{3/2}`.

(5) Equality in generalized Hölder holds iff the positive functions `e^{beta x_p}` are all proportional a.e., hence `x_p=x_{p'}` a.e., which occurs when all plaquette holonomies are equal. In that model the expectation is literally `E[e^{N_P beta x}]=e^{N_P beta}Z_single(beta N_P)`, so `Z_B=Z_single(beta N_P)` and `rho_min=rho_imp`. For independent plaquettes, `Z_B=Z_single(beta)^{N_P}` and the Hölder inequality is strict because the functions `e^{beta x_p}` are not a.s. equal. ∎

## 3. Corollaries and exact finite-volume test table

For a cube block of `n'^4` sites in the 4D torus, the inherited exact count is `N_P(n')=6 n'^2(n'+1)^2<=24 n'^4` (`N_P(1)=24`, equality in the crude bound only at `n'=1`). Theorem 3 therefore reads
`rho_min(B) >= exp(-beta N_P) (beta N_P)/(2 I_1(beta N_P))`
for every cube block and every boundary condition. In the worst case `log(1/rho_min)<=2 beta N_P+log Z_single(beta N_P)<2 beta N_P`, with asymptotic `2beta N_P -(3/2)log(beta N_P)+(1/2)log(pi/2)+o(1)`. Since `N_P~6n'^4~6 L^4 a^{-4}` and `beta~beta_W`, the leading `a^{-4}` exponential remains, so this theorem sharpens only the exact finite-volume constant/prefactor (and proves strict looseness of the bounded-action bound for every block), not the `kappa=infinity` exponent. It does **not** prove or refute the actual-Wilson quantile floor `(Q-floor)`; that and all analytic leaves remain `OPEN`.

Exact rational Bessel/exponential brackets and sample values are logged in `checks.log` (Section C). Selected exact-bracket sample rows (`rho_old=e^{-2beta N_P}`, `rho_improved=e^{-2beta N_P}R(beta N_P)`):

| `beta` | `N_P` | `s=beta N_P` | `Z_single(s)` | `R(s)=1/Z_single(s)` | `rho_old` | `rho_improved` lower |
|---:|---:|---:|---:|---:|---:|---:|
| `1/10` | `1` | `1/10` | `0.90596893618` | `1.103790605` | `0.8187307531` | `0.9037073131` |
| `1/10` | `24` | `12/5` | `0.17373424057` | `5.755917755` | `0.0082297470` | `0.0473697472` |
| `1/2` | `24` | `12` | `0.01857738322` | `53.828894437` | `3.775135e-11` | `2.032113e-9` |
| `1` | `1` | `1` | `0.41582083070` | `2.404881926` | `0.1353352832` | `0.3254653765` |
| `1` | `24` | `24` | `0.00667867827` | `149.730224921` | `1.425164e-21` | `2.133901e-19` |
| `2` | `1` | `2` | `0.21526928925` | `4.645344459` | `0.0183156389` | `0.0850824516` |
| `2` | `24` | `48` | `0.00238039634` | `420.098107789` | `2.031093e-42` | `8.532582e-40` |

The complete check suite is deterministic, pure Python 3 stdlib, and reports `TOTAL PASS=101 FAIL=0`.

## 4. Sharpness, independent plaquettes and scope

The abstract comonotonic model in Theorem 5 saturates the Hölder bound, so no argument using only one-plaquette Haar marginals can improve the factor `R`. Independent plaquettes satisfy strict inequality, and actual 4D blocks have overlapping links (each link lies in at most six plaquettes), so the Hölder bound is expected to be loose for actual correlated block measures; we do not claim it is exact for cube blocks. All finite-volume statements in this report are worst-case lower bounds over boundary conditions and block configurations; they do not assert that the actual Wilson RG weight or atom-mass quantile equals this worst-case bound. Actual 4D SU(2) Wilson `(I1)`, `(Q-floor)`, `(LF-mass)`, `(GC)+(CC)`, `(H-OPE-ext)`, exact coincident subtraction, `(I2)`, `E`/Hypothesis 10.16, Ward/F3, scalar/frame `E1`, Wightman reconstruction and mass gap remain `OPEN`; Clay remains open.

## 5. Reproducibility and exact labels

- Run `python3 checks.py > checks.log 2>&1`; pure Python 3 stdlib (`fractions`, `math`, `sys`), deterministic, reads no external files. Sections A-F check exact series identities, generalized Hölder finite-sum instances (including equality and strict controls), exact Bessel/exponential brackets for sample `(beta,N_P)`, strict improvement over `e^{-2beta N_P}`, comonotonic equality and independent strictness, the `N_P` table, and scope exponents.
- **PROVED:** Theorem 1-5 (finite-volume, exact) and the cube-block corollary; rational bracket certificates at the sample points in `checks.log`.
- **MODEL / sharpness:** comonotonic plaquette coupling equality model and independent-plaquette strict comparison (abstract couplings with Haar marginals), not actual 4D block geometries.
- **OPEN:** all actual-Wilson analytic inputs listed above.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
