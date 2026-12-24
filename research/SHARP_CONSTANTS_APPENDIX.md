# report - Sharp Constants and Boundary Counterexamples for the Weighted (I1') / OPE / Ward-Reconstruction Chain

**Slot:** report (Campaign C19, Proof/Breach 2, independent second method) - **Wave:** report - **Date:** 2026-12-23

**Labels (used strictly):** `PROVED` = complete elementary proof or exact rational/polynomial computation checked here; `PROVED-CONDITIONAL` = proved only from explicitly named unproved inputs; `COUNTEREXAMPLE` = explicit deterministic/algebraic/finite model refuting a proposed implication (never an actual 4D Wilson counterexample); `NUMERICAL` = numerical support only; `OPEN`. **No actual 4D SU(2) Wilson input, Ward/F3 theorem, Wightman reconstruction, or mass gap is proved here; Clay remains open.**

---

## 0. Verdict card

| # | Result | New content vs prior report chain work | Label |
|---:|---|---|---|
| 1 | **Exact log-power channel sum theorem.** For all integer `P>=0`, `S_{w,d,P} = sum_{j=0}^{N-1} s_j^{d-w}(1+log(1/s_j))^P` (`s_j=aL^j`, `a=L^{-N}`) is an explicit rational polynomial in `M=log L` using Eulerian/Faulhaber closed forms. Exact leading constants and exact convergent limits are given for `d<w`, `d=w`, `d>w`, including the critical `N^{P+1}` law with coefficient `M^P/(P+1)`. | Replaces "up to logs" by exact finite-N closed forms and exact leading/limit constants. | `PROVED` (algebra; 432 exact `Q[M]` identities + 220 + 162 + 25 checks) |
| 2 | **Sharp `(IB_eta)` extremal constant theorem.** With `sigma` the post-subtraction power (`1<=sigma<2`), `delta=2-sigma-eta`, `Q=P-K`, the exact supremum over scales/steps is governed by `F(N)=L^{-delta N}(1+N log L)^Q`: for `Q<=0` max `=1` at `N=0`; for `Q>0` the continuous max is `e^delta (Q/(e delta))^Q` at `N_c=Q/delta-1` and the integer max is attained at one of the two integers nearest `N_c`; as `delta downarrow 0` the max is `Theta(delta^{-Q})`. Endpoint `delta=0` bounded iff `Q<=0`. Window: for `sigma<2`, `eta in (0,2-sigma)` always (with log-free closed endpoint iff `Q<=0`), and `eta<1` from `(FT1)`. | Gives all constants and exact blow-up law; sharpens prior endpoint statement. | `PROVED` (calculus/exact algebra; 24 extremal checks) |
| 3 | **Adaptive subtraction theorem.** Subtracting all channels `d_C<=m` leaves `sigma(m,kappa)=max(7-w,6+kappa-m)`. For `w>=6`, `sigma<2` iff `m>4+kappa`; minimal integer cutoff `m_min=5+floor(kappa)` (`floor(kappa)` extra weighted dimensions beyond `{0,4,5}`). At `m=m_min`, `sigma=1+frac(kappa)` and the exact `(IB_eta)` window is `(0,1-frac(kappa)]` if `P<=K`, `(0,1-frac(kappa))` if `P>K`. Fixed `m=5` recovers `sigma=1+kappa` and the `kappa<1` threshold. | Resolves the scope tension between fixed-`{0,4,5}` `kappa<1` and adaptive survival; adds exact fractional-part window. | `PROVED` (algebra; 198 + 240 checks) |
| 4 | **General loss/error-profile criterion and cap-1 impossibility.** For channel `d<=5`, `p=7-d`, with multiplicative loss `e_j>=0`, `Raw_d=a^{-p} sum_{j=0}^{N-1} L^{-pj} e_j (1+(N-j)M)^P`. `sigma<2` iff the weighted sum is `O(a^{p-2+delta})` for some `delta>0`. Consequences: (i) if the weight is capped at `w_j<=1` (so `e_j=1/w_j>=1`), every unremoved `d<=5` channel fails for every `P`; exact subtraction is unavoidable under the cap; (ii) profiles exact: constant `e_j=1` fails; `e_j=s_j^{-kappa}` gives `sigma=p+kappa`; uniform `a^theta`/local `s_j^theta` gives `sigma_eff=p-theta` (needs `theta>5-d`); UV-enhanced `L^{-theta j}` gives no gain; finite-order `g(r)^n` log accuracy gives `Raw~a^{-p}N^{-n/2}` and `a^{2-eps}Raw~N^{-n/2}L^{eps N}->infinity` for every `eps>0`. | Unifies all report subtraction-error models and proves the cap-1 no-go. | `PROVED` algebra; `COUNTEREXAMPLE` (deterministic/log-profile models) |
| 5 | **Floor-purity/cardinality obstructions.** If atom masses `p_A` have a floor `p_A>=f` on a set of total mass `>=1-eps`, then `kappa_j=sum p_A^2 >= f(1-eps)`, so `f<=kappa_j/(1-eps)` (sharp by `m` equal atoms plus infinitesimal dust). Also `min_A p_A<=kappa_j`. On a finite `M`-cell partition `min_A p_A<=1/M`; on a non-atomic `F_j`, no strictly positive admissible weight exists. | Elementary sharp boundary statements; shows a uniform global cell floor is impossible on exponential-cardinality cell spaces. | `PROVED` (abstract); actual Wilson floor `OPEN` |
| 6 | **Independent B4 character certificate, extended.** Enumerating all 384 signed permutation matrices gives `dim V4=21`, `V5=120`, `DF=84`, `V5/DF=36`; `Hom_{B4}(Sym^m R4 x R4, V5)=(3,0,26,0,89,0)` for `m=0..5`, while `Hom(...,DF)=(3,0,22,0,71,0)` and `Hom(...,V5/DF)=(0,0,4,0,18,0)`; parity minima `(7,6,7,6,7)`. | Independent verification plus new `DF`/quotient `Hom` table; confirms report values. | `PROVED` finite rep theory |
| 7 | **Conditional chain audit and Lean-ready statements.** Acyclic DAG: `H-I1-ext + H-OPE-ext + exact d_C<=5 subtraction + floor/cap -> sigma=1<2 -> (IB_eta) for eta in (0,1) -> (FT1)/(FT) -> Ward/F3 -> (with E) scalar E1 -> scalar Wightman reconstruction`; `E` is not an ancestor of Ward/F3, and actual Wilson roots remain `OPEN`. | Exact constants/quantifiers and Lean-ready theorem templates. | `PROVED-CONDITIONAL`; actual premise chain `OPEN` |

