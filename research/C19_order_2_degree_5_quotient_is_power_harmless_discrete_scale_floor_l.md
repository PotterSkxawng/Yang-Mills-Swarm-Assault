# earlier report - Exploitation Reserve C19: the order-2 degree-5 quotient sector is power-harmless, and a discrete-scale repair of the floor-loss criterion

**Slot:** earlier report (Exploitation Reserve, Campaign C19: OPE/I1/Ward/reconstruction) · **Wave:** report · **Date:** 2026-12-23
**Deliverables:** this `REPORT.md`; `checks.py` (pure Python 3 stdlib, exact `Fraction`/integer arithmetic, deterministic, reads no files) → `checks.log` (**3235 PASS / 0 FAIL**).

---

## 0. Result card

| # | Result | Label |
|---:|---|---|
| 1 | **Erratum/repair to earlier report §0.3/§3.2 and earlier report §0.4 (consumer-impact claim).** The quotient obstruction `Hom_{B4}(Sym^2 R4⊗R4, Q)=4` is confirmed, but the claim that an unremoved `Q` (`d_C=5`) channel forces raw `σ=2` and breaks `σ<2` is **false**. The formula `σ(w,d;κ)=max(7-w,7-d+κ)` is the order-`m=0` Taylor formula (earlier report). `Q` occurs **only at even Taylor orders `m≥2`** (`Hom(R4,Q)=Hom(R4⊗R4,Q)=0`). By earlier report's exact order-`m` theorem, a degree-5 `Q` map at order `m` has `σ_m(w,5)=max(7-w,2-m)≤0` for all odd `w≥7`. At the only order outside `R^Tay`, `m=2`, the exact raw factor is `R_2(w,5)=a^{w-7}L²Σ_j s_j^{7-w}`, equal to `L²N` at `w=7` (critical log, `σ=0`) and bounded by `2L²` at `w≥9`; with coefficient log power `P`, `R_2≤2L²(1+\log(1/a))^{P+1}`. Thus the `Q` sector is **power-harmless** (`σ_Q≤0`, lattice contribution `O(β_N a²(1+\log(1/a))^{P+1})`, subleading by `O(a\log)` to the `d_C=6,m=0` channel). No `Q`-vanishing hypothesis or extra `Q` subtraction is needed for `σ<2`, `(IB_η)`, F3 or scalar reconstruction. The representation gap in Smith's `K_j` identity is real but harmless for the power margin. | `PROVED` / `ERRATUM` to earlier report, earlier report consequences |
| 2 | **Corrected conditional closure with explicit constants.** Under the same `(H-I1-unif)+(H-OPE-tail)` of earlier report (with the automatic finite-dimensional `Q` coefficient bound from `\|K_j\|`), augmenting Smith's `K_j` decomposition at `sec07.tex:2167` by the `m=2` term `L^{2(j+1-N)}s_{j+1}^4Σ_y σ^{(2)}_{Q,j}(∇²χ;V)(y)` leaves the summable residual bound `O(β_N a(1+\log(1/a))^{P+1})`, raw `O(a^{-1}(1+\log(1/a))^{P+1})`, `σ=1<2`, and `(IB_η)` for every `η∈(0,1)` unchanged (only enlarging `C'` by an `L`-dependent constant). The unique minimal downward-closed subtraction set remains `{0,4,5}` for the **order-zero** channels; the `m=2` quotient class does not add a new `σ=2` obstruction. | `PROVED-CONDITIONAL` on named open inputs |
| 3 | **Exact finite certification.** Independent 384-element `B4` character computation re-derives dims `21/120/84/36`, `Hom Q=(0,0,4,0,18,0,48,…)` (`r(r+1)²` at `m=2r`), `Hom(R4,Q)=Hom(R4⊗R4,Q)=0`; exact `Fraction` identities for `R_2(w,5)` across `L∈{2,3,4,5,7,16}, N≤8, w=7..15`; certified rational `ln` bounds for the `P≤3` log estimates; exact `L=2,N=4,w=7` witness `R_{m=0}=340` (`σ=2`) vs `R_{m=2}=16` (`σ_2=0`). | `PROVED` finite algebra (`checks.py`, 3235 PASS / 0 FAIL) |
| 4 | **Discrete-scale erratum/repair to earlier report Theorem 2.** With `κ_*=limsup_{s↓0} log g(s)/log(1/s)`, the claimed iff survival criterion is false for arbitrary measurable `g`: actual channel scales are only `s_j=L^{-m}`, `m=1..N`. Explicit `g=1` on powers of two and `g(s)=s^{-2}` otherwise has `κ_*≥2`, yet at `L=2` all `g(s_j)=1` and the ratio `R_j(1/2)≤1` survives. Correct criterion uses `κ_*^{disc}:=limsup_{m→∞} log g(L^{-m})/log(L^m)`: survival `⇔ κ_*^{disc}<1` (endpoint log rules unchanged). For power/log/polynomial floors (monotone/regular `g`) `κ_*^{disc}=κ_*`, so all earlier working reports applications are unaffected. | `COUNTEREXAMPLE` (abstract floor function) / `PROVED` repair |

---

## 1. The quotient `Q` and its Taylor-order power (repair of earlier report / earlier report consumer impact)

### 1.1 Confirmed `B4` module facts

Let `V4=Sym²(Λ²R⁴)` (dim 21), `L20=(R⁴⊗Λ²R⁴)/Λ³R⁴` (dim 20), `V5=L20⊗Λ²R⁴` (dim 120), `DF=R⁴⊗V4 ⊂ V5` (dim 84, total derivatives `∂(F_A F_B)`), `Q=V5/DF` (dim 36). Enumerating all 384 signed permutation matrices and computing characters via Newton's recurrence for `Sym^m R⁴` gives the exact table (also earlier report, earlier report, earlier report):

```
m                         0   1   2   3   4   5   6   7   8   9  10  11  12
Hom(Sym^m R4⊗R4, V4)     0   3   0  12   0  31   0  63   0 ...
Hom(Sym^m R4⊗R4, V5)     3   0  26   0  89   0 212   0 415 ...
Hom(Sym^m R4⊗R4, DF)     3   0  22   0  71   0 164   0 315 ...
Hom(Sym^m R4⊗R4, Q)      0   0   4   0  18   0  48   0 100 ...
```

At `m=2r`, `dim Hom(Sym^{2r}⊗R⁴,Q)=r(r+1)²`; all odd `m` vanish by central inversion (`-I`: source `(-1)^{m+1}`, `Q` sign `-1`) and by exact character inner products. In particular **`Hom(R4,Q)=Hom(R4⊗R4,Q)=0`**: `Q` cannot occur at Taylor order 0 or 1. The first occurrence is `m=2`, dimension 4 (also `m=4`: 18, `m=6`: 48, …).

### 1.2 Order-`m` channel power, not order-zero `σ=2`

earlier report §3.2 and earlier report §0.4 both wrote that a surviving `d_C=5` channel has `σ=7-d_C=2` by earlier report/299. That formula is the **order-zero Taylor** result. earlier report's exact order-`m` theorem (its Table 2.3) keeps the Taylor factor `(Ls_j)^m=s_{j+1}^m`:

```
R_m(w,d_C) = a^{w-7} L^m Σ_{j=0}^{N-1} s_j^{m+d_C-w},
σ_m(w,d_C) = max(7-w, 7-m-d_C),
critical log iff d_C+m=w.
```

For the `Q` sector (`d_C=5`, parity `w≡m+1 mod2`, so `w` odd `≥7` for even `m`):

```
σ_m(w,5) = max(7-w, 2-m) ≤ 0      for all m≥2 even, w≥7 odd.
```

Thus no `Q`-map, at any order, reaches the `σ=1` margin, let alone `σ=2`.

### 1.3 Exact bound for the only order outside `R^Tay`: `m=2`

Smith's degree-2 Taylor truncation keeps `m=0,1,2`; all `m≥3` terms are bounded by `R^Tay` with norm `≤C||χ||_{C³}L^{3(j+1-N)}||K_j||/||χ||_∞`. Since `Q` occurs only at even `m≥2`, the only quotient term outside `R^Tay` is at `m=2` (higher even `m≥4` are subsumed in `R^Tay`, factor `s_{j+1}^m≤s_{j+1}^3` for `s≤1`).

**Theorem 1 (Q-sector bound).** For `L≥2, N≥1, a=L^{-N}, s_j=aL^j`, `w≥7` odd, coefficient log power `P≥0`:

```
R_2(w,5;P) := a^{w-7}L² Σ_j s_j^{7-w}(1+log(1/s_j))^P
  ≤ 2L²(1+log(1/a))^{P+1},
