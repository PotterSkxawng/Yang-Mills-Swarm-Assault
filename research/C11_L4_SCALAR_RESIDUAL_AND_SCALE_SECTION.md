# Exact scalar residual for the two-loop matching constant, cancellation erratum, and scale-section obstruction

## Integrator card

- **Exact claims and labels:**
  1. `PROVED` (exact algebra + model-class counterexample; erratum to the inherited `C16-RESID` card and to the "iff (R1) and (R3)" statement): with `c₂^loc(V)=c₂⁰+L(V)+Q(V,V)`, `V_∞=(I−M₀)⁻¹R_G`, `B_eff=c₂^loc(V_∞)`, the exact residual is the single scalar
     `Δ := B_eff−B_L = (c₂⁰−B_L) + [L(V_∞)+Q(V_∞,V_∞)] =: δ₀+δ_fb`.
     Equality `B_eff=B_L` is equivalent to the **single scalar cancellation identity** `(M): δ₀+δ_fb=0`. It is **not** equivalent to `(R1)∧(R3)` where `R1: c₂⁰=B_L` and `R3: L(V_∞)+Q(V_∞,V_∞)=0`; that conjunction is sufficient only. An explicit exact analytic RG model has `R1` false, `R3` false and `B_eff=B_L` (exact); rational witnesses also straddle the certified bracket `149/1000 < B_L(13) < 3/20` with both clauses false.
  2. `PROVED-CONDITIONAL` on the named structural bundle (uniform `(O4c)`/`(LOC2*)` readings, tail dynamics with capacity contraction or weighted-Dini decay, step homogeneity `(SI+)` and exact-shooting split): `B_eff=c₂^∞`, the residual decomposition holds with all quantities step/history/torus-independent, and the value clause of `C11-L4` is equivalent to the single scalar matching identity `(M)`. History independence of the logarithmic slope follows from total contraction `Σc_j=∞`, but uniform `O_h(1)` history constants require the sharper weighted-Dini bound `sup_j P_j log j<∞` (sibling weighted-harmonic theorem); `(SI+)` alone does not imply history independence (abstract Hilbert-tail counterexample confirmed by the red-team report).
  3. `PROVED` (formal algebra + erratum to the prior scale-section theorem): for a slope-one analytic section `u_s=h_s(x)=x+c₁(s)/x+O(x⁻²)` of an exact semigroup, the induced `1/u` coefficient is `B_ind(s,t)=b t+c₁(s)−c₁(s+t)`. For `c₁(s)=γs²` this is `b t−2γst−γt²`, and the block coefficient divided by log scale is `B_ind(s,s)/s=b−3γs`, **not** `b−2γs` (the prior printed formula dropped `−γt²`; at its own seed parameters `b=2,γ=1/2` the values are `2,1/2,−1`, not `2,1,0`). Comparing with `B_L(s)=c_*s` with rational `b=159/100, γ=1/5`, the certified sign of the residual is positive at `L=3` and negative at `L=13`: without scale-section compatibility, one-scale matching does not imply universality (and the sign is not even scale-independent).
  4. `PROVED` logical-independence table: history independence and value equality `B_eff=B_L` are independently realizable in explicit exact models; neither implies the other.