---

## 1. Exact log-power channel sums (`PROVED`)

Let `L>=2`, `N>=1`, `a=L^{-N}`, `s_j=aL^j=L^{-(N-j)}` (`j=0,...,N-1`), `M=log L`. For residual weighted order `w`, channel dimension `d`, and integer log power `P>=0`, the unlogged channel factor is

```
S_{w,d,P}(a) := sum_{j=0}^{N-1} s_j^{d-w} (1 + log(1/s_j))^P.
```

Put `k=N-j` (`k=1,...,N`); then `s_j=L^{-k}`, `1+log(1/s_j)=1+kM`, and

```
S_{w,d,P}(a) = sum_{k=1}^{N} y^k (1+kM)^P,        y := L^{w-d} = L^{-(d-w)}.
```

### Theorem 1 (exact closed forms)

Let `A_r(x)` be the Eulerian polynomials defined by `sum_{k>=1} k^r x^k = A_r(x)/(1-x)^{r+1}` (`A_0=x`, `A_1=x`, `A_2=x+x^2`, `A_3=x+4x^2+x^3`, ...; recurrence `A_r = x[(1-x)A'_{r-1}+rA_{r-1}]`).

1. **`d != w` (`y != 1`).** With `B_0(x):=1` and `B_r(x):=A_r(x)` for `r>=1`,
```
S_{w,d,P} = sum_{l=0}^{P} C(P,l) M^l [ A_l(y)/(1-y)^{l+1}
            - y^{N+1} sum_{s=0}^{l} C(l,s) (N+1)^{l-s} B_s(y)/(1-y)^{s+1} ].
```
(The factor `B_0=1` rather than `A_0=y` is essential; it is the `m=0` term of the shifted tail `sum_{m>=0} y^m (m+N+1)^l`.)

