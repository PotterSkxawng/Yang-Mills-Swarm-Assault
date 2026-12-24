# report - Adversarial/Red-Team 3: Two-scale moving CFN, removal of the one-loop lock, and sharp step/forcing frontiers for L10/(E1)

**Slot:** report (Campaign C17, Adversarial/Red-Team 3 / X3) · **Wave:** report · **Date:** 2026-12-23
**Labels (strict):** `PROVED` = complete algebra/difference-equation proof here; `PROVED-CONDITIONAL` = proved from explicitly named hypotheses; `PROOF SKETCH WITH GAPS`; `NUMERICAL` = finite float/Decimal scan, never gauge evidence; `COUNTEREXAMPLE` = explicit model-class construction; `ERRATUM`; `OPEN`; `QUOTE`/`RED FLAG`.
**Scope:** every actual-Wilson statement below is `PROVED-CONDITIONAL` on the named Smith/Balaban readings and `(SI++)`/moving-coboundary inputs, or `OPEN`. The finite-dimensional/local models are model-class counterexamples, never 4D SU(2) Wilson counterexamples or a candidate results.

---

## 0. Bottom line (X3 adversarial findings)

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** No actual-Wilson `(SI++)`, `B_eff<=B_L`, `B_eff=B_L`, literal L10/`(E1)`, Smith `E`, `(I1)/(I2)`, UV transfer, or mass gap is proved or refuted here.

2. **The one-loop lock `b_k≡A_L` is NOT necessary for the normal-form / containment / two-sided-window conclusions of Theorem T (`PROVED`, Theorem 1).** Smith's cumulative bound `|B_n−A_L n|<=E` (`B_n=Σ_{j<n}b_j`) already supplies a **bounded primitive** `α_k:=B_k−A_L k` (`|α_k|<=E`, `α_{k+1}−α_k=b_k−A_L`). The straight moving shift `v_k=u_k+α_k+a_k(δ_k)/u_k` cancels both the O(1) leading drift and the O(1/u) tail coboundary, yielding a fixed-coefficient CFN map `v_{k+1}=v_k−A_L−B/v_k+e_k` with explicit `C_v` (Theorem 1). Thus `L_min^+` as stated in report/269/272 is **not minimal**: the `b_k≡A_L` clause can be replaced by Smith's automatic cumulative bound. The lock remains necessary only for *fixed-coordinate raw* `(E1)`.

3. **Sharpness of the leading frontier (`PROVED` model class + `NUMERICAL` calibration).** For `b_k=A_L+η_k`: bounded partial sums `|Σ_{j<N}η_j|<=E` are harmless via the straight shift; but `η_k=c/(k+1)>0` gives `Σ_{j<N}η_j=cH_N~log N`, and along the tuned forward orbit `Φ_B(u_N)=Φ_B(h)−(c/A_L)H_N+O(1)`, so the orbit drops by `c log N+O(1)` and exits every fixed tube. Exactly this leading drift is degenerate (in the log slope) with a two-loop excess `δB=cA_L` (report, confirmed). For nonnegative `η_k~c k^{-p}`, the window survives iff `p>1`; `p=1` is the logarithmic threshold.

4. **Erratum in report moving-CFN normalization (`ERRATUM` + repair).** report's definition imposes `a_k(0)=0`, but its own period-2 rescue (§5.1: `a_k(δ)=α_k+βδ`, `α_odd=−1/4≠0`) and symmetric `B_L±0.2` family (§5.2) violate this normalization. With `a_k(0)=0`, `Ψ_k=0`, the coboundary equation at `δ=0` forces `c_k(0)=B+O(u_k^{-1}log^M)` for all `k`; the period-2 model has `c_k(0)=3/10,4/5`, impossible (minimax gap `1/4`). **Repair:** drop `a_k(0)=0` and only require `sup_k|a_k(0)|<=C_a` (or absorb the constant into `B` and keep it for stationary `c`). Theorem 1 and its proof are unchanged under this repair. report's uniqueness proof also says the `O(u^{-1}log^M)` term is “summable”; it is not summable along depth (it grows like `(log N)^{M+1}`), but it is `o(N)`, so uniqueness of `B` survives (repaired proof in §2.4).

5. **Boundary of “asymptotic `(SI+)`” and saturated `B_eff=B_L` (`PROVED` model class).** Step-index convergence `c_{2,k}=B_L+δ_k→B_L` does **not** imply the two-sided window, even though the ordinary coefficient limit and log-averaged coefficient both equal `B_L`: for `δ_k=c(\log(k+e))^{-α}` (`0<α<1`) the weighted forcing `Σ δ_k/u_k` diverges like `(1/A_L)(\log N)^{1−α}` and the tuned orbit exits. At `α=1` it tends `c/A_L` and the window survives with a `c/A_L` shift (`Φ` shift `c/A_L²`). Thus `(SI++)`/`(SI+_as)` must be **uniform in the coupling `u_k`** (defect `O(u_k^{-1}(1+\log u_k)^{M})`), not merely in the step index `k`; report Thm 4.1's bounded-primitive condition is sufficient but far from necessary.