- **Scope:** actual 4D SU(2) Wilson `c₂^∞=B_L`, history independence, `B_eff=B_L`, `B_eff≤B_L` remain `OPEN` at the single scalar lemma `(M)` plus the named structural/tail inputs. No actual-Wilson closure, mass-gap theorem, or Clay claim. All counterexamples are in the stated analytic/formal model classes, not 4D Wilson measures.
- **Constants:** `c_G=11/(3π²)=0.3715110066885718…`, `c_*=17/(3π⁴)=0.0581738994432112…`, `γ₂=51/121`, `c_G²γ₂=17/(3π⁴)`, `B_L/A_L=17/(11π²)=0.156587283811…`, `A_L(3)=0.408146557324…`, `B_L(3)=0.063910560808…`, `A_L(13)=0.952906917896…`, `B_L(13)=0.149213105998…`, certified brackets `149/1000<B_L(13)<3/20` and `1/8<B_L(13)<3/20`. Model witnesses: feedback `1/40`, target `1/8`, cancellation parameter `B₀=1/10` (lower `B_eff=149/1000` with `B₀=31/250`) and `B₀=1/8` (`B_eff=3/20`).
- **Files:** `CLAIM.md`, `REPORT.md`, `checks.py`, `checks.log` (`SUMMARY PASS=38 FAIL=0 TOTAL=38`, pure Python 3 stdlib, exact `Fraction` arithmetic).
- **Ledger item moved:** `C11-L4` (actual-Wilson `c₂^∞=B_L`, history independence, `B_eff=B_L` or exact residual): value residual reduced to the single scalar identity `(M)`; history clause separated as the independent tail/decay hypothesis; inherited `C16-RESID` "iff R1&R3" corrected; actual-Wilson status remains `OPEN` at `(M)` plus named local readings/tail bound.
- **One-line public summary:** The two-loop residual for `B_eff` is a single scalar cancellation identity rather than two independent matchings; explicit analytic models refute the inherited "iff (R1) and (R3)" reading, a corrected scale-section cocycle shows one-scale matching is not universal, and the minimal missing lemma for actual Wilson is isolated as one pinned scalar identity.
- **Opening exploited → result → ledger status change:** prior campaign residual decomposition and `C16-RESID` card, prior scale-section cocycle, red-team CE-1/CE-2 obstruction, sibling weighted-harmonic history theorem, and companion Gaussian-determinant finite-model computation → exact cancellation erratum + minimality witnesses + corrected section coefficient and certified sign reversal + logical-independence table → `C11-L4` value residual corrected to one scalar clause `(M)`, history clause kept separate with its sharp weighted-Dini boundary, actual-Wilson status remains `OPEN` at `(M)` and the named tail/localization readings (no overclaim).

---

## 1. Setting and the exact residual identity

Use the conditional chain of the prior campaign reports (all statements below are `PROVED-CONDITIONAL` on those named inputs; the algebra is `PROVED`). Under the structural bundle - uniform `(O4c)`/`(LOC2*)`, the complex-`B` and `(B5′)` readings, tail dynamics `V_{j+1}=M₀V_j+R_G+O(u_j⁻¹)` with capacity contraction or weighted decay, step homogeneity `(SI+)`, and the exact-shooting split - one has
```
V_∞=(I−M₀)⁻¹R_G,
c₂^loc(V)=c₂⁰+L(V)+Q(V,V),
B_eff=c₂^∞=c₂^loc(V_∞)=c₂⁰+L(V_∞)+Q(V_∞,V_∞).
```
The exact-shooting expansion gives
```
e_N := u₀−h−A_L N = (B_eff/A_L) log N + O_h(1),
e_N − c_G γ₂ log N = ((B_eff−B_L)/A_L) log N + O_h(1),
B_L=c_* log L,  A_L=c_G log L,  c_*=17/(3π⁴),  c_G=11/(3π²),  γ₂=51/121.
```
Therefore the static residual is the single scalar
```
(1.1)   Δ := B_eff−B_L = δ₀+δ_fb,
        δ₀ := c₂⁰−B_L,    δ_fb := L(V_∞)+Q(V_∞,V_∞).
```
The exact criterion is
```
(1.2)   B_eff=B_L  ⇔  Δ=0  ⇔  δ₀+δ_fb=0  ⇔  c₂⁰+L(V_∞)+Q(V_∞,V_∞)=B_L   (M),
(1.3)   B_eff≤B_L  ⇔  δ₀+δ_fb≤0,
```
together with `c₂^∞=B_eff` under `(SI+)`.

### 1.1 Erratum: the inherited "equality iff (R1) and (R3)" is false

The prior consumer card defined `(R1): c₂⁰=B_L` and `(R3): L(V_∞)+Q(V_∞,V_∞)=0`, i.e. `R1` is `δ₀=0` and `R3` is `δ_fb=0`, and asserted that `B_eff=B_L` is equivalent to `(R1)∧(R3)`, calling them logically independent clauses. The implication `(R1)∧(R3) ⇒ Δ=0` is correct, but the converse is false: in `(1.1)` only the **sum** `δ₀+δ_fb` is constrained. The correct decomposition of the missing condition is a codimension-one trade-off
```
δ₀ = −δ_fb,
```
not two separate equalities. Consequently `(R1)` and `(R3)` are individually neither necessary nor invariant under a change of the pure/tail split; only `(M)` is the minimal scalar matching condition.