2. **`d = w` (`y=1`).** With `Sigma_r(N)=sum_{k=1}^N k^r` (Faulhaber recursion `(N+1)^{r+1}-1 = sum_{j=0}^r C(r+1,j) Sigma_j(N)`),
```
S_{w,w,P} = sum_{l=0}^{P} C(P,l) M^l Sigma_l(N).
```

### Corollary 1.1 (exact leading constants and limits)

Set `S = S_{w,d,P}` and recall `Raw := a^{w-7} S`.

- **Low channel `d<w`**, `p=w-d>0`, `y=L^{-p}`:
```
Raw = a^{d-7} [ (1+NM)^P/(1-y)
      + sum_{l=1}^{P} C(P,l)(-M)^l B_l(y)/(1+NM)^l + O(N^P y^N) ].
```
In particular `Raw = a^{d-7} (1+NM)^P / (1-L^{d-w}) (1+O(1/N)+O(y^N))`; exact exponent `sigma=7-d`, exact leading constant `(1-L^{d-w})^{-1}`. For `P=0` the finite-N identity is exact: `Raw=a^{d-7}(1-y^N)/(1-y)`.

- **Critical channel `d=w`**:
```
Raw = a^{w-7} [ M^P/(P+1) N^{P+1} + O(N^P) ],
```
with the exact polynomial given by Faulhaber; the critical log exponent is `P+1` (not merely "a log"), exact leading coefficient `M^P/(P+1)`.

- **High channel `d>w`**, `q=d-w>0`, `x=L^{-q}`:
```
Raw = a^{w-7} [ sum_{l=0}^{P} C(P,l) M^l A_l(x)/(1-x)^{l+1} + O(x^N N^P) ].
```
For `P=0`, the limit constant is `x/(1-x)=1/(L^q-1)` (more precisely `(1-y^N)/(1-y)` with the exact finite-N factor). Exact exponent `sigma=7-w`.

**Proof.** Substitute `k=N-j`, expand `(1+kM)^P`, apply the Eulerian generating function and its shifted tail (with `m=0` handled by `B_0=1`); for `d=w` use Faulhaber; asymptotics follow by expanding `(1-y^N)` and collecting coefficients of `(1+NM)^{-l}`. `q.e.d.`

**Certified checks (`checks.log` lines 1-4).** 432 exact polynomial identities in `Q[M]` over `(L,N,w,d,P)` grid; 220 exact `d<w, P=0` finite-N leading identities; 162 exact `d>w` convergent limit/tail identities; 25 critical Faulhaber coefficient checks.

---

## 2. Sharp `(IB_eta)` constant and endpoint (`PROVED`)

Let a post-subtraction retained channel carry power exponent `sigma` (`1<=sigma<2`), log power `Q:=P-K` (channel log power `P` minus weight-floor log gain `K`; `K` may have either sign), and let `eta>0` be the `(FT1)` per-step exponent. Per-step coefficient bound and Smith's producer RHS give

```
R_j(eta) <= C q_j^{-1} a^{2-sigma-eta} L^{(1-sigma-eta)j} (1+(N-j)M)^Q/S_0,
```

