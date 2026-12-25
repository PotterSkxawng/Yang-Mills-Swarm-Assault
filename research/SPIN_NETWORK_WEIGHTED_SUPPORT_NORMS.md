# Support-indexed spin-network weighted norms, fixed-weight growth obstruction, and SU(2) weighted-norm erratum

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` finite exact / `COUNTEREXAMPLE` to support-uniform fixed canonical weights: on the `1 x k` planar plaquette-strip support `P_k` (`F=k`, `V=2k+2`, `E=3k+1`, `chi=1`), the `k` single-face spin-`j` configurations are valid orthonormal spin-network basis states. Hence for any fixed face-local weights `w_j >= 0` independent of support length, `C_w(P_k)^2 >= k * sum_{j>0} w_j^2`. For the canonical constant-1 weights `w_d = (pi^2/6 - 1)^(-1/2)/d` (`d=2j+1 >= 2`), `sum_{j>0} w_j^2 = 1`, so `C_w(P_k) >= sqrt(k) -> infinity`; exact certified bound `C_w(P_k)^2 >= (17/20) k`, e.g. `C_w(P_100)^2 >= 85`. For product-edge weights `w_spin0=1`, `w_d=1/d`, each single-face state has weight `d^(-4)`, giving `C_w(P_k)^2 >= k * sum_{d=2}^{10} d^(-8) > (4/1000) k` (`k=1000` gives `>4`). Thus no support-independent contraction constant exists for fixed face-local or product-edge weights over all connected supports.
  2. `PROVED` support-normalized weighted Plancherel repair: for each connected support `P`, on `H_P = L^2(G^{E(P)})^{V(P)}` with any orthonormal spin-network basis, weights with `C_w(P)^2 = sum_alpha w_{P,alpha}^2 <= 1` give `sum_alpha w_{P,alpha}|c_alpha(P)| <= ||w^c(P)||_2 <= ||w^c(P)||_infinity`. Consequently the normalized weighted KP norm is bounded by the `L^infinity` connected-cumulant KP norm with exact constant `1`; uniform `sup_P C_w(P) <= C` gives constant `C`. The support-normalized weighted `(CF)_SN` repair is therefore valid without any graph-size growth; fixed canonical face-local weights violate the uniform hypothesis.
  3. `PROVED` finite exact erratum: the inherited SU(2) class-function claim that `w_j = 1/d_j` (`d_j=2j+1`) has exact constant `pi/sqrt(24)` sums only even-dimensional irreps `d=2,4,6,...` (the center-odd subspace). On the full SU(2) class-function space (`d=2,3,4,...`) the exact value is `C_w = sqrt(pi^2/6 - 1) in (0.803,0.804)`, not `pi/sqrt(24) in (0.641,0.642)`; omitted odd `d>=3` contribute `pi^2/8 - 1 > 0.2336`. Likewise for `w_j = 1/d_j^2`, the full-space constant is `sqrt(pi^4/90 - 1) in (0.286,0.287)`, not `pi^2/sqrt(1440) in (0.260,0.261)` (even-d value); odd `d>=3` contribute `pi^4/96 - 1 > 0.0146`. Both corrected values remain `< 1`, and the `alpha > 1/2` admissibility threshold and `phi=sign(cos theta)` even-mode evaluations survive unchanged.
  4. `PROVED-CONDITIONAL` on standard Kotecky-Preiss/Mayer plus an `L^infinity` connected-cumulant KP bound: `(REF)_KP + support-normalized weighted (CF)_SN => (UCA*) => E`, with the repaired composite budget (or `theta_0+theta_W <= theta_* <= a/4` in the additive convention) and wrapping constants `17 C` iff `e^{-c a n_0} <= 1/16`, otherwise `32 C` sharp uniformly. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, and the mass gap remain `OPEN`.
  5. `PROVED` finite audit of inherited constants: Q8 class function `phi=(-1,1,-1,0,1)` has mean `0`, nonzero character coefficients `(-1/2, +1/2, -1/2)`, unweighted `l^1 = 3/2`, and Plancherel `mean(phi^2)=3/4`; wrapping `17`/`32` threshold arithmetic; rank-2 `X/psi` threshold differences `1/16781312`, `1/33562624`; composite budget witness `9e/100 < 1/4 < (3681/40000)e`. Inherited exact negative `6j` recoupling signs remain the finite refutation of recoupling coefficient positivity; no new recoupling computation is claimed here.
- **Scope:** finite-graph compact-group Hilbert-space algebra, exact connected-support lattice combinatorics, SU(2) class-function sums, and exact rational arithmetic. No actual 4D SU(2) Wilson estimate is proved; every actual-Wilson target remains `OPEN`. No toy or finite-model result is presented as an actual-Wilson theorem.
- **Constants:** `P_k`: `V=2k+2`, `E=3k+1`, `F=k`, `chi=1`; canonical face weights `w_d=(pi^2/6-1)^(-1/2)/d`, `sum w_d^2=1`; lower bounds `C_w(P_k)^2 >= k` (canonical face), `>= (17/20)k` (certified partial sum to `d=20`), `>= k*sum_{d=2}^{10} d^(-8)` (product-edge); corrected SU(2) `C_w^2=pi^2/6-1` vs even only `pi^2/24`; `alpha=2`: `pi^4/90-1` vs `pi^4/1440`; `pi_lo=333/106`, `pi_hi=355/113`; composite budget `theta_0+theta_W+theta_0 theta_W` witness `3681/40000`; `2/137`; `17` iff `u<=1/16`; `32`; `1/8192`, `1/4097`, `1/8194`, `1/16781312`, `1/33562624`.
- **Files:** `REPORT.md`, `CLAIM.md`, `checks.py`, `checks.log` (`SUMMARY: PASS=94 FAIL=0`, pure Python 3 stdlib, deterministic, no file reads, no network).
- **One-line public summary:** Fixed canonical spin-network weights have an unbounded weighted-Plancherel constant (`C_w(P_k)>=sqrt(k)`) over connected strip supports, while support-normalized weights give an exact constant-1 repair and the inherited SU(2) `pi/sqrt(24)` constant is corrected for omitted odd irreps.
- **Opening exploited:** prior-wave weighted Plancherel contraction theorem for spin-network Hilbert spaces and its open uniform weighted `l^2` KP bound for actual Wilson; prior-wave exact `w_j=1/d_j` SU(2) class-function truncation constants; Q8 nonabelian counterexample and weighted-norm erratum chain; support-indexed `(CF)_SN` sticker definitions and wrapping/budget constants.
- **Ledger item moved:** C10-L1 weighted spin-network norms and `(CF)_SN` specification: fixed-canonical-weight support growth obstruction proved, support-normalized weighted `l^2` repair proved with exact constant 1, inherited SU(2) weighted-norm constant corrected, and the actual-Wilson `L^infinity`/weighted connected-cumulant KP bound isolated as the remaining `OPEN` leaf.

---

## 1. Support-indexed `(CF)_SN` and why fixed weights need a support-uniform bound

Let `P` be a finite connected set of lattice plaquettes (a polymer support), `G(P)=(V(P),E(P))` its link graph, and
`H_P = L^2(G^{E(P)})^{V(P)}` the gauge-invariant Hilbert space with normalized Haar measure. Fix an orthonormal spin-network basis `{e_{P,alpha}}_alpha` of `H_P`. For a function `w^c(P;.) in H_P intersect L^infinity`, write `c_alpha(P)=<w^c(P),e_{P,alpha}>`. The unweighted coefficient norm on `P` is `||w^c(P)||_{CF,1}=sum_alpha |c_alpha(P)|`; with weights `w_{P,alpha}>=0`, define the weighted coefficient norm and the fixed-graph contraction constant

```
||w^c(P)||_{CF,w} := sum_alpha w_{P,alpha} |c_alpha(P)|,
C_w(P)^2 := sum_alpha w_{P,alpha}^2.
```

The `(CF)_SN` KP norm sums over all connected supports containing a point `x`:

```
||w^c||_{KP,a}^{w} := sup_x sum_{P ni x} ||w^c(P)||_{CF,w} e^{a|P|}.
```

The fixed-graph weighted Plancherel theorem (Cauchy-Schwarz plus Parseval plus probability measure) says that whenever `C_w(P)<infinity`,

```
||w^c(P)||_{CF,w} <= C_w(P) ||w^c(P)||_2 <= C_w(P) ||w^c(P)||_infinity.        (1)
```

For (1) to control the support-indexed KP norm by an `L^infinity` KP bound with a constant independent of `P`, one needs `sup_P C_w(P) < infinity`. The next theorem shows that natural fixed weights fail this uniformly on connected supports.

## 2. Planar strip supports and the support-growth obstruction (`PROVED`)

### 2.1 The strip `P_k`

For integer `k>=1`, let `p_i` be the unit plaquette `[i,i+1] x [0,1] x {0} x {0}` in `Z^4`, `i=0,...,k-1`, and `P_k={p_0,...,p_{k-1}}`. Its link graph has vertices `(i,y)`, `i=0..k`, `y in {0,1}`; horizontal edges `b_i=((i,0),(i+1,0))`, `t_i=((i,1),(i+1,1))` for `i=0..k-1`; vertical edges `v_i=((i,0),(i,1))` for `i=0..k`. Thus

```
V_k = 2k+2,   E_k = 3k+1,   F_k = k,   chi_k = V_k - E_k + F_k = 1.
```

Faces `p_i` and `p_{i+1}` share exactly the vertical link `v_{i+1}`, and the face-adjacency graph is the path `p_0 - p_1 - ... - p_{k-1}`, so `P_k` is connected through shared links. All vertices have degree `2` (the four corners) or `3` (`2(k-1)` interior top/bottom vertices). `checks.py` Section A verifies these identities for `k=1..12`.

### 2.2 Single-face spin-network states

Let `j>0` be a spin (`j in (1/2) Z_{>0}`), with doubled spin `m=2j` and dimension `d=2j+1=m+1 >= 2`. For each face `p_i` of `P_k`, assign spin `j` to the four boundary links of `p_i` and spin `0` to every other link of `P_k`; call this assignment `alpha_{i,j}`. At a vertex:

- degree-2 corner: the two incident links carry equal spins (`j,j` or `0,0`), giving the unique normalized invariant vector;
- degree-3 interior vertex: the three doubled spins are `(m,m,0)` up to order, satisfying the SU(2) fusion conditions `|m-m| <= 0 <= 2m` and `m+m+0` even; the invariant space in `V_j tensor V_j tensor V_0` is one-dimensional.

Thus every `alpha_{i,j}` extends to exactly one normalized spin-network basis vector (once intertwiners at all vertices are fixed with phases). Distinct edge-spin assignments are orthogonal in the product Haar basis. For fixed `k` and a finite spin set `J`, `{alpha_{i,j} : 0<=i<k, j in J}` is an orthonormal family of size `k|J|`. `checks.py` Section B verifies exact fusion feasibility for all faces and doubled spins `m=1,...,6` on `k=1..8`, distinctness, and vertex-degree counts; a corrupted assignment with a mismatched shared edge is rejected.

### 2.3 Face-local and product-edge weight growth theorem

**Theorem 2.1 (face-local growth).** Fix weights `w_j>=0` for `j>0` and assign to every single-face basis vector `alpha_{i,j}` on every strip `P_k` the weight `w_{P_k,alpha_{i,j}} = w_j`, independent of `k` and `i`; all other basis weights are arbitrary nonnegative numbers. Then for every `k>=1`:

```
C_w(P_k)^2 >= sum_{i=0}^{k-1} sum_{j>0, j in J} w_j^2 = k * S,      S := sum_{j>0} w_j^2.        (2)
```

**Proof.** `C_w(P_k)^2 = sum_alpha w_{P_k,alpha}^2` sums over an orthonormal basis; restricting to the `k` single-face states for each `j in J` gives the lower bound. The weights are prescribed independent of `i,k`, so each `w_j^2` occurs `k` times. Let `|J| -> infinity` for all spins if needed. QED.

**Corollaries (exact).**
- *Canonical constant-1 face weights.* Choose `w_j = c/d_j` with `d_j=2j+1 in {2,3,4,...}` and `c=(pi^2/6 - 1)^(-1/2)`, so `sum_{j>0} w_j^2 = c^2 sum_{d=2}^infinity d^(-2) = 1`. Then (2) gives `C_w(P_k)^2 >= k` and `C_w(P_k) >= sqrt(k)`; `sup_k C_w(P_k) = infinity`. Exact finite partial certificate with `d<=20`: `sum_{d=2}^{20} d^(-2) = 6461500533271921/10838475198270720 > (17/20)(pi_hi^2/6 - 1)` with `pi_hi=355/113`, hence `C_w(P_k)^2 > (17/20) k` and `C_w(P_100)^2 >= 85`, `C_w(P_100) >= sqrt(85) > 9.219`.
- *Product-edge weights.* Assign each edge of spin `0` weight `w_0=1` (the unique trivial tensor factor) and each edge of spin `j` weight `w_j=b/d_j` (`d_j=2j+1>=2`). A single-face state has four excited edges and `E_k-4=3k-3` trivial edges, so its product weight is `(b/d_j)^4` and its squared weight is `b^8 d_j^(-8)`. Thus

```
C_w(P_k)^2 >= k * b^8 * sum_{d=2}^infinity d^(-8),      sum_{d=2}^infinity d^(-8) = zeta(8) - 1 > 2^(-8) = 1/256 > 0.
```

For `b=1`, the certified partial sum `sum_{d=2}^{10} d^(-8) = 6631044162489839450248417/1626313721561225625600000000 > 4/1000`, so `C_w(P_k)^2 > (4/1000) k` (`k=1000` gives `>4`), hence `C_w(P_k) -> infinity`. If the trivial-edge weight is instead `w_0 != 1`, the formula is multiplied by `w_0^{2(3k-3)}`, and the growth conclusion holds whenever `|w_0|>=1`; under tensor-product normalization one sets `w_0=1`.
- *General face weights.* Any `S=sum w_j^2 > 0` gives unbounded `C_w(P_k) >= sqrt(kS)`. Measurements `checks.py` Section C verify the exact rational ratios and monotone linear growth for `k=1..20` and `k=1000`.

**Interpretation.** The weighted Plancherel theorem (1) is a fixed-graph statement. The canonical weights that normalize the single-site SU(2) class-function expansion (`C_w=1` for one loop) do **not** have a support-uniform contraction constant when applied to the spin-network basis on all connected supports: on an arbitrary long strip `C_w(P_k)>=sqrt(k)`. Thus a claim "use the canonical weights to get `(CF)_SN` with constant 1 on the lattice" is false as stated; fixed weights are not support-uniform. This is a norm-theoretic obstruction, not an actual-Wilson dynamics counterexample.

## 3. Support-normalized weighted Plancherel repair (`PROVED`)

For each connected support `P`, choose weights `w_{P,alpha}>=0` on the orthonormal spin-network basis of `H_P` such that

```
C_w(P)^2 = sum_alpha w_{P,alpha}^2 <= 1,       (for instance = 1).
```

Then (1) gives, for every `w^c(P;.) in H_P intersect L^infinity`,

```
||w^c(P)||_{CF,w} <= C_w(P) ||w^c(P)||_2 <= ||w^c(P)||_infinity.        (3)
```

Summing (3) over connected supports containing `x` with the KP factor gives the **normalized weighted KP inequality**

```
sup_x sum_{P ni x} ( sum_alpha w_{P,alpha}|c_alpha(P)| ) e^{a|P|}
    <= sup_x sum_{P ni x} ||w^c(P)||_infinity e^{a|P|}.        (4)