**Exact model-class counterexample (not 4D Wilson).** In the exact analytic RG class used by the prior residual report,
```
u' = u − A − (B₀+ℓ R)/u + O(u⁻²),    R' = λ R + μ,    c₂(R)=B₀+ℓ R    (Q=0),
```
with `0<λ<1`, `R_* = μ/(1−λ)`, `V_∞=R_*`, `c₂⁰=B₀`, `δ_fb=ℓR_*`, and
```
B_eff = B₀ + ℓ R_*.
```
Choose `λ=1/2, μ=1/50, ℓ=5/8`: then `R_*=1/25`, `δ_fb=ℓR_*=1/40`.
- **Cancellation witness with both clauses false and exact equality:** for target `T`, set `B₀=T−1/40`. Then `δ₀=B₀−T=−1/40≠0` (`R1` false), `δ_fb=+1/40≠0` (`R3` false), yet `Δ=δ₀+δ_fb=0` and `B_eff=T` (`M` true). This is an exact analytic RG model satisfying the structural/analyticity/Wick/contraction hypotheses with `Q=0` (the prior model-class proposition explicitly allows this).
- **Exact rational version (`T=1/8`):** `B₀=1/10=4/40`; `B_eff=1/10+1/40=1/8=T`; both `R1` and `R3` fail relative to `T`, while `(M)` holds.
- **Certified straddle around actual `B_L(13)` with both clauses false:** take `B₀=31/250` (`T=149/1000`), feedback `1/40`: `B_eff=149/1000 < B_L(13)` (certified `149/1000 < B_L(13) < 3/20`) with `c₂⁰=31/250<B_L(13)` (`R1` false) and `δ_fb=1/40≠0` (`R3` false). Take `B₀=1/8`, feedback `1/40`: `B_eff=3/20 > B_L(13)`, again with `R1` false and `R3` false. Thus the zero set of `Δ` is attained by cancellation on both sides of `B_L(13)` without either separate clause holding.

The if-direction is retained: `(R1)∧(R3) ⇒ Δ=0`. The corrected consumer statement is `(1.2)`; `C16-RESID` should replace "equality iff (R1)&(R3)" by the single identity `(M)` and list `R1`/`R3` only as one sufficient (non-necessary) pair.

---

## 2. Minimality of the single scalar lemma and independence of history

### 2.1 Each clause of the sufficient pair is individually sharp

All witnesses below lie in the exact analytic affine/quadratic cascade class with rational parameters (`V_∞=R_*=\mu/(1-\lambda)`, `c₂⁰=B₀`, `δ_fb=ℓR_*+qR_*²`, `B_eff=B₀+δ_fb`), and are verified by exact Fraction arithmetic in `checks.py`:

| witness | parameters (`λ,μ,ℓ,q`; target `T`) | `R1` (`c₂⁰=T`) | `R3` (`δ_fb=0`) | `B_eff=T` |
|---|---|---:|---:|---:|
| report cancellation | `λ=1/2, μ=1/50, ℓ=5/8, q=0`; `B₀=1/10, T=1/8` | false (`B₀−T=−1/40`) | false (`1/40`) | **true** (`1/8`) |
| report `R1` true, `R3` false | same; `B₀=1/8, T=1/8` | true | false (`1/40`) | false (`3/20`) |
| report `R1` false, `R3` true | `λ=1/2, μ=1/100, ℓ=−1/50, q=1`; `B₀=23/200, T=1/8` | false (`−1/100`) | true (`ℓR_*+qR_*²=0`, `R_*=1/50`, nonzero `ℓ,q`) | false (`23/200`) |
| report both true | same; `ℓ=5/8, q=−125/8, λ=1/2, μ=1/50`; `B₀=1/8, T=1/8` | true | true (`1/40−1/40=0`, nonzero `ℓ,q`) | true (`1/8`) |

Hence neither `R1` nor `R3` is necessary for `(M)`; and neither is sufficient alone. The single scalar equation `(M)` is the minimal algebraic missing lemma for the value clause once `V_∞` exists.