lattice contribution = (β_N a²/(2D)) R_2 ≤ (L²/D) β_N a (1+log(1/a))^{P+1}.
```

**Proof.** At `w=7`, `p=7-w=0`, so `R_2(0)=L²N`, and `R_2(w,5;P)≤L²N(1+N\log L)^P`; since `N≤2(1+N\log L)` for all `N≥1,L≥2`, this is `≤2L²(1+\log(1/a))^{P+1}`. For `w≥9`, put `r=w-7≥2`; exact geometric summation gives

```
R_2(w,5;0) = L^{2+r}(1-L^{-rN})/(L^r-1) ≤ L^{2+r}/(L^r-1) ≤ L²·L²/(L²-1) ≤ 2L²,
```

and multiplying by `(1+N\log L)^P≤(1+\log(1/a))^P` gives the bound. Since `a≤1/2`, `a²≤a`; absorbing the fixed factor `1/(2D)` gives the lattice bound. `∎`

**Comparison with the leading `d_C=6,m=0` channel.** Exact `R_0(7,6)=a^{-1}L(1-a)/(L-1)`. Hence

```
R_2(7,5)/R_0(7,6) = a N L(L-1)/(1-a) = O(a\log(1/a)) → 0,
```

so the `Q` term is strictly subleading. For example at `L=2,N=4,w=7`: order-zero `d_C=5` formula gives `R_0(7,5)=340` (`σ=2`, load-bearing), while the actual `m=2` `Q` factor is `R_2(7,5)=16` (`σ_2=0`) - a ratio `85/4`; the order-zero ratio grows like `a^{-2}/N` as `N→∞`.

### 1.4 Corrected closure and scope of the representation gap

Smith's displayed identity at `sec07.tex:2167-2169` indeed omits the four `m=2` `Q`-maps (earlier report/earlier report/earlier report's finite-module gap stands), so the correct decomposition is

```
K_j(V_{j+1}) = Σ_{m=0}^2 L^{m(j+1-N)}s_{j+1}^4 Σ_y \tildeτ^{(m)}_j(∇^mχ)·W(V_{j+1})
 + L^{2(j+1-N)}s_{j+1}^4 Σ_y σ^{(2)}_{Q,j}(∇²χ;V_{j+1}) + R^Tay_j,