where `q_j>=1` is Smith's producer factor; we write `C'` for bounded probe/`C^3` constants.

### Theorem 2 (exact window and extremal constant)

1. **Window.** There exists `eta>0` with `sup_{a<=a_0, 0<=j<N} R_j(eta)<infty` iff `sigma<2`. For a fixed `eta>0`:
   - if `sigma<1`: every `eta in (0,1)` works (the `j=N-1` endpoint gives `O(a)`);
   - if `sigma=1`: every `eta in (0,1)` works; `eta=1` is the boundary of Smith's `(FT1)` range and is bounded iff `Q<=0`;
   - if `1<sigma<2`: the exact window is `(0, 2-sigma]` if `Q<=0` and `(0,2-sigma)` if `Q>0` (intersected with `(0,1)`; nonempty since `sigma<2`).
   At `eta=2-sigma` (`delta:=2-sigma-eta=0`), the `j=0` ratio equals `(1+NM)^Q/q_0` up to bounded factors, hence is bounded iff `Q<=0`; for `eta>2-sigma`, `delta<0` and the `j=0` ratio `a^{-|delta|}(1+NM)^Q` diverges.

2. **Extremal constant for `delta:=2-sigma-eta>0`.** With `q_j>=1` and `N>=0`, the exact sup is `C_0 * sup_{N>=0} F(N)`, `F(N):=L^{-delta N}(1+NM)^Q`:
   - `Q<=0`: `F` is strictly decreasing, `sup F=F(0)=1`;
   - `Q>0`: `log F(N) = -delta N M + Q log(1+NM)` is strictly concave with continuous maximizer `N_c=Q/delta-1` (at the boundary `N=0` if `Q<=delta`), continuous max `e^delta (Q/(e delta))^Q` when `Q>delta`, and integer max attained at `argmax_{N in {0, floor N_c, ceil N_c}} F(N)` (clamped `>=0`), with exact comparison via rational bounds for `M=log L`;
   - as `delta downarrow 0` with fixed `Q>0,L`, the integer max is `Theta(delta^{-Q})` (continuous max `e^delta (Q/(e delta))^Q` and grid spacing `M=O(1)` gives ratio `->1`); at `delta=0`, `sup F` is `1` for `Q<=0` and `+infinity` for `Q>0`; for `delta<0`, `F(N)->infinity` for every `Q`.

**Proof.** The `j`-sup is at `j=0` when `1-sigma-eta<=0` (which holds throughout the nonempty window for `sigma>=1`, and for `sigma<1, eta>=1-sigma`), giving `a^{delta}(1+NM)^Q`; for `sigma<1, eta<1-sigma` the max is at `j=N-1` and equals `O(a)`. Then elementary calculus gives part 2. `q.e.d.`

**Certified checks (`checks.log` lines 5-7).** 24 discrete-maximizer checks against 50-digit decimal `log L` and exact rational `ln L` enclosures; endpoint monotonicity and exact comparison formula verified.

**Connection to fixed Smith subtraction.** At fixed `m=5`, `w=7`, `sigma=1+kappa`; the window is `(0,1-kappa)` (or `(0,1-kappa]` iff `Q<=0`), matching prior work, and `kappa<1` is necessary/sufficient for a nonempty window. The adaptive version is Theorem 3 below.

---

## 3. Adaptive subtraction and the exact fractional-part window (`PROVED`)

Subtract all channels with weighted dimension `d_C<=m` (`m>=5` so `{0,4,5}` is included). For residual order `w`, weight floor `w_j>=c s_j^{kappa}` (`kappa>=0`), the largest retained exponent (smallest retained dimension `m+1`, provided `w>=6`) is

```
sigma(w,m,kappa) = max(7-w, 6+kappa-m).
```

### Corollary 3.1 (minimal cutoff and adaptive window)

1. `sigma<2` iff `w>=6` and `m>4+kappa`.
2. The minimal integer cutoff is `m_min = floor(4+kappa)+1 = 5+floor(kappa)`; it requires `floor(kappa)` extra weighted dimensions beyond Smith's `{0,4,5}` (i.e. channels `d_C=6,...,5+floor(kappa)` must all be identified and subtracted exactly).
3. At `m=m_min`, `sigma=1+frac(kappa)` (`frac(kappa):=kappa-floor(kappa) in [0,1)`), so the exact `(IB_eta)` window from Theorem 2 is
```
eta in (0, 1-frac(kappa)]  if P<=K,      eta in (0, 1-frac(kappa))  if P>K.
```
It is always nonempty; for integer `kappa`, `frac=0` and the window is `(0,1)` (with `eta=1` outside Smith's `(FT1)` range). At fixed `m=5`, `sigma=1+kappa`, so the window is `(0,1-kappa)` if `kappa<1`, and is empty for `kappa>=1` (as `sigma>=2`).

**Proof.** Substitute `m_min` into `sigma`; the rest follows from Theorem 2. `q.e.d.`

**Scope clarification of prior cards.** The statement "`kappa<1` is necessary and sufficient for a nonempty `(IB_eta)` window" is exact **only with Smith's fixed `d_C<=5` subtraction (`m=5`)**. If the subtraction order is adaptive (`m=m_min=5+floor(kappa)`), every finite `kappa` admits a nonempty window with `(IB_eta)` exponent threshold `1-frac(kappa)`, at the stated cost of `floor(kappa)` extra contact channels. This is a quantifier/scope clarification, not a contradiction of earlier algebra.

**Certified checks (`checks.log` lines 8-9).** 198 exact adaptive-window checks (`L in {16,81}`, `kappa` grid by `1/4` or `1/2`, `w in {6,7}`, thresholds and channel exponents) and 240 exact fractional-`kappa` raw-sum identities.

---

## 4. General loss/error profile criterion and cap-1 no-go (`PROVED`/`COUNTEREXAMPLE`)

Fix residual `w=7`, channel `d<=5`, `p:=7-d>=2`, and let `e_j>=0` be a scale-dependent multiplicative loss (inverse weight floor, or relative subtraction error). The channel contribution is

```
Raw_d[e] = a^{-p} sum_{j=0}^{N-1} L^{-pj} e_j (1+(N-j)M)^P,   M=log L.
```

### Theorem 4.1 (exact profile criterion)

For a fixed profile sequence `e_j` (and fixed `P`), there exists `delta>0` with `Raw_d[e]=O(a^{-2+delta})` iff there exists `delta>0` such that

```
T_{p,P}(a;e) := sum_{j=0}^{N-1} L^{-pj} e_j (1+(N-j)M)^P = O(a^{p-2+delta}).
```

For `p=2` (`d=5`) this requires `T=O(a^{delta})`, i.e. exponential decay in `N`, not merely boundedness.

**Proof.** `Raw_d=a^{-p}T`; compare to `a^{-2+delta}`. `q.e.d.`

### Corollary 4.2 (profiles; deterministic counterexamples)

1. **Unremoved channel (`e_j=1`):** `T>=sum_{j=0}^{N-1}L^{-pj} >= L^{-p}/(1-L^{-p})>0`, while `a^{p-2+delta}->0`; fails for every `d<=5`. These are `COUNTEREXAMPLE` models to any "no subtraction needed" claim.
2. **Weight floor `w_j>=c s_j^{kappa}`:** `e_j=1/w_j<=C s_j^{-kappa}`; the dominant `j=0` term gives `Raw_d=O(a^{-(p+kappa)})`, so `sigma=7-d+kappa`, as in prior algebra.
3. **Uniform subtraction error `e_j=a^{theta}`:** `T=O(a^{theta})`, `Raw_d=O(a^{-(p-theta)})`; need `theta>p-2=5-d` (`d=4: theta>1`; `d=5: theta>0`; `d=0: theta>5`).
4. **Local relative error `e_j=s_j^{theta}=a^{theta}L^{theta j}`:** `T<=a^{theta}sum L^{-(p-theta)j}`; if `p>theta`, `Raw_d=O(a^{-(p-theta)})`; if `p<=theta`, the sum is dominated by `j=N-1` and `Raw_d=O(1)`; the threshold is again `theta>p-2`.
5. **UV-enhanced error `e_j=L^{-theta j}=(a/r)^{theta}`:** `T=O(1)`, so `Raw_d=O(a^{-p})` with no exponent gain (no `theta` rescues `d=5`).
6. **Finite-order log accuracy `e_j=(1+(N-j)M)^{-n/2}` (from `g(r)^n`):** the `j=0` term dominates the weighted sum up to a constant: `T=Theta(N^{-n/2})`, so `Raw_d=Theta(a^{-p}N^{-n/2})`; for `d=5,p=2`, `a^{2-epsilon}Raw_d=Theta(N^{-n/2}L^{epsilon N})->infinity` for every `epsilon>0` while `a^2 Raw_d->0`. Thus finite-order log accuracy never yields `sigma<2`. (`NUMERICAL` monotone checks plus `PROVED` elementary limit.)

### Theorem 4.3 (cap-1 impossibility)

If the weight is capped at `0<=w_j<=1` (as with Smith's history weight `varpi<=1`), then `e_j=1/w_j>=1` for all `j`, so for every unremoved `d<=5` (`p>=2`) and every `P>=0`,

```
T_{p,P}(a;e) >= T_{p,0}(a;1) >= 1 + sum_{j=1}^{N-1} L^{-pj} > 1,
```

whereas `a^{p-2+delta}->0` as `a->0` for every `delta>0`. Hence **no cap-1 weight profile can rescue an unremoved `d_C<=5` channel**: exact coincident subtraction is unavoidably required, independent of `kappa`, `P`, or the choice of admissible weight.

**Proof.** Immediate from Theorem 4.1 and `e_j>=1`; the `j=0` term alone is `1`. `q.e.d.`

**Checks (`checks.log` lines 10-12).** 72 exact loss-profile sums (`sigma=p+kappa`), 21 exact cap-1 lower-bound checks, 18 numerical divergence checks for the log profile.

---

## 5. Floor/purity and cell-cardinality obstructions (`PROVED`, abstract)

For completeness of the independent chain audit, let `(p_A)_{A in Atoms(F_j)}` be atom masses and `kappa_j=sum_A p_A^2` the collision probability/purity (`E_nu[p_j]=kappa_j`).

1. **Exact WPD floor criterion (independently rederived).** An `F_j`-measurable nonnegative weight `w` is `(C,j)`-admissible in the weighted pointwise sense iff `w(A)<=C p_A` on every atom. Hence a floor `p_A>=f` on an atom set `G` with `nu(G)=sum_{A in G} p_A >= 1-epsilon` implies
```
kappa_j >= sum_{A in G} p_A^2 >= f sum_{A in G} p_A >= f(1-epsilon),    so    f <= kappa_j/(1-epsilon)   (epsilon<1).
```
This is sharp in the limit: take `m` equal atoms of mass `(1-epsilon)/m` on `G` plus dust of total mass `epsilon` split into `K` equal arbitrarily small atoms; then `kappa_j -> (1-epsilon)^2/m = f(1-epsilon)`.

2. **Uniform floor bound.** If all atoms have mass `>=f`, then `1=sum p_A >= f * #(Atoms)`, so `#(Atoms)<=1/f`; also `f<=kappa_j` (since `sum p_A^2 >= (min p_A) sum p_A`).