### 2.2 The R2/quantitative tail clause is independent

Existence/quantitative decay of `V_j→V_∞` (`R2`) is not implied by `(R1)` or `(SI+)`. The repaired CE-1 and CE-2 Hilbert-tail cascades (prior campaign and red-team reports; CE-2: `M e_n=(1−2⁻ⁿ)e_n`, `R_G=0`, `V_0` with `v_n=1/(√n log n)`, fixed bounded linear `c₂^loc(w)=c₂⁰+L(w)`) satisfy `(SI+)` and give `c₂(j)→c₂⁰` pointwise from above with `c₂⁰=B_L`, so the logarithmic-averaged ratio is `B_eff=B_L`; yet the shooting residual contains `Σ_{j<N}(c₂(j)−B_L)/(h+A_L(N−j)) = Θ(log N/log log N)→+∞`, so no `O_h(1)` two-sided window or forward containment holds. Repaired CE-1 gives the opposite sign `−Θ((log N)^{1−α})` with `c₂(j)↑B_L`.

For two histories with `P_j=∏_{l<j}(1−c_l)` nonincreasing, the sharp sibling weighted-harmonic theorem gives `S_N:=Σ_{j<N}P_j/(h+A_L(N−j)) ≤ C_h P_{⌊N/2⌋}(1+\log N)` and the slow-variation lower bound matching it; hence uniform `O_h(1)` history constants are equivalent to the weighted-Dini bound `sup_j P_j log(j+2)<∞`. Total contraction `Σc_j=∞` gives only `P_j→0` and `S_N=o(log N)` (log-slope equality); the slow-divergence sequence `c_j=1/((j+10)\ln(j+10)\ln\ln(j+10))` has `Σc_j=∞` but `P_j≍1/\ln\ln j` and `S_N≍\log N/\ln\ln N→∞`. Thus `C11-L4` splits cleanly into
```
(DYN) tail existence + a quantitative history/decay bound (weighted-Dini/capacity contraction; total contraction only for the slope) and (SI+) for step identification,
(VAL) the single scalar matching identity (M),
```
and neither component implies the other.

### 2.3 History independence and value equality are logically independent

Explicit exact models realize both truth values independently (model-class scope):
- `(DYN true, VAL true)`: contraction model report with `B₀=B_L−1/40` (real parameter; or rational target `1/8` for a rational identity); all histories converge to `R_*=1/25` and `B_eff=B_L`.
- `(DYN true, VAL false)`: the same contraction model with `B₀=1/8` gives unique history-independent `B_eff=3/20>B_L(13)` (and `B₀=31/250` gives `149/1000<B_L`). Exact error law `R_j−R_* = 2^{-j}(R_0−R_*)`.
- `(DYN false, VAL true for one history)`: neutral quadratic model `R_{j+1}=−R_j`, `c₂(R)=(c+R)²`; orbit `R_j=(−1)^jR_0` has exact harmonic mean `B_eff=c²+R_0²`. With `c=3/10`, histories `R_0=0` and `R_0=1/2` give `B_eff=9/100` and `17/50` (straddling `B_L(13)`), so history independence fails. Taking real `c=√B_L(13)` makes the `R_0=0` history match `B_L(13)` exactly while `R_0=1/2` differs by `1/4`.
- `(DYN false, VAL false)`: the same neutral model with histories `R_0=0,1/2` at `c=3/10`.

This refutes any inference "history independence ⇒ value" or "value ⇒ history independence". The only cross-implication is within the conditional bundle: `B_eff=c₂^∞` and both are history-independent under `(DYN)`.

---

## 3. Scale-section obstruction: one-scale matching is not universal

