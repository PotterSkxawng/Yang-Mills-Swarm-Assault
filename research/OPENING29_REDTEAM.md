# report - R1 Red-Team: Opening 29 (`c2^∞ = B_L`, history, and tail attractor)

**Slot:** report (R1 Red-Team, Opening 29) · **Date:** 2026-12-23
**Files (slot report):** `PUBLIC_REPORT.md` (this public report); private reproducibility package `redteam_checks.py` (pure Python 3 stdlib, deterministic, no network; 99 PASS / 0 FAIL), `redteam_checks_output.txt`, and CSV tables `table_constants_audit.csv`, `table_cascade_audit.csv`, `table_finite_jet_audit.csv`, `table_shooting_replication.csv`, `table_peer_fail_diagnosis.csv`, `table_external_scope.csv` (public companion copy `report.py`).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`, `NO-BEARING`.

---

## 0. Bottom line (verdict card)

1. **No actual 4D SU(2) Wilson claim is closed or refuted here.** For actual Wilson, `c2^∞ = B_L`, uniform `c2 ≤ B_L`, pointwise **and** history-uniform `B_eff`, the actual `g=0` linearized tail chart `(M_0,R_G)`, and tail contraction/invariant-ball control all remain **`OPEN`**. Clay problem OPEN; no a candidate result or mass-gap claim. No actual-Wilson counterexample exists in this report.
2. **Peer audit (Opening 29 report snapshot): no mathematical refutation of the surviving conditional chain; three peer defects need correction.**
   - **report (E3):** independent re-derivation reproduces all substantive claims: certified constants `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `B_L/A_L=17/(11π²)`; exact 2×2 Gaussian-determinant cascade (`r*=(2,3/2,-4/3)`, `ell(r*)=11/69`, `B_eff=179/690`, neutral fixed manifold); positive-`θ` finite-jet family `M=0..12` and `M=100`; harmonic identities and interval-shooting signs. **Code-hygiene defects:** its "jet_ok" loop never tests degree `M+1` (vacuous), `Gamma2=51/121` check is a tautology (`if False else True`), `RATIO_REF` and `mat_mul_sym_rep` are dead/no-op. Our script replaces these with true coefficient-array checks (**PROVED** in toy class).
   - **report (B3):** its mathematical counterexamples (non-contractive λ=-1, 90° rotation, 3-cycle, flat C∞ map, semigroup) are **independently verified**, but its script ends `PASS=101 FAIL=5`. **All five FAIL lines are test artifacts, not refutations** (see §3, §5): one is a finite-`h` tolerance/ error (constant excess `0.75`: `S = 0.75·H_shoot` exact; naive ratio `S/H_naive = 0.746749` at `N=16000` has bias `0.003251` against tolerance `0.0015`); four are caused by comparing a naive `h+Am` harmonic  while `c2−B=0.5j` grows linearly to `800` (violating bounded-`c2` hypothesis; `S=914.969` vs  `2599.193`). Several tautological checks also appear (lines 454, 477, 482).
   - **report (B2 headline only, no code/files at snapshot):** its linear spectral formula `B_eff=c2^0+ell((I−M)^{-1}R_G)` when `1` is not visible is consistent with our exact algebra for linear `c2`, **but two rate claims are not reproduced and need correction**: (i) for unit-circle `λ≠1`, the transient weighted sum is bounded **O_h(1) nonzero oscillatory**, not `O(1/N)` (exact `λ=-1`: `T_N=-0.004006,-0.004701,-0.004841` at `N=1000,4000,8000`, `8000·|T_8000|=38.7`); (ii) the claimed Jordan growth `N^{r-2}` is off: exact size-2 blocks give weighted sums growing like `N² H_N` for `λ=1` with generalized forcing (`V_j=(j(j-1)/2,j)`, exact `S_N=N(N-1)/2·H_N−3N(N-1)/4`) and like `N` for `λ=-1`. Treat report's unverified rates as `OPEN`/to be re-derived.