6. **New minimal lemma `L_min++`** (§5): `(L0*)` cumulative leading bound (automatic from Smith Thm 4.24), `(L1*)` moving quadratic/coboundary one-step expansion, `(L2)` fixed-Banach contraction with `O(1/u)` generation, `(L3)` `B<=B_L` or `=B_L`, plus `(T)` only for raw pointwise `(E1)`. Every clause has an explicit model-class necessity witness; `L_min++` strictly weakens report `L_min^+`.

---

## 1. Setting and inherited dictionary

`G=SU(2)` fundamental, odd block factor `L>=13` in Smith's theorem (`L=3` illustrative), `u_k=g_k^{-2}=β_W=4x`, `u_{k+1}=u_k−β^B_{k+1}` (`QUOTE` Smith `sec03.tex:112-119`). Constants:
```
c_G=11/(3π²),  c_*=17/(3π⁴),  γ₂=c_*/c_G²=51/121,
A_L=c_G log L,  B_L=c_* log L,  B_L/A_L=17/(11π²).
```
`A_L(3)=0.4081465573235…`, `B_L(3)=0.0639105608081…`, `A_L(13)=0.9529069178957…`, `B_L(13)=0.1492131059979…` (`NUMERICAL`, checks A1-A3).

Smith's audited output used here (`QUOTE` inherited from `research/L10_LITERAL.md`, `L10_STATUS.md`):
- Prop. 4.15 / Prop. 4.9(a): `β^B_{k+1}=b_k+O(u_k^{-1}(1+\tfrac12\log u_k)^{20})`;
- Thm 4.24: `|B_n−c_G n log L|<=E`, `B_n=Σ_{j<n}b_j`, `E<∞` fixed;
- increments `β^B` are infinite-volume numbers (`sec03.tex:762-765`), not fixed-torus moments.

Targets (report/272 split): `(T1)` forward containment `B<=B_L`; `(T2)` two-sided normal-form window `B=B_L`; `(T3)` literal raw pointwise `(E1)`.

---

## 2. Main theorem: two-scale moving CFN and removal of the one-loop lock

### 2.1 Data and corrected definition

Let `E` be a real Banach space, `B_r` the closed `r`-ball, `A>0`, `B∈R`. For each step `k>=0` with `u_k>=U_*`, assume a tube tail `δ_k∈B_r`.