Consider an exact one-parameter semigroup `x_{s+t}=x_t∘x_s` with expansion
```
x_t(x)=x−a t−b t/x+O(x⁻²)
```
reported in a slope-one analytic scale section `u_s=h_s(x)=x+c₁(s)/x+O(x⁻²)`. Inverting `x=u_s−c₁(s)/u_s+O(u_s⁻²)` and substituting gives
```
u_{s+t}=u_s−a t−B_ind(s,t)/u_s+O(u_s⁻²),
B_ind(s,t)=b t+c₁(s)−c₁(s+t).
```
For `c₁(s)=γs²`,
```
B_ind(s,t)=b t−2γst−γt².
```
For a block from scale `s` to `2s` (`t=s`, block ratio `L=e^s`), the coefficient per unit log scale is therefore
```
(3.1)   B_eff(s) := B_ind(s,s)/s = b−3γs       (s>0),
```
**not** `b−2γs` as printed in the prior scale-section report (the `−γt²` term was dropped; the cocycle formula `B_ind(s,t)` itself and its seed values `B_ind(0,1)=3/2`, `B_ind(1,1)=1/2`, `B_ind(2,1)=−1/2` are correct). At the prior seed parameters `b=2, γ=1/2`, (3.1) gives `B_eff(s)=2−3s/2`, i.e. `2, 1/2, −1` at `s=0,1,2`; the reported `2,1,0` came from the incorrect `b−2γs`.

Comparing with the continuum two-loop target per unit log, `B_L(s)/s=c_*`, the per-log residual is
```
(3.2)   B_eff(s)−c_* = b−c_*−3γs,     and   B_ind(s,s)−B_L(s)=s(b−c_*−3γs).
```
For rational `b=159/100, γ=1/5`, exact rational intervals certify:
```
at L=3  (s=ln3):   B_eff ≈ 0.931 > c_* ≈ 0.05817   (residual positive),
at L=13 (s=ln13):  B_eff ≈ 0.051 < c_*              (residual negative; B_eff still >0).
```
Thus exact block-size composability alone does not make the sign (or value) of the residual scale-independent: a single-scale test can pass while another scale fails. Equivalently, the real parameter `b=(3γ+c_*)ln13` gives exact equality at `L=13` (`B_eff=c_*`) while leaving a strictly positive residual at `L=3`; the sign is not a universal invariant without section compatibility.

Conversely, on a section-compatible semigroup (`c₁(s+t)−c₁(s)` affine in `t`, e.g. constant `c₁`), `B_ind(s,t)=(b−γ)t` is linear in `t`, so `B_eff(s)=β:=b−γ` is independent of `s` and
```
B_eff(L)=β log L,   B_L(L)=c_* log L,   B_eff(L)−B_L(L)=(β−c_*)log L.
```
Then equality/sign is independent of `L∈(1,∞)`, and the minimal missing scalar is the single pinned generator identity `β=c_*`. The section-compatible semigroup route therefore agrees with `(M)` but does not weaken it; the actual Wilson block map is not proved to satisfy exact semigroup composition or section compatibility, so both routes remain `OPEN` for actual 4D Wilson.

---

## 4. Cross-thread synthesis: minimal missing lemma for `C11-L4`

Combining the compatible lemmas from the campaign threads gives the following exact residual map for `C11-L4`:

| Component | Status after cross-thread exploitation | Residual / minimal missing lemma |
|---|---|---|
| `(O4c)`/`(LOC2*)`, complex-`B`, 23-pairing/Wick/`N_b`, uniform-in-background constants | `PROVED-CONDITIONAL` on the named Smith/Balaban readings `(W),(H),(A),(TL),(B5′),(A1-C)` | `C11-L1`/`C11-L2`/`C11-L3`; not closed unconditionally |
| Tail chart `M₀,R_G`, `V_∞=(I−M₀)⁻¹R_G`, `c₂^∞=B_eff`, quantitative history bound | `PROVED-CONDITIONAL` under `(A-cap)` or `(A-W)`/Dini; `COUNTEREXAMPLE` without it (CE-1/CE-2); total contraction gives the log slope, uniform `O_h(1)` history constants require `sup_j P_j log j<∞`; `(SI+)` alone insufficient | `C11-L5`; not implied by `(SI+)` |
| Value matching | **single scalar identity** `(M): c₂⁰+L(V_∞)+Q(V_∞,V_∞)=B_L`, equivalently `Δ=0` | **minimal missing lemma for actual Wilson**; equivalent to `β=c_*` only on a section-compatible exact semigroup; not implied by `(R1)∧(R3)` or any structural/positivity/finite-jet axiom |
| History independence | independent of value: explicit truth table (§2.3); conditional theorem under tail bound | `C11-L5` tail criterion |