3. **New sharp red-team theorem (`PROVED` finite-dimensional linear-affine/quadratic-observable class, NOT 4D Wilson).** Let `V_{j+1}=M V_j+R`, `c2(j)=c0+L·V_j+V_j^T Q V_j`, and `B_eff` be the coefficient of `log N` in the exact shooting identity `e_N=Σ_{j<N}c2(j)/u_j` with `u_j=h+A(N-j)+o(N)`. Then history independence of `B_eff` for all initial `V_0` fails if any of:
   - `λ=1` on an `L`-visible eigenspace (`ΔB_eff=L(P_1 ΔV_0)`; exact toy `ΔB_eff=6/23·Δr1` for `Fneu=diag(1,-1/3,1/4)`);
   - `Q` has nonzero time-average on a unit-modulus eigenspace (oscillatory mode): linear part averages history-independently, **quadratic part breaks it**. Exact `M90` example: `Q_avg=||V_p||²+||V_0−V_p||²`; `V_0=0` gives `1`, `V_0=V_p` gives `1/2`; `λ=-1` mixed `c2=−V+V²` gives `0` vs `3/4` for `v0=0` vs `−1/2`; 3-cycle gives `1, 28/27, 11/3` vs `Q(V_p)=5/9`;
   - a non-diagonalizable unit-modulus Jordan block is observable (super-log divergence).
   Consequently the contraction hypothesis in `C2_UNIFORM`/`C2_ATTRACTOR` is sufficient, and for **linear** observables the sharp visible obstruction is eigenvalue `1` (plus Jordan growth), but for the **actual quadratic/non-Wilson** `c2` the unit-circle quadratic channel is an additional genuine obstruction. Actual 4D Wilson control of both is **`OPEN`**.
4. **Finite-jet obstructions survive repair with positive nonlinearity and contraction.** Independent checks confirm `f_θ(v)=v/2+8/5+θ v^{M+1}` with exact `θ_M>0`, identical true polynomial Taylor coefficients through degree `M` and decay `θ_M=O((3201/1000)^{-M-1})`, contraction derivative `<3/5` on `[3,3201/1000]` for `M=0..12`, and `M=100` construction straddling certified `149/1000 < B_L(13) < 3/20` (`B_eff^0=0.1492124393 < B_L < 0.1492134393=B_eff^1`, `dmax=0.50001578`). Flat C∞ map `0.5v+0.2+0.1e^{-v^{-1/2}}` has all Taylor coefficients at 0 equal to the affine map, derivative `<0.5673<1`, and fixed-point shift `0.0446408`; setting `B_0=B_L(13)−0.4` straddles `B_L(13)`. All are **`COUNTEREXAMPLE` in the analytic/C∞ toy RG class only**; no actual-Wilson conclusion.
5. **Hidden-attractor nuance (report item 4).** `F(R)=R/2+(1/2)R_* h(R/R_*)`, `h(t)=t^{M+1}(M+2−(M+1)t)` has `F(0)=0,F(R_*)=R_*`, `F'(0)=F'(R_*)=1/2`, and matches the linear map to order `M`. It is **not globally contractive**: for `M=2,R_*=1`, `F'(2/3)=25/18>1` and there is an interior separatrix fixed point `≈0.76759` with `F'≈1.3216`. Local linear attraction at two fixed points is enough for history-dependent `B_eff` if both are admissible initial tails; any proof using this toy must not claim a global invariant ball.
6. **Tuning sign is exact (`PROVED` algebra + `NUMERICAL`/interval replication).** Exact recurrence gives `e_N:=u_0−u_N−AN=Σ_{j=0}^{N-1}c2(j)/u_j`; backward root `u_j=((u_{j+1}+A)+√((u_{j+1}+A)^2+4c2_j))/2` is strictly increasing in each `c2_j` for `c2>0`. With `D_N=e_N−(B_L/A)log N` and `B_eff=lim`/weighted mean of `c2`, `D_N=((B_eff−B_L)/A)log N+O_h(1)`. Hence `B_eff<B_L` gives downward log shift, `=B_L` bounded two-sided, `>B_L` upward divergence; `B_eff≤B_L` suffices for upper one-sided tuning, `=B_L` for two-sided (conditional on exact-shooting split + bounded/summable transients). Our independent interval shooting (`N=100`) and float shooting (`N=100,400,1600`) reproduce report's table to all displayed digits: for `L=3` (`δ=±1/200,0`), `D_1600=-0.1161327727,-0.1900620543,-0.2642070612`; for `L=13`, `D_1600=-0.0533457392,-0.0885216983,-0.1237324566`.
7. **External survey integrated (report verified snapshot; no new fetch here).** No external theorem supplies actual 4D Wilson `R_G,M_0`, tail contraction, or `B_eff≤B_L`. Goldstein-Guevara scalar QED3 is **3D abelian Higgs**, fixed classical mass ratio/small coupling, subsequential; **scope mismatch**, no direct external theorem for 4D pure Wilson. Conditional reductions (`Smith D≤2/137`, One Cube v7, v4 `1/4097`, da Silva/`arhancanli` 0.058) have open seeds; **decimal collision warning:** `c_*=17/(3π⁴)=0.058173899...` merely rounds to `0.058` and is unrelated to the conditional threshold `0.058`. rStation/Francescato/AI items are `CLAIMED`/unrefereed; no copying from unlicensed sources.

---

## 1. Constants, certificates, and stale-value audit