```

More generally, if `sup_P C_w(P) <= C < infinity`, the right side is multiplied by `C`. Conversely, the fixed canonical face weights of Section 2 have `sup_P C_w(P)=infinity` by Theorem 2.1.

**Consequences for the `(CF)_SN` chain.**
1. The support-normalized weighted `l^2` definition removes the basis-dependent unweighted `l^1` pathology and the support-growth pathology simultaneously: it is bounded exactly by the `L^infinity` KP norm of the connected cumulant activities with constant `1`.
2. Hence `(REF)_KP + normalized weighted (CF)_SN => (UCA*)` by the activity triangle inequality with the same budget as the `L^infinity` connected-cumulant bound; composing with KP wrapping gives `(UCA*) => E`. All of this is `PROVED-CONDITIONAL` on standard KP/Mayer algebra; the remaining actual-Wilson analytic input is an `L^infinity` (or direct weighted) KP bound on the connected spin-network cumulants of the RG-evolved terminal density relative to a fixed KP-small reference.
3. The log-budget conversion factor of the finite-group threshold analysis is not needed for the normalized theorem in its exact constant-1 form; for a uniform unnormalized `C_w(P)<=C` the factor `C` enters explicitly. The composite budget `theta_0+theta_W+theta_0 theta_W <= a/4` (or additive `theta_0+theta_W <= theta_* <= a/4` where that convention is used) and the wrapping `17`/`32` constants are re-audited in Section 5.

`checks.py` Section D verifies exact rational Cauchy-Schwarz `(sum w|c|)^2 <= (sum w^2)(sum c^2)` on a `5^4` coefficient grid, L2 sharpness equality at `c=w`, exact normalized weights `sum w^2=1` for several rational families, and the toy KP inequality.

## 4. SU(2) weighted-norm erratum (`PROVED` finite exact)

For SU(2), irreps are labelled by spins `j=0,1/2,1,3/2,...`, with dimensions `d_j=2j+1 in {1,2,3,...}` and characters orthonormal in `L^2(SU(2))`. The nontrivial character-basis weighted norm for a class function `f=sum_{d>=2} a_d chi_d` is `sum_{d>=2} w_d |a_d|`, and for nonnegative weights with `C_w^2=sum_{d>=2} w_d^2 < infinity` the exact `L^2-to-l^1` constant is `C_w` (sharp by choosing `a_d` proportional to `w_d`).

The inherited claim for `w_j = 1/d_j` (`d_j=2j+1`) stated the exact constant as `pi/sqrt(24)`. That evaluates

```
pi^2/24 = sum_{k=1}^infinity 1/(2k)^2,
```

which sums only the even dimensions `d=2,4,6,...` (equivalently the center-odd subspace of class functions `f(-g)=-f(g)`, which contains `phi=sign(cos theta)` since its odd-d coefficients vanish). The full SU(2) class-function space has `d=2,3,4,...`, so the correct exact values are:

```
w_d = 1/d:        C_w^2 = sum_{d=2}^infinity 1/d^2 = pi^2/6 - 1 in [0.6448469, 0.6449344],
                  C_w in (0.803, 0.804);
                  even-d only:  pi^2/24 in [0.4112117, 0.4112336], C_w in (0.641, 0.642);
                  omitted odd d>=3: pi^2/8 - 1 in (0.2336, 0.2338).