3. **Non-atomic no-go and cell cardinality.** On a non-atomic `F_j`, every strictly positive `F_j`-measurable weight has `C_ad=infinity`; no positive floor on positive mass is possible. On a finite `M`-cell partition, `min_A p_A<=1/M`, so a uniform floor `p_A>=f` requires `M<=1/f`. Thus for a discretized field on `B` block cells with `R` states per cell (`M=R^B`), any uniform global cell floor at scale `s_j` requires `R^B <= C s_j^{-kappa}=C L^{kappa N}`; since `B ~ V/s_j^4` grows exponentially in `N` at fixed physical volume, this fails for every fixed `kappa` once `R^B` exceeds the polynomial/exponential-in-`N` bound. (This is an obstruction to *global cell floors* only; the actual Wilson density/operator-representative floor remains `OPEN`.)

**Checks:** finite-partition arithmetic is included in the general `kappa>=0` grid and exact loss-profile checks; the analytic proofs are elementary.

---

## 6. Independent B4 character certificate (`PROVED`, finite)

Enumerating all 384 signed permutation matrices (independent implementation in `checks.py`, Section 5) and using exact character formulas (`chi_{Lambda^2}(g)=((tr g)^2-tr(g^2))/2`, `chi_{Lambda^3}(g)=det(g)tr g`, `chi_{Sym^2 Lambda^2}(g)=(chi_{Lambda^2}(g)^2+chi_{Lambda^2}(g^2))/2`, `L=(R4 x Lambda^2)-Lambda^3`, `V5=L x Lambda^2`, `DF=R4 x Sym^2(Lambda^2)`) gives:

| module | dim | `chi(-I)` | `Hom_{B4}(Sym^m R4 x R4, .)` for `m=0..5` |
|---|---:|---:|---|
| `R4` | 4 | -4 | - |
| `Lambda^2 R4` | 6 | +6 | 0 at `m=0` |
| `Lambda^3 R4` | 4 | -4 | - |
| `L = (R4 x Lambda^2)/Lambda^3` | 20 | -20 | 1 at `m=0` |
| `V4 = Sym^2(Lambda^2)` | 21 | +21 | `(0,3,0,12,0,31)` |
| `V5 = L x Lambda^2` | 120 | -120 | `(3,0,26,0,89,0)` |
| `DF = R4 x Sym^2(Lambda^2)` | 84 | -84 | `(3,0,22,0,71,0)` |
| `V5/DF` | 36 | -36 | `(0,0,4,0,18,0)` |

All inner products are exact integers; `DF+(V5/DF)=V5` componentwise; `(V4)^{B4}=1`, `(V5)^{B4}=0`; parity minima for `w>5`, `w == m+1 (mod 2)` are `(7,6,7,6,7)` for `m=0..4`. This independently audits report/297's Smith numbers (`V5=120`, `DF=84`, `Hom(R4,V5)=Hom(R4,DF)=3`, quotient zero at `m=0`) and adds the exact `DF`/quotient table for higher `m`.