`redteam_checks.py` §1 uses independent outward-rounded `Fraction` intervals (`2^-70`) for `π` (Machin alternating series), `log 2` (`atanh` series), and `log N`, plus exact rational identities. Results (`PROVED` arithmetic / certified interval):

| Quantity | Certified bracket / exact value | Verdict |
|---|---|---|
| `(11/3)²·(51/121)` | `17/3` exact; `Γ₂=51/121`, `c_G=11/(3π²)` | `PROVED` exact |
| `c_*` | `0.058173899443 < c_* < 0.058173899444` (`c_*=c_G²Γ₂=17/(3π⁴)`) | `PROVED` interval |
| `B_L/A_L` | `0.156587283810 < B_L/A_L < 0.156587283811` (`17/(11π²)`, NOT `17/(22π²)` = `0.0782936419`) | `PROVED`; stale typo half-value explicitly rejected |
| `B_L(3), B_L(13), A_L(3)` | `0.063910560808055`, `0.149213105997897`, `0.408146557323525` | `PROVED` interval |
| `149/1000 < B_L(13) < 3/20` | certified | `PROVED` |
| `B_L(3)<…<B_L(25)` | strictly ordered brackets | `PROVED` |
| Decimal collision | `c_*≈0.0581739` rounds to `0.058` ≠ conditional threshold `0.058` | `PROVED` warning / `NO-BEARING` identification |

**Stale-value check.** The report typo `17/(22π²)` (noted in report §0(5), report etc.) is exactly half the correct `B_L/A_L`; report uses the correct `17/(11π²)`. No stale `B_L` or `c_*` value propagates into report/258 outputs we audited. report line 69's `Decimal(math.log(3)).__class__(str(math.log(3)))` is ugly but numerically correct.

---

## 2. Exact Gaussian-determinant cascade audit (report Section 2)

All checks exact rational (`PROVED` finite-dimensional linear algebra; toy, not 4D Wilson):