w_d = 1/d^2:      C_w^2 = sum_{d=2}^infinity 1/d^4 = pi^4/90 - 1 in [0.08229, 0.08233],
                  C_w in (0.286, 0.287);
                  even-d only: pi^4/1440 in [0.06764, 0.06765], C_w in (0.260, 0.261);
                  omitted odd d>=3: pi^4/96 - 1 in (0.0146, 0.0147).
```

Exact rational certificates use `pi_lo=333/106`, `pi_hi=355/113`:
`S_all2 - S_even2 = pi^2/8 - 1` and `S_all4 - S_even4 = pi^4/96 - 1` identically; `0.4112336 < 0.6448469` with gap `>0.2336`, and `0.06765 < 0.08229`. `checks.py` Section E certifies all intervals and identities. The qualitative statements `<1`, admissibility `alpha>1/2` for `w_d ~ d^{-alpha}`, and the `phi=sign(cos theta)` even-mode truncation/tail evaluations (whose odd coefficients are zero) are unchanged. Partial-cutoff constants should read `C_D^2 = sum_{d=2}^{D} d^{-2}` (not `H_M^{(2)}/4` unless the cutoff is restricted to even `d=2M`).

## 5. Inherited constant audit and conditional chain (`PROVED` finite / `PROVED-CONDITIONAL`)

- **Q8 weighted-norm seed.** `Q8` classes `({1},{-1},{+-i},{+-j},{+-k})` have sizes `(1,1,2,2,2)`; `phi=(-1,1,-1,0,1)` has mean `0`, exact nonzero character coefficients `(-1/2,+1/2,-1/2)`, unweighted `l^1=3/2`, `sum a_rho^2=mean(phi^2)=6/8=3/4`, confirming the inherited `Q8` counterexample and Plancherel erratum. Inherited exact negative `6j` values `{1/2 1/2 1;1/2 3/2 1}=-1/3`, `{1/2 1/2 0;1/2 1/2 0}=-1/2` and pairing-basis signs `(+1/3,+1/3,-1/6,-1/6)` remain the finite refutation of local recoupling coefficient positivity.
- **Wrapping and budget.** `16(1+u)<=17 <=> u<=1/16` with equality at `u=1/16` and `16(1+1/15)=256/15>17`; `16(1+1023/1024)<32` while approaching `32`, so `32` is the least uniform constant and is not attained. The composite activity product `u+v+uv` at `u=v=9/200` gives `9e/100<1/4<(3681/40000)e` (certified with `e>1359/500` and `e<68/25`), supporting the repaired budget `theta_0+theta_W+theta_0 theta_W <= a/4`; the simple additive convention `theta_0+theta_W<=a/4` is the weaker bookkeeping used when the product term is absorbed.
- **Terminal thresholds.** `2/8192 - 1/4097 = 1/16781312`, `1/8192 - 1/8194 = 1/33562624`, `2/8194 = 1/4097`, and `2/137` unchanged; no terminal-landing constant is modified by this report.
- **Chain status.** `(REF)_KP + support-normalized weighted (CF)_SN => (UCA*) => E` is `PROVED-CONDITIONAL` on standard KP/Mayer. Actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, closed-support/recoupling sign questions for actual Wilson, and the mass gap remain `OPEN`. The precise remaining open leaf on this lane is an `L^infinity` (or direct support-normalized weighted) KP bound on connected spin-network cumulants of the RG-evolved terminal density relative to a fixed KP-small reference; no fixed-canonical-weight shortcut is valid across supports.

## 6. Ledger status change and consumer bridge

**Opening exploited -> result -> ledger status change.**

- **Opening:** prior-wave weighted Plancherel contraction with canonical SU(2) weights on a fixed graph, the open uniform weighted `l^2` KP bound on connected spin-network cumulants, and inherited SU(2) `w=1/d` exact norm constants.
- **Result:** (i) exact planar-strip lower bound `C_w(P_k)^2 >= k sum w_j^2`, giving `C_w(P_k)>=sqrt(k)` for canonical face weights and linear growth for product-edge weights, refuting a support-independent constant for fixed weights; (ii) exact support-normalized weighted Plancherel repair `||w^c(P)||_{CF,w} <= C_w(P)||w^c(P)||_infinity` with constant `1` at `sum w_{P,alpha}^2=1`, yielding normalized weighted `(CF)_SN <= L^infinity` connected-cumulant KP norm; (iii) certified correction of the inherited SU(2) `pi/sqrt(24)` and `pi^4/1440` constants to full-space `sqrt(pi^2/6-1)` and `sqrt(pi^4/90-1)`, with even-subspace scope stated; (iv) inherited Q8/wrapping/budget/threshold audit `94 PASS / 0 FAIL`.
- **Ledger change for C10-L1:** weighted spin-network norm specification corrected from a fixed-graph constant-1 claim to a support-normalized theorem; fixed-canonical-weight uniform extension marked `COUNTEREXAMPLE`/obstruction; inherited SU(2) weighted-norm constant marked erratum; actual-Wilson weighted `(CF)_SN` remains `OPEN` with the exact remaining leaf (`L^infinity` or normalized weighted KP bound on connected cumulants at the RG-evolved terminal scale) named.
- **Consumer bridge:** constructive-RG chain remains conditional `(REF)_KP + weighted (CF)_SN(normalized or uniform-C_w) => (UCA*) => E`; any consumer using unweighted `(CF)_SN` or fixed-canonical-weight uniform constant across supports must replace it with the support-normalized/L2 formulation or carry `sup_P C_w(P)`. No finite-graph or SU(2) class-function result is promoted to an actual-Wilson theorem.

**Final labels.** Support-growth lower bound and normalized weighted Plancherel repair: `PROVED`. Fixed-canonical-weight uniform contraction claim: `COUNTEREXAMPLE` in the norm class. SU(2) `pi/sqrt(24)`/`pi^4/1440` full-space claim: `ERRATUM` (finite exact). Inherited Q8/wrapping/budget/threshold checks: `PROVED` finite exact. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