```

with `\tildeτ^{(2)}=0` (`Hom(Sym²R⁴⊗R⁴,V4)=0`) and `σ^{(2)}_{Q,j}` in the 4-dimensional `Hom(Sym²R⁴⊗R⁴,Q)`. Because `Hom_Q` is finite-dimensional, `|σ^{(2)}_{Q,j}|≤C_Q||K_j||_{j+1}/||χ||_∞` is automatic from the existing `||K_j||` bound (no new analytic hypothesis). Adding Theorem 1 to earlier report Theorem 4.1 gives, unchanged in exponent,

```
Σ_{m=0}^2 Σ_{d_C≥6} B_j^{(m)} + B_j^{Q,m=2}
  ≤ C' β_N a(1+log(1/a))^{P+1} (enlarged L-dependent C'),
raw pairing ≤ C'' a^{-1}(1+log(1/a))^{P+1},  σ=1<2,
```

hence `(IB_η)` for every `η∈(0,1)` (and endpoint `η=1` only if `P=0`), `(FT1)`, `thm:ward` on scalar-sector probes, `F3`, and (with `E`) scalar `E1`/Wightman reconstruction. **No `Q`-vanishing hypothesis and no additional `Q`-subtraction input is needed for the power margin.** The order-zero `d_C=5` channel of `V5` (which lies in `DF` but is still an OPE channel) remains load-bearing with `σ=2`; `SUBTRACT_LE5` for the residual OPE is unchanged. The representation gap is a bookkeeping/exact-identity issue for the low part `K_j`, not a `σ=2` obstruction.

---

## 2. Discrete-scale repair of earlier report Theorem 2 (`PROVED` / abstract `COUNTEREXAMPLE`)

earlier report defines `κ_*:=limsup_{s↓0} log g(s)/log(1/s)` for a general measurable inverse floor `g=1/w_min` and claims `sup_{N≥1,0≤j<N} R_j(η)≤C` for some `η>0` iff `κ_*<1`, where `R_j(η)=C_ratio q_j^{-1} a s_j^{-η}g(s_j)(1+\log(1/s_j))^P`.

**Counterexample to necessity of continuum `κ_*<1`.** Let `L=2` and
```
g(s)=1  if s=2^m (m∈Z),    g(s)=s^{-2} otherwise.
```
Every actual channel scale is `s_j=2^{j-N}=2^{-m}`, `m=N-j∈{1,…,N}`, so `g(s_j)=1`. With `P=0,q_j=1,η=1/2`: `R_j(1/2)=a s_j^{-1/2}=2^{-N+ (N-j)/2}=2^{-(N+j)/2}≤1` for all `N,j`; hence survival holds. Yet `s=3·2^{-m}→0` is not a power of two, so `g(s)=s^{-2}` and `log g(s)/log(1/s)=2` along this sequence; thus `κ_*≥2>1`. So `κ_*<1` is not necessary for arbitrary measurable `g`; the proof's step `g(s)≤s^{-(κ_*+ε)}` for all `s≤s_0` fails (it holds only if the limsup is over the actual scale set).

**Repaired criterion.** Put
```
κ_*^{disc} := limsup_{m→∞} log g(L^{-m}) / log(L^m) = limsup_{m→∞} log g(L^{-m})/(m log L).
```
Then `∃η>0, C<∞` with `sup_{N,j} R_j(η)≤C` **iff** `κ_*^{disc}<1`, with the same interior window `η∈(0,min(1,1-κ_*^{disc}))` and endpoint log rule (`P>0` open, `P=0` closed for pure power). Proof: `s_j=L^{-m}`, `m=N-j`; if `κ_*^{disc}+ε<1-η`, `g(L^{-m})≤L^{m(κ_*^{disc}+ε)}` for `m≥m_0`, so `a s_j^{-η}g(s_j)≤L^{-N}L^{m(η+κ+ε)}≤L^{-N(1-η-κ-ε)}` times logs absorbed; conversely at `j=0` (`m=N`), boundedness gives `g(L^{-N})≤C L^{N(1-η)}(1+N\log L)^{-P}`, hence `κ_*^{disc}≤1-η`. Since `κ_*≥κ_*^{disc}`, `κ_*<1` is a *sufficient* condition; for power, log, polynomial or regularly varying floors (the earlier working reports applications) `κ_*^{disc}=κ_*`, so the consumer chain and all constants of earlier report §§3-4 are unchanged.

---

## 3. Exact checks and reproducibility

Command: `python3 the working archive report/checks.py > the working archive report/checks.log 2>&1` → **TOTAL PASS 3235 FAIL 0**. Contents:
- 384 signed permutation matrices; exact characters of `R4, Λ², Λ³, L20, V4=Sym²(Λ²), V5, DF, Q`; dimensions `21/120/84/36`; central signs `+21/-120/-84/-36`; full `Hom` table `m=0..12`; closed form `r(r+1)²`; `Hom(R4,Q)=Hom(R4⊗R4,Q)=0`.
- Exact `Fraction` channel sums for `Q` `m=2,d_C=5`, `L∈{2,3,4,5,7,16}, N=1..8, w=7..15 odd`: closed forms `L²N` (`w=7`) and `L^{w-5}(1-a^{w-7})/(L^{w-7}-1)` (`w≥9`), exact inequalities `R≤L²(N+1)`, `R≤2L²` (`w≥9`), `σ_m=0`; rational `ln L` enclosures verifying the `P=0..3` bounds and lattice absorption; leading `d_C=6,m=0` closed form and exact ratio `aNL(L-1)/(1-a)`.
- Exact erratum witness `L=2,N=4,w=7,d_C=5`: `R_{m=0}=340`, `R_{m=2}=16`, ratio `85/4`.
- Exact wild-`g` counterexample: `g=1` on all dyadic actual scales, `g(3·2^{-m})=9·2^{-2m}` exact, survival `R_j(1/2)≤1`, and repaired discrete-scale survival checks `L∈{2,3,5,16}`.

---

## 4. Status and labels (once)

The finite `B4` Hom table, the `Q`-sector exact raw bound, the corrected `K_j` decomposition with `Q` term, the exact erratum witness, and the discrete-scale counterexample/repair are `PROVED` (finite algebra / exact computation) or `COUNTEREXAMPLE` (abstract floor function), with the conditional closure `PROVED-CONDITIONAL` on earlier report's named open `(H-I1-unif)+(H-OPE-tail)`. All actual 4D SU(2) Wilson targets - `(I1)/(H-I1-ext)`, the `R_ν`-frame OPE with exact coincident subtraction, `(I2)`, the density/operator floor, `E`, scalar `E1`, Wightman reconstruction and the mass gap - remain `OPEN`; Clay remains unsolved. No actual-Wilson theorem or counterexample to Yang-Mills is claimed. Credits: earlier report (order-`m` channel theorem), earlier report/314/484 (degree-5 `Q` obstruction and explicit intertwiner certificate), earlier report (floor-loss consumer chain), earlier report/322/486 (C19 context and verifier audits).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