---

## 7. Conditional mass-gap implication chain, Lean-ready statements, and open roots

The exact audited chain (constants from §§1-4) is:

```
H-I1-ext: pointwise joining-scale history-weighted (I1) for extended dictionary containing W_7=a^{-7}R_nu,
          its renormalized representative, lower-mixing partners and frame fields                     [OPEN]
H-OPE-ext: R_nu-frame OPE with coefficients |C(r)| <= C r^{d_C-11}(1+|log mu r|)^P, remainder
          <= C_{n,Psi} g(r)^n r^{-11}, and exact identification/subtraction of all d_C<=5 channels     [OPEN]
SUBTRACT_LE5: exact coincident subtraction of d_C in {0,4,5}                                          [OPEN]
floor/cap: w_j >= c s_j^kappa (log(1/s_j))^K with either fixed m=5, kappa<1, or adaptive m=5+floor(kappa)  [OPEN for Wilson]
   ==> sigma=1+frac(kappa) at m=m_min (Theorem 3; sigma=1<2 at m=5,kappa=0)
   ==> (IB_eta) for every eta in (0,1-frac(kappa)) (Theorem 2; endpoint iff P<=K)
   ==> (FT1)/(FT) [Smith s07:prop:FT]
   ==> Ward identity/stress tensor T [Smith thm:ward, scalar-sector lists]
   ==> F3_Ward [Smith s08:F3]
   ==> with E = Hypothesis 10.16: scalar E1 on D_0 [Smith s10:os-axioms(E1)]
   ==> scalar-sector Wightman reconstruction on H_0 [Smith s10:reconstruction-thm].
```

`E` (Hypothesis 10.16, `OPEN`) enters at E1/Wightman and is **not** an ancestor of Ward/F3. Non-scalar/frame E1 requires extra `(SD)` on two-frame lists, Ward on frame lists, and `(AN)`; sharp-time fields and spatial-coincidence contacts remain open. The DAG in `checks.py` §6 is acyclic; Ward roots are `{H-I1-ext, H-OPE-ext, SUBTRACT_LE5, floor/cap}`; Wightman roots add `{E, EXIST_BASE}`.