- `K=[[2,1/2],[1/2,3]]`, `det K=23/4`, `K⁻¹=[[12,−2],[−2,8]]/23`; for symmetric `R=[[a,b],[b,c]]`, `ell(R)=½Tr(K⁻¹R)=(6a−2b+4c)/23`.
- Half-log-determinant series `½log det(uK+R)=½logdet(uK)+ell(R)/u−¼Tr((K⁻¹R)²)/u²+⅙Tr((K⁻¹R)³)/u³−⅛Tr((K⁻¹R)⁴)/u⁴+…` verified exactly on four rational `R` samples (including the code's `−¼Tr M²`, `⅙Tr M³` coefficients; factor conventions match `(B3)(b)` Gaussian fluctuation integral).
- Affine cascade `r_{j+1}=diag(1/2,−1/3,1/4)r_j+(1,2,−1)`: fixed point `r*=(2,3/2,−4/3)`, `ell(r*)=11/69`, `B_pure=1/10`, `B_eff=179/690=0.25942029`. **Toy caliber warning:** `179/690 > B_L(13)`; this is a finite rational illustration, not a Wilson value.
- Two histories `r0=0` and `r0'=(1,−1/2,2)`: exact closed form `r_j=r*+F^j(r0−r*)` verified 14 steps; `c2_b(j)−c2_a(j)=ell(F^j(r0'−r0))`; Neumann identity `Σ_{a=0}^9F^aG=r*−F^10r*`; both converge to `B_eff` within `10⁻³` by `j=12`.
- **Non-Wilson tail:** `R_nw=(1,0,−3/2)≠0` has `ell(R_nw)=0`, so linear `c2` and `B_eff` are blind to it (`ell` has a 2-dimensional kernel in the 3D symmetric-tail chart). **Red-team caveat:** this invisibility is **linear-observable only**; e.g. quadratic `Q(r)=||r||²` changes under `R_nw`. Any actual-Wilson claim of "non-Wilson tail harmless" needs the full `L+Q`/nonlinear channel, not just `ell`.
- **Neutral eigenvalue `+1`:** `Fneu=diag(1,−1/3,1/4)`, `Gneu=(0,2,−1)` has fixed manifold `(r1,3/2,−4/3)` for every `r1`, and `ell(e1)=6/23≠0`. History `r1=0` vs `r1=1` shifts `B_eff` by exactly `6/23` - an exact `COUNTEREXAMPLE` to history independence in the non-contracting (neutral) finite-dimensional cascade class, not actual Wilson.

---

## 3. Neutral/oscillatory modes, history taxonomy, and rates

**Three distinct senses of history independence** (sharpening earlier working reports):
1. **pointwise** `c2^{(N)}(j)` independent of old history at fixed `(N,j)`: false structurally in local Wilson tail models (an earlier working report: `L(S_W),Q(S_W),L(S_W²)≠0`; report exact plaquette fractions);
2. **attractor/shooting** `B_eff` independent of history: requires unique attracting tail dynamics (contraction) or at least vanishing unit-circle observable channels below; false under neutral modes in exact finite-dimensional counterexamples;
3. **uniform bound** `sup_history sup_j c2^{(N)}(j)≤B_L` (or `B_eff≤B_L`): independent weaker condition; one-sided tuning follows from `B_eff≤B_L`, not implied by (1)/(2) or finite jets.

**Exact finite-dimensional checks (`PROVED` algebraic toy facts; `COUNTEREXAMPLE` to structural implications in analytic/linear-affine classes only):**

- `λ=−1`, `M=(−1)`, `R=1`: orbit `v0→1−v0`. For `c2=−V+V²`, each period-2 orbit has constant `c2=v0²−v0`: `v0=0` gives `0`, `v0=−1/2` gives `3/4` (history flips sign of `B_eff−0`). The *linear* observable `V` has cycle mean `1/2` independent of `v0`: linear-only history independence under `λ=−1` holds, quadratic breaks it.
- `M90=[[0,−1],[1,0]]`, `R=(1,0)`, `V_p=(1/2,1/2)`: orbit period 4; quadratic observable `Q(V)=||V||²` has cycle average `||V_p||²+||V0−V_p||²` (orthogonality kills cross terms): `V0=0→1`, `V0=(1,0)→1`, `V0=V_p→1/2`, `V0=(2,−1)→5`; linear `x`-coordinate cycle mean is `1/2` for all `V0`. Fixed-point `Q(V_p)=1/2` differs from orbit average `1`.
- 3-cycle `M3=[[0,−1],[1,−1]]`, `M3³=I`, `R=(1,0)`, `V_p3=(2/3,1/3)`: `Q_avg=1, 28/27, 11/3` for `V0=0,(1/2,−1/3),(2,0)` versus `Q(V_p3)=5/9`; distinct histories.
- **Periodic weighted-sum lemma:** for prescribed denominator `u_j=N−j` (`h=0`), periodic sequence `[0,1,2,1]` has exact difference `S_N−H_N` converging to `0.33439, 0.3404, 0.34347` at `N=40,80,160` (bounded transient; `S_N/H_N=1.07815,1.06855,1.06073→1`). Thus a periodic bounded observable's log slope is its cycle mean; smooth periodic data do not break the log coefficient's orbit-mean formula.
- **Unit-circle transient rate (report correction):** exact `T_N=Σ_{j=0}^{N-1}(−1)^j/(h+A(N−j))` (`h=100`, `A=A_L(3)=0.4081465573`) gives `T_1000=−0.004006`, `T_4000=−0.004701`, `T_8000=−0.004841`; `|T_8000|/|T_4000|=1.030`, `8000|T_8000|=38.73`. It is **bounded nonzero oscillatory `O_h(1)`**, contributing a history-dependent bounded constant to `e_N`, **not `O(1/N)`**. Correction: `B_eff` log coefficient is unchanged for linear `λ≠1`, but pointwise-in-`N` transient/shooting differences remain `O(1)` oscillatory.
- **Jordan blocks (report correction):** `λ=1` size-2 `M=[[1,1],[0,1]]`, `R=(0,1)`, `V0=0`: `V_j=(j(j−1)/2,j)`, so `L=(1,0)` gives `c2=j(j−1)/2`; weighted sum `S_N=N(N−1)/2·H_N−3N(N−1)/4` exact (`N=10,20,40` checked: `64.30,398.57,2167.26`, ratio `5.44` at doubling `20→40`, not `6`; asymptotic `~½N²log N`). `λ=−1` size-2 `M=[[−1,1],[0,−1]]`, `R=(0,1)` gives `V_j` x-coordinates `0,0,1,−1,2,−2,…` and weighted sums `−5.62` at `N=20`, `−12.38` at `N=40` (`~N`, not `N^{−?}`). Both diverge super-logarithmically; the headline rate `N^{r−2}` is not supported.

---

## 4. Finite-jet obstructions, non-Wilson/local tails

**4.1 Positive-θ polynomial finite-jet family (independent audit of report §3).** For `f_θ(v)=λv+μ+θv^{M+1}`, `λ=1/2`, `μ=8/5`, `v_*=3201/1000`, `θ_M=(v_*/2−μ)/v_*^{M+1}`:
- exact `θ_M>0` and `f_θ(v_*)=v_*` for `M=0..12` (`table_finite_jet_audit.csv`; e.g. `θ_0=1/6402`, `θ_12≈1.34976×10⁻¹⁰`);
- true polynomial coefficient arrays equal through degree `M`, differ only at degree `M+1` (`PROVED`; replaces peer's vacuous loop);
- derivative bound `f_θ'(v)=1/2+(M+1)θv^M ≤ 1/2+(M+1)(1/2−8/(5v_*))`; values `0.500156…` to `0.502031 < 3/5` for `M=0..12`, so contraction on `[3,v_*]`, mapping interval into itself;
- endpoints: `B_eff^0=−3051/1000+16/5=149/1000 < B_L(13)` and `B_eff^1=−3051/1000+3201/1000=3/20 > B_L(13)` (`149/1000<B_L<3/20` certified; straddle).
- General `M=100`: `T* = midpoint(B_L(13) bracket)`, `δ=10⁻⁶`, `v_*=16/5+δ`, `θ=(v_*/2−8/5)/v_*^{101}>0`, derivative max `0.5000157812<0.51`, `B_eff^0=0.1492124393 < B_L < 0.1492134393=B_eff^1`. `PROVED` exact rational bracket check.
- **Status:** `COUNTEREXAMPLE` in the analytic RG class: at every finite jet order `M` (and every prescribed positive width around `B_L` by smaller `δ`), two contracting positive-polynomial maps agree through order `M` and straddle `B_L`. Actual 4D Wilson tail map is not of this class / its `g_j²` suppression by Smith F2 is not contradicted; actual sign remains `OPEN`.

**4.2 Flat C∞ family (report §4, independently checked).** `φ(v)=0` for `v≤0`, `exp(−v^{-1/2})` for `v>0`: `φ(v)=o(v^M)` for every `M` (e.g. `φ(10⁻⁴)=3.72×10⁻⁴⁴`, ratio to `v^4` `3.72×10⁻²⁸`), all derivatives at `0` vanish. `max φ' = 27/(2e³)=0.672125<0.675`; `F_ε(v)=v/2+1/5+εφ(v)`: for `ε=0.1` derivative `≤0.5673<1` on `[0,1]`, fixed point shifts `0.400000000000 → 0.444640817752`, `Δ=0.0446408`; with `B_0=B_L(13)−0.4`, `ε=0` tuned and `ε=0.1` above `B_L(13)`. `PROVED` analytic-class fact: finite or even **all** Taylor coefficients of a non-analytic C∞ tail map at `R=0` cannot decide tuning; real-analytic maps agreeing to all orders are equal locally (identity theorem), so finite-jet obstruction is the sharp statement in the analytic class.

**4.3 Hidden-attractor map nuance (report §0(4)).** Verified `F(0)=0`, `F(1)=1`, `F'(0)=F'(1)=1/2` for `h(t)=t^3(4−3t)`; `F'(2/3)=25/18>1` and interior fixed point `≈0.76759188` with `F'≈1.3216` shows it is **not** a global contraction on `[0,1]`. Both `0` and `1` are linearly attracting fixed points (derivative `1/2`), so initial tails `0` vs `1` give history-dependent `B_eff` differing by `ell·1`; the example refutes history independence from finite jet + local attraction, but not an actual RG map whose initial history is fixed.

**4.4 Local Wilson tails / non-Wilson tails.** Exact rational local plaquette values from earlier working reports (finite 4-link model with mass regulator, not Balaban block; not independently re-derived from Haar integration here): `c2^pure=1507/6144=0.2452799479`, `c2(τ)=1507/6144−(167/384)τ+(1/8)τ²` for `τS_W`, `c2(τ)=1507/6144+(5/8)τ` for `τS_W²` (`Q=0`). Exact checks:
- `c2_{S_W}(1/2)=121/2048=0.05908203125 < B_L(3)`; `c2_{S_W}(2/5)=14027/153600=0.09132161458` lies strictly between certified `B_L(3)` and `B_L(13)`; `c2^pure > B_L(25)`.
- For `O=f(S_W)`, stationary-tail scaling: `Q(f)=f'(0)²Q(S_W)` (so `Q(S_W²+S_W³)=0`, `Q(S_W+cS_W²)=Q(S_W)`); `L(S_W+cS_W²)=L(S_W)+cL(S_W²)` (exact `L(S_W+S_W²)=73/384`). This follows from `a^{S_W}(0)=0` and derivative chain rule; peer's tautological checks replaced by this algebra.
- report torus `2×2×1×1` nonvanishing (`L(S_W)=+0.447916667`, `Q(S_W)=−0.166666667`, `L(S_W²)=−4.083333333`, `c2^pure=−0.280791860`) is `NUMERICAL` in a finite periodic gauge model from report; reproduced in report to 9 digits, not re-run here. It refutes structural cancellation in finite 4D torus class only, not actual Wilson.

---

## 5. Shooting, tuning sign, and peer-failure diagnosis

**Exact identities (`PROVED` algebra):**
- `e_N:=u_0−u_N−AN=Σ_{j=0}^{N-1}c2_j/u_j` for `u_{j+1}=u_j−A−c2_j/u_j` (verified exact rational `N=12`, `e_N=1.90837393×10⁻²`).
- Backward root `u_j=((u_{j+1}+A)+√((u_{j+1}+A)^2+4c2_j))/2` is strictly increasing in `c2_j` and increasing in `u_{j+1}` for `c2_j>0`; hence `D_N` is strictly increasing in constant excess `δ`.
- Under `c2_j=B_eff+δ_j` with bounded `c2` and `Σ|δ_j|/u_j<∞` (e.g. `δ_j=O(λ^j)`), `e_N=(B_eff/A_L)log N+O_h(1)` and `D_N=e_N−(B_L/A_L)log N=((B_eff−B_L)/A_L)log N+O_h(1)`. Sign table: `B_eff<B_L`: `D_N→−∞` (downward log; upper-harmless), `B_eff=B_L`: bounded two-sided, `B_eff>B_L`: `D_N→+∞` (fails upper tuning). This is `PROVED-CONDITIONAL` on exact-shooting split and transient summability; actual Wilson value/sign `OPEN`.
- Interval replication (`N=100`, outward-rounded Fraction intervals): `D(+1/200)>D(tuned)>D(−1/200)` certified for `L=3,13`. Float backward shooting reproduces report `e_N,D_N` at `N=100,400,1600` to displayed digits (`table_shooting_replication.csv`): `L=3, δ=+1/200`: `D_100=−0.1428341407 → D_1600=−0.1161327727`; `L=13`: `−0.0643315314 → −0.0533457392`; tuned `δ=0`: `L=3 −0.1886076063→−0.1900620543`, `L=13 −0.0877817287→−0.0885216983`; `δ=−1/200` decreases symmetrically. All `NUMERICAL`/interval consistency.

**Slow-decay / forcing frontier.** From report (exact algebra + numerical sums): `Δ_j→δ>0` sustained gives `(δ/A)log N`; geometric `O(λ^j)` and polynomial `O(j^{-p})` (`p>0`) transients are summable to `O_h(1)`; borderline `c/(log j)^q` non-summable for `0<q<1` (`(c/A)(log N)^{1−q}`), bounded nonzero at `q=1`, harmless at `q>1`; so `Δ_j→0` alone does not suffice. report §4 exact identities verified independently: `Σ_{m=1}^N(H_N−H_m)/m=(H_N²−H_N^{(2)})/2` (`N=5,10,30,100`); forced neutral `q=1` weighted sum equals `½(H_N²−H_N^{(2)})`; `W_N/(log N)²→1/2` slowly (`N=3000` ratio `0.5619`); power frontier `Σ_j u_j^{-(q+1)}=H_N^{(q+1)}`; `ζ(2)` bracket; `p=1` log-coupling growth vs `p=2` slow convergence table. report's Dini frontier `F(u)=c/(u log u)` gives `(c/A)log log N` (`PROVED` elementary integral criterion if `u` evolution is reduced to `du/dj=−A−F(u)`); it is distinct from finite-Laurent-jet obstructions at `u=∞` and from tail-map finite jets at `R=0`. No peer code for report exists yet; analytic statement only.

**report five FAIL lines - diagnosis (`NUMERICAL` diagnosis of finite-h/ test artifacts):**
- Constant excess `0.75`, `L=3,h=100,N=16000`: exact `S=Σ(0.75)/u_j=0.75·H_shoot` with `H_shoot=Σ1/u_j`: `S=7.6701546675`, `0.75·H_shoot=7.6701546675` (ratio `0.7500000000`). Naive `H_naive=Σ1/(h+Am)=10.27139217`: `S/H_naive=0.7467492761`, bias `−0.003251`; peer tolerance was `0.002·0.75=0.0015`, so FAIL is tolerance/finite-`h` bias, not a violation (bias decays as `1/log N`).
- Neutral linear growth `c2−B=0.5j`, `N=1600`: exact identity gives `S=Σ(0.5j)/u_j=914.9690946` (matches direct sum); naive  `0.5(N H_naive−K_naive)=2599.193128` is off by relative `0.648` because `u_j` departs strongly from `h+A(N−j)` when `c2` reaches `800`; this test also violates the bounded-`c2` hypothesis `|c2^{(N)}(j)|≤C_2` used in earlier working reports exact-shooting lemmas. Fix: use `H_shoot`/exact recurrence identity, or restrict to bounded/periodic excess; do not interpret the five FAILs as counterexamples.

---

## 6. Peer and code audit summary (report Opening 29 snapshot)

| Slot / artifact | Snapshot status | Independent R1 verdict | Defects / repairs |
|---|---|---|---|
| report `w37261_checks.py`, output (88/0), tables | substantive code + tables; report still skeleton | **All substantive exact claims reproduced** (constants, 2×2 cascade/ell/logdet, neutral fixed manifold, finite-jet θ family M=0..12/100, harmonic identities, interval shooting, local plaquette fractions) | Vacuous jet loop (lines 464-472 never tests degree `M+1`), tautology check `Gamma2` line 242, no-op `RATIO_REF` line 253, dead `mat_mul_sym_rep` line 297; our checks replace with true coefficient comparison. No numerical errors found. |
| report `w37_258_checks.py`, output `101 PASS/5 FAIL` | substantive code + log; report skeleton | Math counterexamples (λ=−1, 90°, 3-cycle, flat C∞, semigroup, scheme covariance) **verified**; 5 FAILs **diagnosed as test artifacts** (§5); hidden-attractor and neutral claims survive with scope caveat | Tautological checks lines 454, 477, 482; `Q_c` cross-term omitted; fail-tolerance/ fixes above; `T_N`/Jordan rate audit applies to report not this file. |
| report `REPORT.md` headline | only headline, no code/tables at snapshot | Linear spectral formula conditionally consistent; Dini criterion standard; finite-jet local-attraction toy verified with non-global-contraction caveat | Two rate claims need correction: unit-circle transient is `O_h(1)` not `O(1/N)`; Jordan growth not `N^{r-2}` (exact `N²H_N` for size-2 generalized λ=1, `N` for λ=−1). Provide code/derivation before citing. |
| report..256,259,260,254,255 | skeleton (`REPORT.md` only, TBD) | No claims to audit at snapshot | Integrator should not count skeleton as complete; report/259/260 Opening 29 peers were pending. |
| report/225/219/218/226 + earlier working reports/report synthesis | prior wave audited corpus | Consistent with this audit: Cauchy-min defects/repairs, `c2=c2^0+L(V)+Q(V)`, cascade lemma, contraction sufficiency, actual `OPEN` | report locator/statement patches remain separate source-audit items; no conflict here. |

**Circularity/uniformity check.** No circularity found in report/258 toy results: their inputs are explicit finite matrices/polynomials/harmonic identities; their conclusions are finite-dimensional and do not assume actual Wilson controllability. The load-bearing actual-Wilson gaps remain precisely: (i) existence/uniformity of linearized `g=0` tail chart `(M_0,R_G)` and determinant source; (ii) contracting invariant tail ball or exclusion of unit-modulus observable channels for the actual block map; (iii) evaluation of `B_eff=c2^0+ell((I−M_0)^{-1}R_G)` (nonlinear terms only `O_h(1)` under Smith F2 `g_j²` suppression); (iv) sign/inequality `B_eff≤B_L` (equality for two-sided pinning). None is supplied by any report peer or external survey item.

---

## 7. External scope check (verified survey inputs; report)

Source: `the working archive` + `external_research/HANDOFF.md` (97 PASS/0 FAIL survey checks; snapshot 2026-12-23 04:20Z). This report did not re-fetch external pages and treats survey entries as verified metadata/data. Machine-readable ledger: `table_external_scope.csv`.

| External item (credit/license) | Verified claim | Bearing on Opening 29 |
|---|---|---|
| Clay Mathematics Institute YM page (fetched 2026-12-23) | Problem **Unsolved**; no proof known | Baseline only |
| an external public claim Oct package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files) | Wightman QFT from 4D Wilson lattice; **no unique infinite-volume limit, no mass gap** | `NO-BEARING` for `c2^∞=B_L`; statement/consumer context only |
| Alpöge-Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (license None; 12,591 Lean files) | SU(2), subsequential, one observable, no gap | `NO-BEARING`; **cite only, no copying** |
| Shoal `shoal/yang-mills-mass-gap`, issues #8 (V-2), #11 (V-5) | Isolated rerun; 12,589-module build ~9h54m; standard axioms; no gap | Verification protocol/statement fidelity only |
| Goldstein-Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon `2611.00321v2`, `2611.00369v2`, CC-BY-4.0; Armstrong `balaban-lean` Apache-2.0) | 3D **abelian Higgs/scalar QED3**: small-coupling Higgs window, subsequential limit, Hardy gap, non-free 4-point; Lean 396 files/~194k lines, no sorry, standard axioms | **No direct external theorem**: dimension 3, abelian gauge + Higgs, fixed mass ratio; no 4D pure-Wilson `R_G,M_0`/tail attractor. Scope check fails for importing; methodology/Lean context only |
| Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0) | 3D SU(2) transfer gap `0<β≤1.80` under arithmetic/implementation certificates; AI, unrefereed | `NO-BEARING` 4D; calibration only |
| Smith Zenodo 24094979 (CC-BY-4.0) | Conditional gap on Hypothesis 10.16; open sufficient `D_N≤2/137` | Conditional sibling; no `c2` tail input |
| One Cube v7 Hexagon `2610.00341v7` (CC-BY-4.0); six-author Preprints `202611.1282.v4` + `anaxia-research/4Y-M` (MIT, v4.37.0) | Conditional one-box reductions; whole-tuning open; thresholds e.g. 1/4097 SU(2); datum along tuning input | Conditional; no actual `B_eff` value |
| `arhancanli/yang-mills-mass-gap` (license None; WIP commits to `8e419872`) | Conditional reduction; threshold `0.058`; small-box `2×4³` up to `b≤0.91`; internal AI referees only; mass gap NOT proved | `NO-BEARING`; unrefereed/no license cite only; `0.058` decimal collision only |
| da Silva Jr Zenodo 25508176 (MIT); SYLforge | Lean reduction to seed `D_ret≤0.058` open; 10,172 modules | `NO-BEARING`; same 0.058 warning |
| Yi Yu Zenodo 25530047 (created 2026-12-22, license None) | Certified SU(3) plaquette bounds at `β=6` (exact rational certificates, two checkers); no continuum/gap/Lean | `NO-BEARING` |
| rStation papers #2/#4/#10/#11/#20 (`rstation.ai`, AI-generated, no explicit license) | Strong-coupling LSI `β_W<9/56`, purity recursions `1/69`, etc.; unrefereed `CLAIMED` | `NO-BEARING` weak-coupling tail; cite URLs only, no copying |