**Minimal missing lemma (exact statement).** Under the named local readings and a quantitative tail/history bound plus `(SI+)`, `C11-L4` is equivalent to the single pinned scalar matching identity
```
(M)   c₂⁰ + L((I−M₀)⁻¹R_G) + Q((I−M₀)⁻¹R_G,(I−M₀)⁻¹R_G) = B_L = (17/(3π⁴)) log L.
```
No conjunction of separate pure-Wilson and feedback equalities is required; those are only a sufficient pair. The residual is `Δ=(c₂⁰−B_L)+L(V_∞)+Q(V_∞,V_∞)` and upper tuning only needs the single inequality `Δ≤0`. For actual 4D SU(2) Wilson, `M₀,R_G,c₂⁰,L,Q` are not evaluated in the audited corpus, so `(M)` is `OPEN`; the ledger item `C11-L4` moves from "two independent matching clauses / exact residual" to **one scalar cancellation identity plus an independent quantitative tail/history hypothesis**, with the inherited `C16-RESID` equivalence corrected.

**Sharpness summary.** The scalar `(M)` cannot be deduced from:
- `(R1)` alone or `(R3)` alone or `(R1)∧(R3)` (report-report countermodels);
- `(SI+)` alone (CE-2; neutral quadratic models);
- exact semigroup composition without section compatibility (scale sign reversal §3);
- finite jets at the pure-Wilson point, scheme covariance, or positivity/Gram structure (prior campaign counterexamples; Gram form permits both feedback signs in local gauge-invariant plaquette models; a companion exact two-plaquette Gaussian-determinant computation further shows the determinant feedback is non-additive, coordinate-dependent, and realizes both signs of the cascade shift; not restated here).

No actual-Wilson closure is claimed: `c₂^∞=B_L`, history independence, `B_eff=B_L`, `B_eff≤B_L`, Smith `E`, mass gap, and Clay remain `OPEN`.

---

## 5. Certified checks and reproducibility

From this report's directory run `python3 checks.py`; it writes `checks.log` (`SUMMARY PASS=38 FAIL=0 TOTAL=38`). The script is pure Python 3 stdlib (`fractions`), deterministic, and reads no files or network. It verifies:
- rational interval enclosures for `π, ln2, ln3, ln13` and hence `c_G, c_*, γ₂, A_L(3), B_L(3), A_L(13), B_L(13)`, `c_G²γ₂=17/(3π⁴)`, `B_L/A_L=17/(11π²)`, and `149/1000<B_L(13)<3/20`, `1/8<B_L(13)<3/20`;
- the exact residual identity on 324 rational parameters, the cancellation witnesses report-report, and the rational straddle `B_eff=149/1000` vs `3/20` around certified `B_L(13)` with `R1` and `R3` both false;
- the history/value independence witnesses, including exact contraction convergence and the neutral quadratic values `9/100`, `17/50`;
- exact Laurent-series verification of `B_ind(s,t)=bt+c₁(s)−c₁(s+t)` on 15 rational points, the seed values `3/2,1/2,−1/2`, the corrected identity `B_ind(s,s)/s=b−3γs`, the erratum values `2,1/2,−1` vs `2,1,0`, and the certified sign reversal of `B_eff−c_*` at `L=3` vs `L=13` for `b=159/100,γ=1/5`.

**Labels (once, consolidated):** residual identity, cancellation erratum, minimal-clause witnesses, corrected scale-section coefficient, rational straddle, and certified intervals are `PROVED` (exact algebra/combinatorial/model-class statements); the conditional equivalence `(M)`⇔`B_eff=B_L`⇔`c₂^∞=B_L` and the conditional master-chain statements are `PROVED-CONDITIONAL` on the named local readings and tail/history bound; the CE-1/CE-2, neutral quadratic, and scale-section models are `COUNTEREXAMPLE`/formal-model obstructions, not actual 4D Wilson counterexamples; actual 4D SU(2) Wilson `C11-L4`, `(O4c)`, `(SI+)`, `B_eff≤/=B_L`, Smith `E`, mass gap, and Clay are `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