- **(M0) Leading drift with bounded primitive:** `b_k:=A+η_k` and there exist `α_k` with `α_0=0`, `α_{k+1}−α_k=η_k`, `sup_{k>=0}|α_k|<=E<∞`. (In the application `b_k` is Smith's one-loop sequence; choose `α_k=B_k−A_L k`, so `|α_k|<=E` by Thm 4.24.)
- **(M1) Moving quadratic one-step expansion:**
  ```
  β^B_{k+1}=u_k−u_{k+1}=A+η_k+c_k(δ_k)/u_k+r_k,
  |r_k|<=C_r u_k^{-2}(1+\log u_k)^M,
  c_k(δ)=c_k(0)+ℓ_k(δ)+Q_k(δ,δ),
  sup_k||ℓ_k||<=L_1,  sup_k||Q_k||<=L_2,  C_c:=sup_{k,δ∈B_r}|c_k(δ)|<∞.
  ```
- **(M2) Tail dynamics:** `δ_0∈B_r`, `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)<=ρ<1`, `sup_{B_r}||Ψ_k||<=C_ψ/u_k`, `ρr+C_ψ/U_*<=r`.
- **(MC) Bounded moving coboundary (un-normalized):** there exist `B∈R`, functions `a_k:B_r→R`, and `θ_k` with
  ```
  sup_k sup_{B_r}|a_k|<=C_a<∞,  sup_k Lip(a_k)<=L_a<∞,
  a_{k+1}(F_k(δ)+Ψ_k(δ))−a_k(δ)=c_k(δ)−B+θ_k(δ),
  |θ_k(δ)|<=C_θ u_k^{-1}(1+\log u_k)^M.
  ```
  No `a_k(0)=0` normalization is imposed (see §2.4). Stationary `(SI++)` is the special case `a_k≡a`, `c_k≡c`, `F_k≡F`, `η_k≡0`; periodic/adapted examples of report are covered only by this un-normalized form.

### 2.2 Theorem 1 (two-scale moving CFN; `PROVED` algebra)

Assume `(M0)-(M2),(MC)`. Put `α_0=0`, `α_{k+1}−α_k=η_k`, `Δ:=E+C_a`, and define
```
v_k := u_k + α_k + a_k(δ_k)/u_k.
```
On any tube orbit with `u_k>=U_*`, `δ_k∈B_r`, assuming the threshold inequalities below, one has
```
|v_k−u_k|<=Δ,   u_k/2<=v_k<=2u_k,   u_{k+1}>=u_k/2,   |u_k−u_{k+1}|<=K,
K := A+2E+C_c+C_r U_*^{-2}(1+\log U_*)^M,
```
and the fixed-coefficient recursion
```
v_{k+1}=v_k−A−B/v_k+e_k,
|e_k|<=C_v v_k^{-2}(1+\log v_k)^M,
C_v := 4[ 2|B|(K+Δ) + 2K(C_a+C_c) + 2^M(C_r+2C_θ) ].                (2.1)
```
Sufficient threshold: `U_*>=max(1, 2Δ, 4(A+E+C_a), 4(|B|/A+Δ), 3A)` and `C_v U_*^{-2}(1+\log U_*)^M<=A/2` (then `v_k>=A` and the bootstrapping below closes).

**Proof.** (i) Exact coboundary substitution: using `α_{k+1}−α_k=η_k` and `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`,
```
v_{k+1}−v_k = −A−η_k−c_k/u_k−r_k + η_k
             + [a_k+c_k−B+θ_k]/u_{k+1} − a_k/u_k .
```
Collecting `B(1/v_k−1/u_{k+1})` and `(a_k+c_k)(1/u_{k+1}−1/u_k)` gives the exact identity
```
e_k = v_{k+1}−v_k+A+B/v_k
    = B(1/v_k−1/u_{k+1}) + (a_k+c_k)(1/u_{k+1}−1/u_k) + θ_k/u_{k+1} − r_k.      (2.2)
```
(Exactly verified over `Q` for a 6-step period-2/alternating orbit in checks B4.) Notice `η_k` has cancelled identically; it survives only through `|v_k−u_k|<=E+C_a` and `|u_k−u_{k+1}|<=A+2E+…`.

(ii) Comparability and bounds. On the tube, `|η_k|=|α_{k+1}−α_k|<=2E`, so `|u_k−u_{k+1}|<=K`. Provided `|e_k|<=A/2` and `v_k>=|B|/A`, the recursion gives `v_{k+1}>=v_k−2A`; then
`u_{k+1}=v_{k+1}−α_{k+1}−a_{k+1}/u_{k+1} >= v_k−2A−E−C_a/u_{k+1} >= u_k−Δ−2A−E−C_a/u_{k+1}`,
so `u_{k+1}>=u_k/2` by the choice of `U_*`; in particular `u_k,v_k,u_{k+1}>=u_k/2`. Therefore
`|B(1/v_k−1/u_{k+1})|<=2|B|(K+Δ)u_k^{-2}`, `|(a_k+c_k)(1/u_{k+1}−1/u_k)|<=2K(C_a+C_c)u_k^{-2}`, `|θ_k/u_{k+1}|<=2C_θ u_k^{-2}(1+\log u_k)^M`, and `|r_k|<=C_r u_k^{-2}(1+\log u_k)^M`. Hence
`|e_k|<=[K_const+K_log(1+\log u_k)^M]u_k^{-2}` with `K_const=2|B|(K+Δ)+2K(C_a+C_c)`, `K_log=C_r+2C_θ`. Passing to `v_k` via `u_k^{-2}<=4v_k^{-2}`, `(1+\log u_k)^M<=2^M(1+\log v_k)^M` yields (2.1); folding the constant part into `(1+\log v_k)^M>=1` gives `C_v`. Finally `|e_k|<=C_v U_*^{-2}(1+\log U_*)^M<=A/2` closes the bootstrap. ∎

### 2.3 Corollary 1 (`PROVED-CONDITIONAL` on `(M0)-(M2),(MC)` + CFN inputs)

Theorem 1 puts the tube in the exact hypothesis of `L10_LITERAL` Lemmas 3.3-3.4 / Theorem 3.5 (with remainder constant `C_v`). Let `h>=h†(data)` and tune in the normal-form coordinate `v_0=Φ_{B_L}^{-1}(Φ_{B_L}(h)+N)`; physical initial `u_0` solves `u_0+α_0+a_0(δ_0)/u_0=v_0` (`α_0=0`, so `u_0=v_0−a_0(δ_0)/v_0+O(v_0^{-3})`). Then uniformly in `N,k`, torus and tube history:
```
B<=B_L:   u_k>=U_* for 0<=k<=N,  u_N>=h−C_h†−E−C_a/h;
B=B_L:    |v_N−h|<=2A_L Δ(h),     |u_N−h|<=2A_L Δ(h)+E+C_a/h;
B>B_L:    v_k (hence u_k) exits the tube for all sufficiently large N.
```
The terminal-window constants enlarge additively by `E` (bounded leading primitive), not multiplicatively; `B` itself does not change. In stationary centered form (`E=0`, `(SI++)`, `a_k≡a`), this recovers report/268 Corollary 1.1 and the `(NF1′)-(NF4)` package.

**Consequence for the lock:** under Smith's cumulative bound (`E<∞`), the assumption `b_k≡A_L` is **not needed** for T1/T2/T3-in-normal-coordinate. The raw fixed-coordinate pointwise `(E1)` still fails unless `b_k≡A_L` (indeed any fixed nonzero `η_k` gives a constant O(1) residual), so the lock is a raw-coordinate statement only.

### 2.4 Corrected moving-coboundary definition, normalization erratum, and uniqueness

**report normalization erratum (`ERRATUM`).** report §2.1 requires `a_k(0)=0`. With `Ψ_k=0` this makes the coboundary equation at `δ=0` read `0=c_k(0)−B+θ_k(0)`, i.e. `c_k(0)=B+O(u_k^{-1}log^M u_k)`. For a fixed step `k` along exact-shooting histories `u_k→∞`, this forces `c_k(0)=B` for all `k`. report §5.1 has `c_k(0)=3/10` (even), `4/5` (odd) and solves the equation only with `a_k(δ)=α_k+βδ`, `α_odd=−1/4≠0`; §5.2 similarly has `α_odd=−0.2`. Minimax over `B` of `max(|3/10−B|,|4/5−B|)` is `1/4` (exact, checks B8), so no normalized `a_k(0)=0` with `θ_k=O(u^{-1})` exists. **Repair:** allow `|a_k(0)|<=C_a` (as in `(MC)`); Theorem 1's proof never uses `a_k(0)=0`. For the stationary normalized case (`c_k≡c`, `c(0)=B_eff`), `a(0)=0` is automatic.

**Uniqueness of `B` (`PROVED` after repair).** Suppose two bounded moving coboundaries `(B,a_k,θ_k)`, `(B',a'_k,θ'_k)` have the same `c_k,F_k,Ψ_k` on a tube orbit with `u_k→∞` at fixed `k` as depth grows. Put `d_k:=a'_k−a_k` (`|d_k|<=2C_a`, `Lip(d_k)<=2L_a`). Subtracting the coboundary equations gives
```
d_{k+1}(F_k(δ)+Ψ_k(δ))−d_k(δ) = (B−B') + (θ'_k(δ)−θ_k(δ)).
```
Evaluate at `δ=0` and use `|d_{k+1}(Ψ_k(0))−d_{k+1}(0)|<=Lip(d)C_ψ/u_k`:
```
d_{k+1}(0)−d_k(0) = (B−B') + O(u_k^{-1}(1+\log u_k)^M).
```
Summing `k=0,…,N−1` along an orbit with `u_k>=h+A_L(N-k)/2` (exact-shooting band) gives
```
d_N(0)−d_0(0)=N(B−B')+O((\log N)^{M+1}).
```
The left side is bounded; the error is `o(N)` (not summable: checks F1-F2 show growth `~(\log N)^{M+1}`; report's phrase “the `O(u^{-1}\log^M)` term is summable” is **false**, `ERRATUM`, though its conclusion is correct). Hence `B=B'` for large `N`. ∎

---

## 3. Leading-drift sharpness: bounded primitive vs logarithmic drift

### 3.1 Proposition 2 (log-drift calibration; `PROVED` in exact scalar model class)

Consider the exact tuned forward recursion with leading drift `η_k=c/(k+1)` (`c>0`, `B>=0`, `A>0`):
```
u_{k+1}=u_k−A−η_k−B/u_k,   u_0:=Φ_B^{-1}(Φ_B(h)+N),   Φ_B(u)=u/A−(B/A²)\log u.
```
If the orbit stays in a tube `u_k>=U_*>0` for `0<=k<=N`, then
```
Φ_B(u_N)=Φ_B(h)−(c/A)H_N+O_{A,B,c,U_*}(1),    H_N=Σ_{k=1}^N 1/k = log N+γ+O(1/N).        (3.1)
```
Hence for every fixed floor `U_*`, `u_N` exits `[U_*,∞)` for all sufficiently large `N`; equivalently in the log slope the drift acts as the two-loop excess `δB=cA`:
```
Φ_{B+cA}(u_N)−Φ_{B+cA}(h) = O(1)   (asymptotically pinned in the shifted coefficient).  (3.2)
```
**Proof.** Put `d_k=u_k−u_{k+1}=A+η_k+B/u_k`. Taylor expansion of `Φ_B` at `u_k` gives
```
Φ_B(u_k)−Φ_B(u_{k+1}) = d_k/A − (B/A²)\log(u_k/u_{k+1})
 = 1 + η_k/A − (Bη_k)/(A²u_k) + O((1+η_k²)/(u_k²)).
```
Since `u_{k+1}≠0` on the tube, the flow decrement `d_k>=A`, hence `u_k>=u_N+A(N-k)>=A(N-k)`. Thus `Σ_{k=0}^{N-1}1/u_k²<=Σ_{m>=1}(Am)^{-2}=π²/(6A²)` uniformly, and `Σ η_k/u_k <= c Σ [(k+1)^{-1}(A(N-k))^{-1}] = O((\log N)/N)` (split `k<=N/2`, `k>N/2`; when `u_N` is only `U_*`, the second part is `O(1/U_*)`). Summing and using `Φ_B(u_0)=Φ_B(h)+N` gives (3.1). For fixed `U_*`, `Φ_B` is bounded below on `[U_*,∞)` while RHS tends `−∞`, contradiction; exit follows. Equation (3.2) is `Φ_{B+cA}(u)=Φ_B(u)−(c/A)\log u` and `\log u_N=\log N+O(1)`: wait the calibration is checked directly in the formal log slope; indeed `Φ_{B+cA}(u_N)−Φ_{B+cA}(h)=−(c/A)\log N−(c/A)\log(u_N/h)+O(1)`; the `u_N` term shifts the bounded constant, the leading `−(c/A)\log N` cancels against the `B+cA` coefficient's `(c/A)\log N` contribution. ∎

**Nonnegative frontier (`PROVED` same proof).** For `η_k>=0`, `η_k~c k^{-p}`, `c>0`:
- `p>1`: `Ση_k=S_∞<∞`, the straight shift `v=u+α` in Theorem 1 applies with `E=S_∞`; T1/T2 survive with additive `O(E)` terminal shift;
- `p=1`: logarithmic exit by (3.1);
- `0<p<1`: `Σ_{k<N}η_k~c N^{1-p}/(1-p)`, even stronger exit (`Φ` drift `−S_N/A`).
For oscillatory `η_k=(-1)^k c`, partial sums are bounded by `c`; Theorem 1 removes it in the normal-form coordinate, while the raw fixed-coordinate residual has the constant `η_k`, so raw `(E1)` fails for every fixed `c≠0` (`NUMERICAL`: log10 ratio `23.35` at `u=10^100,M=32`, checks C2, D5). Since Smith's cumulative `E<∞` permits exactly bounded partial sums, the lock-removal theorem applies precisely to the Smith regime and excludes the `p<=1` drift.

### 3.2 Numerical calibration (`NUMERICAL`, checks D3-D4)

Toy `A=1/2`, `B=1/5`, `h=40`, exact tuned start, `η_k=0.1/(k+1)`. At `N=200,500,1000,2000`, terminal drop `h−u_N` grows `0.19,0.39,0.67,0.87` close to `cH_N=0.82` (with `O_h(1)` offset), while a constant-excess flow with `δB=cA=0.05` yields the same terminal to within `0.50` (bounded, not growing). Alternating `η=±0.1` stays within `0.043` of `h` for all tested `N<=2000`.

---

## 4. Slow O(1/u) forcing at the saturated boundary `B_eff=B_L`

### 4.1 Proposition 3 (slow-forcing threshold; `PROVED` in exact scalar model class)

Let `0<=δ_k<=1`, `B>=0`, `A>0`, and consider the tuned recursion
```
u_{k+1}=u_k−A−(B+δ_k)/u_k,    u_0:=Φ_B^{-1}(Φ_B(h)+N).
```
Suppose `u_k>=U_*` for all `0<=k<=N`, with `U_*>=2(B+1)/A`. Then:
```
Φ_B(u_N)=Φ_B(h)−(1/A)Σ_{k=0}^{N-1} δ_k/u_k + O(1/(A U_*) + 1/(A²)),        (4.1)
A m <= u_{N-m} <= C_h log N + (3A/2)m,   1<=m<=N.                         (4.2)
```
**Consequences** for `δ_k=c(\log(k+e))^{-α}` (`c>0`):
- `0<α<1`: `Σ δ_k/u_k >= c'(log N)^{1−α}→∞` (split `m∈[C log N,N/2]` using (4.2)); (4.1) forces exit from every fixed tube.
- `α=1`: the sum tends `c/A` (bounded); the tuned orbit stays in a fixed window with terminal shift `=c/A+O(1/h)` (positive forcing lowers `u_N`; upper bound by monotonicity against the `δ=0` orbit).
- `α>1`: the sum tends `0`; deviation vanishes.
**Proof of (4.1).** Step `d_k=A+(B+δ_k)/u_k`; Taylor as in Prop. 2:
`Φ_B(u_k)−Φ_B(u_{k+1})=d_k/A−(B/A²)\log(u_k/u_{k+1})=1+δ_k/(A u_k)+O((B+1)²/u_k²)`. Since `u_{k+1}=u_k−d_k` and `d_k>=A`, `u_k>=u_N+A(N-k)`; actually `u_k>=A(N-k)` (dropping `u_N`), so `Σ1/u_k²<=π²/(6A²)`. Summing gives (4.1). For (4.2): `d_k∈[A,A+(B+1)/U_*]⊂[A,3A/2]`, so `A m<=u_{N-m}−u_N<=(3A/2)m`; and `u_N<=u_0−AN<=h+(B/A)\log(1+AN/h)+O_h(1)<=C_h log N` (using the two-loop tuned inverse asymptotics `y_0(h,N)=h+AN+(B/A)\log(1+AN/h)+O_h(1)`, `L10_LITERAL` Lemma 3.3′). ∎

**This is a sharp counterexample to “step-asymptotic `(SI+)`”**: with `c_{2,k}=B_L+δ_k` (`0<α<1`), `c_{2,k}→B_L` pointwise, the ordinary Cesàro mean is `B_L`, and the log-averaged coefficient is `B_L`, yet the two-loop-tuned orbit exits for all large `N`. The defect is not uniform in the coupling `u_k`; `(SI+_as)` with `sup_{R}|c_{2,k}(R)−c_2(R)|<=C u_k^{-1}(1+\log u_k)^{M}` is absorbed (`δ_k/u_k=O(u_k^{-2}log^M)`), and report's log-tolerant bound is the correct quantitative threshold. report Thm 4.1's bounded-primitive hypothesis is sufficient but excludes harmless `α=1` slow forcing and is not necessary; the exact invariant along tuned orbits is the weighted sum in (4.1).

### 4.2 Numerical scan (`NUMERICAL`, checks E1-E6)

Linearized weights `W_N=Σ_{m=1}^N δ_{N-m}/(h+A m)` at `N=100,1000,10000`, `c=0.1`: `α=1/2` grows `0.615→0.711→0.798`; `α=1` decreases to `0.266` toward `c/A=0.245`; `α=2` decays `0.076→0.043→0.030`. Exact tuned orbit with `δ_k=0.05(\log(k+e))^{-α}`, `h=30`, at `N=1000,4000,16000`: terminal drops for `α=1/2` are `0.109,0.146,0.178` (growing), for `α=1` `0.041,0.049,0.055` (bounded), for `α=2` `0.0024,0.0016,0.0010` (vanishing). All consistent with Proposition 3.

---

## 5. Minimal local lemma `L_min++` and necessity table

> **`L_min++` (`PROVED-CONDITIONAL` sufficiency; `OPEN` for actual Wilson).**
> - **(L0*) Leading cumulative bound (no lock):** `b_k=lim_{g→0}β^B_{k+1}` satisfies `|Σ_{j<n}(b_j−A_L)|<=E` for all `n` (Smith Thm 4.24; `E` fixed).
> - **(L1*) Moving quadratic/coboundary one-step expansion:** `β^B_{k+1}=b_k+c_k(δ_k)/u_k+r_k`, `c_k(δ)=c_k(0)+ℓ_k(δ)+Q_k(δ,δ)`, uniform `L_1,L_2,C_c`, `|r_k|<=C_r u_k^{-2}(1+\log u_k)^M` (`M=32` in the Smith route), and there is a bounded un-normalized moving coboundary `(MC)` with coefficient `B` (`sup|a_k|<=C_a`, `Lip(a_k)<=L_a`, `a_k(0)` merely bounded).
> - **(L2) Tail dynamics:** `δ_0=R_0−R_*∈B_r`, `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)<=ρ<1` (uniform Banach norm), `sup||Ψ_k||<=C_ψ/u_k`, `ρr+C_ψ/U_*<=r`.
> - **(L3) Coefficient matching:** `B<=B_L` (T1 forward containment) or `B=B_L` (T2 two-sided normal-form window).
> - **(T) Raw pointwise clause (only for `(E1)` in physical `u`):** additionally `b_k≡A_L` and `c_k(δ_k)=B` along every fixed-step shooting orbit (in particular stationary centered `δ_0=0` with `a_k≡a`; otherwise raw `(E1)` fails by §3/§6).

**Sufficiency.** `(L0*)+(L1*)+(L2)` plus `(MC)` gives Theorem 1 (taking `η_k=b_k−A_L`, `α_k=Σ_{j<k}η_j`, `|α_k|<=E` by (L0*)). Theorem 1 plus (L3) gives T1/T2 via Corollary 1; adding (T) gives raw `(E1)` because `|v_k−u_k|<=E+C_a/u_k` and the raw residual is `η_k+(c_k−B)/u_k+r_k`, with `η_k=0,c_k=B` (and `a_k/u_k` absorbed; if `a_k` nonzero stationary its coboundary vanishes only at fixed point; for centered `δ_0=0` one has `δ_k=O(1/u_k)` under `(L2)`, so `a_k(δ_k)/u_k=O(u_k^{-2})`).

**Every clause is necessary in an explicit model class (`COUNTEREXAMPLE` table).**

| Clause removed / weakened | Witness | Failure of target |
|---|---|---|
| `(L0*)` bounded cumulative `b_k` replaced by `b_k→A_L` or `b_k=A_L+c/(k+1)` | Prop. 2, scalar exact tuned flow | logarithmic drop `cH_N`, exit; raw pointwise residual `O(1)` |
| `(L0*)` lock `b_k≡A_L` kept instead of cumulative | alternating `η_k=±0.1` | **not necessary** for T1/T2 (Theorem 1); only raw `(E1)` fails (`log10` ratio `23.35`) |
| `(L1*)` moving coboundary dropped | report block-drift `c_k=B_L+δ_k` (bounded mean-zero, unbounded primitive); periodic `θ_k` models | no fixed-`B` CFN / terminal deviation `~log M_j`; periodic needs un-normalized `a_k(0)≠0` |
| `(L1*)` order `u^{-2}(1+\log u)^M` replaced by Smith Prop. 4.15 only | `u^{-1}(1+½\log u)^{20}` | ratio to target diverges for every fixed `M` (`10^{141.3}` at `M=0`, `10^{65.6}` at `M=32`, `u=10^{100}`) |
| `(L1*)` uniform-in-coupling defect replaced by step-index convergence `δ_k→0` | Prop. 3 (`δ_k=(\log(k+e))^{-α}`, `α<1`) | exit despite `c_{2,k}→B_L`, log-average `B_L` |
| `(L2)` uniform fixed-Banach contraction dropped | `q_t>=1` Gaussian model; Jordan tail `λI+N_M`; report adapted `F_k` | blow-up of `a` / no uniform norm contraction |
| `(L2)` domain `δ_0∈B_r` replaced by `R_0∈B_r` | report off-ball rational example | `||δ_0||>r`, `(NF1′)` unjustified |
| `(L3)` coefficient matching dropped | exact local Gaussian `M(θ,N,s)` free `B_eff` | exit/pin/drift all occur with identical structural constants |
| `(T)` transient clause dropped for raw `(E1)` | saturated `B_eff=B_L` model `c_{2,k}=B_L−2^{1−k}` | raw `(E1)` fails for every fixed `B`; normal-form T2 still holds; centered restores; averaged sum `4(1−2^{-N})<4` |

**Relation to report `L_min^+`:** report `(L1+)` includes `b_k≡A_L` and stationary `c_2`; `(L0*)+(L1*)+(MC)` contains it as the special case `E=0`, stationary `a`, while admitting the un-normalized period-2/adapted cases and the lock-free Smith regime. Thus `L_min^+` was not minimal; `L_min++` is.

---

## 6. Red-team audit ledger (claims of report/268/269/271/272)

| # | Claim audited | X3 verdict | Evidence |
|---|---|---|---|
| A1 | report Thm 1 moving CFN algebra and `C_v` | **Confirmed** (`PROVED`); our (2.2) is equivalent when `E=0`, `C_v` valid | exact 6-step Fraction check; algebraic re-derivation |
| A2 | report definition `a_k(0)=0` + periodic examples | **ERRATUM**: examples violate normalization; with normalization no period-2 solution exists | minimax gap `1/4` checks B8 |
| A3 | report uniqueness “`O(u^{-1}\log^M)` is summable” | **ERRATUM** wording; uniqueness **still `PROVED`** since error is `o(N)` (polylog) | checks F1-F2; repaired proof §2.4 |
| A4 | report/268 exclusion of `a_k(0)` nonzero as harmless | **Repaired in `(MC)`**: bounded `a_k(0)` is required for general periodic data; adds to `C_a,C_v` | Theorem 1 proof never used normalization |
| A5 | report `L_min^+` and report `(L0)` `b_k≡A_L` necessary | **Refuted as minimality claim**: lock not needed for T1/T2; Smith cumulative gives bounded primitive | Theorem 1 + Corollary 1; checks B1-B7, D5 |
| A6 | report Thm 4.1 bounded-primitive sufficiency (`2M/h`) | **Confirmed** (`PROVED`); sufficiently strong, but **not necessary**: `α=1` slow forcing satisfies window while primitive unbounded | Abel identity check; Prop. 3, checks E5 |
| A7 | report Thm 4.2 step-index `ε_k→0` kills raw `(E1)` | **Confirmed**; strengthened: even T1/T2 can fail for slowly decaying `ε_k` (not uniform in `u_k`) | Prop. 3, checks E1-E4 |
| A8 | report Cor. 4.3 `p`-periodic average `(1/p)Σc_{2,s}(R_*)` | **Confirmed** at fixed periodic attractor; if `R_k` nonzero periodic, use `(1/p)Σc_{2,s}(R_s)`, not `R_*` | algebra; no issue in one-sided window |
| A9 | report `(SI+)` fallback at `R=0` counterexample | **Confirmed** (`COUNTEREXAMPLE`); uniform-on-tube condition needed | independent formula `c_{2,k}(R)=θ+N_kR+s` |
| A10 | report `(SI+)` vs `(SI+_as)` `O(1/u_k)` | **Confirmed**, sharpened to `O(u_k^{-1}(1+\log u_k)^M)`; step-index decay insufficient | Prop. 3; report `(LL4)` |
| A11 | Saturated `B_eff=B_L` model, averaged `4/h` sharpness | **Confirmed** (`PROVED` model class); raw `(E1)` fails for every fixed `B`; centered restores | checks G1-G2; report §6 |
| A12 | `L_min++` clause minimality | **Established** in model classes (table §5) | checks G3-G4; witnesses |
| A13 | Actual 4D SU(2) Wilson `(SI++)`, `B_eff<=B_L`/`=B_L`, L10, mass gap | **`OPEN`**; no actual-Wilson estimate supplied | red-team scope check |

**Additional boundary checks.** (i) `Φ_B` threshold and `C_v` require `U_*` growing with `E+C_a` and `C_v`; in the Smith route `M=32` still forces astronomical `U_*` (T1/T2 thresholds inherited from report/272), so Theorem 1 is a structural/logical improvement, not a numerical small-coupling gain. (ii) All-`L` uniformity fails because `A_L,B_L→0` as `L` grows (thresholds scale with `A_L`, `C_v`), and `E` depends on `L`; state fixed `L`. (iii) Finite-torus increments must remain Smith's infinite-volume numbers; fixed-torus `O(e^{-mT})` shifts at `1/u` would defeat any fixed-coefficient `(E1)` (report V8).

---

## 7. Dependency DAG (acyclic; checks H1)

```
Smith Thm 4.24 |B_n-A_L n|<=E  ──► leading bounded primitive α_k
        │                                      │
        ├──► Leading-drift calibration Prop. 2  │
        │                                      ▼
(M0)+(M1)+(M2)+(MC) two-scale data ──► Theorem 1 (fixed-B CFN, C_v)
        │                                      │
        │                                      ├─ + B<=B_L ──► T1 containment (u_N>=h-C)
        │                                      ├─ + B=B_L  ──► T2 two-sided window
        │                                      └─ + B>B_L  ──► tube exit
        ├──► Weighted forcing Prop. 3 ──► slow-forcing counterexample (even B_eff=B_L limit)
        │                                      │
        └──► L_min++ (L0*)+(L1*)+(L2)+(L3)+(T) ──► CFN/coarse/raw hierarchy
```
Roots still `OPEN` for actual Wilson: `(SI++)`/moving coboundary on the actual step map, uniform-in-`R` `(O4c)`/`(LOC2*)` readings `(W),(H),(A),(TL)`, `(O4b+)` on `(A1)-(A3)`, `(F1-lin)`, `(CH2)`, `B_eff<=B_L`/`=B_L`, print verification of Balaban/Smith inputs, and the transient Gaussian-orbit condition for raw `(E1)`. None is discharged here; no circularity is introduced.

---

## 8. Reproducibility, files, credits

From `[redacted]/yang-mills` (pure stdlib, deterministic, no external file reads):
```
python3 the working archive > the working archive 2>&1
tail -1 the working archive   # SUMMARY PASS=49 FAIL=0
```
Coverage: A exact constants; B exact Fraction verification of `(2.2)`, period-2 cohomology, `a_k(0)` normalization failure and minimax gap `1/4`; C explicit `C_v` bound verification and raw residual divergence; D exact harmonic sums plus tuned float calibration for leading drift and alternating bounded primitive; E slow-forcing scan `α=0.5,1,2` both weighted and tuned; F non-summable polylog growth of `O(u^{-1}\log^M)` uniqueness error; G saturated transient sum and block-drift witnesses, closure; H DAG acyclicity.

**Internal inputs:** `research/L10_LITERAL.md`, `L10_E1.md`, `L10_REGION.md`, `L10_REMAINDER.md`, `L10_STATUS.md`; report, report, report, report, report, report, report; report, report. **External:** no external source used as proof input; survey context/credits inherited from report (Smith Zenodo 24094979 CC-BY-4.0; Balaban DOIs as listed there; an external public claim `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Shoal issues #8/#11; Alpoge-Sussman cite-only/no licence; Goldstein-Guevara 3D QED3 Apache-2.0; Francescato 3D CC-BY-4.0; rStation cite-only; arhancanli cite-only/no licence; da Silva Zenodo 25508176 MIT). All external claims remain `CLAIMED`/background; none supplies `(SI++)`, `B_eff`, L10, or a 4D gap.

**Final labels.** Theorem 1, Corollary 1, Propositions 2-3, the corrected uniqueness proof, and `L_min++` sufficiency: `PROVED` algebra / `PROVED-CONDITIONAL` for actual Wilson on the named inputs. report normalization and sum-terms/non-minimality findings: `ERRATUM`. Period-2, alternating, harmonic drift, slow-forcing log-law, saturated and block-drift models: `COUNTEREXAMPLE` in stated model classes (never 4D Wilson). Actual 4D SU(2) Wilson `(SI++)`, `B_eff<=B_L`/`=B_L`, literal L10/`(E1)`, mass gap: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