**Lean-ready statements (pure algebraic core; exact rational/polynomial quantities):**

```lean
-- Channel log-power sum (Theorem 1), for L : ℕ, L >= 2, N P : ℕ, w d : ℕ
theorem channel_log_sum (L N w d P : ℕ) (hL : 2 ≤ L) :
  ∑ j in Finset.range N,
    ((L : ℚ) ^ ((d - w) * (int.ofNat j - N)) *
      (1 + (int.ofNat (N - j)) * Real.log L) ^ P)
  = closedEulerianPolynomial L N w d P := by sorry -- closed form in Theorem 1 (rational polynomial in log L)

-- Sharp (IB_eta) window (Theorem 2): for sigma in [1,2), Q : ℚ, delta = 2 - sigma - eta
theorem ib_eta_window (sigma eta Q : ℝ) (h1 : 1 ≤ sigma) (h2 : sigma < 2)
  (hQ : 0 < Q) : 0 < eta ∧ eta < 2 - sigma → ∃ C > 0, ∀ a ≤ a0, ... := by sorry
-- endpoint statement: at eta = 2 - sigma bounded iff Q ≤ 0

-- Adaptive subtraction (Corollary 3.1): m_min = 5 + floor kappa, sigma = 1 + frac kappa
theorem adaptive_min_cutoff (kappa : ℝ) (hk : 0 ≤ kappa) :
  Nat.floor (4 + kappa) + 1 = 5 + Nat.floor kappa := by sorry -- plus exponent algebra

-- Cap-1 impossibility (Theorem 4.3): no 0<=w<=1 profile rescues d<=5
theorem cap_one_impossible (p : ℕ) (hp : 2 ≤ p) (e : ℕ → ℝ) (he : ∀ j, 1 ≤ e j) :
  ∀ δ > 0, ∃ C, ∀ N, -- weighted sum >= 1 but target O(a^{p-2+δ})→0
  ... := by sorry
```

These statements are algebraic/analytic kernels suitable for formalization; no Lean compilation was performed in this slot, and no actual-Wilson hypothesis is asserted.

---

## 8. Files, reproducibility, credits, and exact status

Run from the repository root:
```
python3 -u the working archive > the working archive 2>&1
```
`checks.py` is pure Python 3 stdlib (`fractions`, `math`, `decimal`, `itertools`), deterministic, reads no files, and logs **TOTAL PASS 2413 FAIL 0**. Sections: (1) exact `Q[M]` channel sums/asymptotics; (2) exact `(IB_eta)` extremal constants; (3) adaptive subtraction/fractional-`kappa` exact sums; (4) loss-profile and cap-1 impossibility checks; (5) independent B4 character table; (6) acyclic chain DAG.

**Credits/licences (cite only; no unlicensed copying):** Smith, "Yang-Mills mass gap" manuscript, Zenodo `24094979` (CC-BY-4.0); Shoal `shoal/yang-mills-mass-gap` issues #8/#11 for verification/statement-fidelity context; an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique infinite-volume limit, no mass gap); Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence, cite only); Cohen "One phase or many?" Zenodo `24614275` (CC-BY-4.0); `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0). External items are statement-fidelity context only and supply no input to the chain.

**Exact labels.** `PROVED`: Theorems 1, 2, 4.1, 4.3, Corollaries 1.1, 3.1, floor-purity/cardinality proposition, B4 character table, algebraic DAG edges. `COUNTEREXAMPLE`: deterministic loss-profile, cap-1 and log-profile non-rescue claims (abstract/kinematic models only). `NUMERICAL`: log-profile monotonicity support. `PROVED-CONDITIONAL`: the conditional implication chain from named hypotheses. `OPEN`: actual 4D SU(2) Wilson `(I1)`, `(I1')_varpi`/density floor or operator representative, `(H-I1-ext)`, `(H-OPE-ext)`, exact coincident subtraction, `(I2)`, `F3`/Ward as actual theorems, `E` (Hypothesis 10.16), scalar E1, Wightman reconstruction, mass gap; no claim of actual-Wilson progress is made.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