**Goldstein comparison (explicit scope check as assigned):** qed3 Higgs-phase renormalization works in `d=3` for abelian gauge + Higgs scalar with a fixed classical mass ratio and small coupling; its renormalization controls a 3D Higgs-phase block-average gas and subsequential OS reconstruction. It does not prove a 4D nonabelian pure-Wilson tail-attractor theorem, does not bound Balaban/Smith `c2` tail coefficients, and does not supply `B_eff≤B_L`. It is credited as adjacent methodology/Lean infrastructure only; no theorem imported.

---

## 8. Open ledger and limits

| Statement | Status here | Basis |
|---|---|---|
| Actual 4D SU(2) Wilson `c2^∞=B_L`, uniform `c2≤B_L`, `B_eff≤B_L` | `OPEN` | No actual Balaban/Smith `(M_0,R_G)` or tail invariant-ball computation; finite toys only |
| Actual Wilson history independence / unique attracting `B_eff` | `OPEN` | Contraction or unit-circle observable-channel vanishing unproved; neutral/oscillatory counterexamples only in analytic/linear-affine finite class |
| Actual Wilson finite-jet decidability of tuning | `OPEN` (no finite jet decides in analytic class) | `COUNTEREXAMPLE` analytics/C∞ toy families; identity theorem nuance |
| report rate claims `O(1/N)` / Jordan `N^{r-2}` | **not supported** at snapshot | Exact transient `T_N=O_h(1)`; exact Jordan size-2 `N² H_N`/`N` growth; request correction/code |
| report five FAIL lines | **test artifacts diagnosed**, not math refutations | Exact `S=0.75 H_shoot`; unbounded-`c2`  failure |
| Smith `E`, v4 `(P)`, One Cube, mass gap, Clay | `OPEN` | Unchanged; no a candidate result |
| External adjacent results | `NO-BEARING` for this opening | report verified survey; Goldstein 3D/abelian scope mismatch |

**Limits.** All new checks are finite algebra/interval/numerical evidence in explicitly stated toy/analytic classes, never 4D gauge-theory estimates. Our interval replication uses `P=70` dyadic rounding and `N=100`; our float shooting extends to `N=1600`. We did not re-run peer scripts in place (no edits to other slots); claims were re-derived independently. report torus `2×2×1×1` double-jet values and report local Haar computations are cited from audited corpus, not re-derived from scratch here (only exact rational consequences/piecewise identities checked). External statements are taken from the verified report survey snapshot; no new external fetch, no unlicensed copying. No actual-Wilson counterexample, no a candidate result, no mass-gap claim.

---

## 9. Reproduce

From the report slot directory (or after copying the public companion script):

```sh
python3 redteam_checks.py
```

Pure Python 3 stdlib, deterministic, no network; writes `redteam_checks_output.txt` and the six CSV tables listed in the header. Last run: `SUMMARY PASS=99 FAIL=0 TOTAL=99`. All writes confined to the slot directory.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
