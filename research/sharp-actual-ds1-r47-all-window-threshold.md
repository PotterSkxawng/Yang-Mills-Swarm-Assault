# Sharp state-dependent threshold and obstruction for the all-window lower bound in the constructive UV/RG chain

## Summary card

- **Deliverable:** an exact fixed-point threshold for the literal all-window lower bound on the running inverse coupling under Smith's actual state-dependent increment bound `(DS1)`, sharp worst-case thresholds, explicit admissible counterexamples violating the literal lower bound, and isolation of the residual source-reading obligation. Includes a pure-stdlib exact rational audit (`checks.py`, 56 checks, 0 failures).
- **Exact claims and labels:**
  1. **`PROVED` (state-dependent effective allowance).** Fix `A=A_L>0`, `E>=0`, `C_1>=0`, `gamma>0` with `gamma<=min(gamma_B,e^{-10})`, `4E gamma^2<=1`, `C_1 gamma^2(1+log(1/gamma))^{20}<=A/2`. Put `v=gamma^{-2}`, `phi(g)=g^2(1+log(1/g))^{20}`, `eta=C_1 phi(gamma)<=A/2`. For `0<eta`, set `r(x)=x^{-1}[(1+(1/2)log(vx))/(1+(1/2)log v)]^{20}` on `x>=1` and define `e_*` as the unique fixed point in `(0,eta)` of `e=eta r(1+(A-e)/v)` (and `e_*=0` if `eta=0`). Then every admitted history through `N` with terminal `u_N=h>=h_1=v+2E` satisfies `u_j>=v+A-e_*` for every `j<N`, and every increment obeys `u_j-u_{j+1}>=A-2E-e_*`.
  2. **`PROVED` (sharp state-dependent dichotomies).** For all histories in the state-dependent `DS1/DS2` class:
     - the fixed lower bound `u_k-u_N >= (A/4)(N-k)` for all `0<=k<N` holds for every admitted history (at fixed `A,E,C_1,gamma`) **iff** `2E+e_* <= 3A/4`;
     - there exists a fixed `c>0` such that `u_k-u_N >= c(N-k)log L` for all `k<N` and all admitted histories **iff** `2E+e_* < A`.
  3. **`PROVED` (sharp worst-case thresholds).** Let `bar_e_*=e_*(eta=A/2) in (0,A/2)`. Uniformly over all admissible `C_1`:
     - the fixed `(A/4)` bound holds for every history iff `2E+bar_e_*<=3A/4`, i.e. `E<=3A/8-bar_e_*/2` (sharp: violation at `eta=A/2` when reversed);
     - the positive all-window linear bound holds for every history iff `2E+bar_e_*<A`, i.e. `E<A/2-bar_e_*/2` (sharp when reversed).
     Since `bar_e_*<A/2` strictly for finite `v`, both worst-case thresholds are strictly above the relaxed-class thresholds `A/8` and `A/4`.
  4. **`COUNTEREXAMPLE` (actual state-dependent `DS1`, not the relaxed class).** Explicit `N=2` admitted histories:
     - at the main parameter tuple `A=E=10^{11}`, `gamma=10^{-6}`, `eta=A/4`, the history `u=(13/10,11/10,12/10)*10^{12}`, `b=(2*10^{11},-10^{11})`, `epsilon=(0,0)` is admissible under actual `DS1` and has `u_1-u_2=-10^{11}<0`, so both the positive all-window bound and the fixed `(A/4)` bound fail;
     - at the rational tuple `A=4`, `gamma=10^{-9/2}` (`v=10^9`), `E=101/100`, `eta=2=A/2`, `C_1=2/phi(gamma)`, the actual-`DS1` history with `epsilon_1=-99/50`, `epsilon_0=0`, `b_0=501/100`, `b_1=99/50`, `u_2=h_1=10^9+101/50`, `u_1=u_2`, `u_0=10^9+703/100` has last increment `0`; certified rational log bounds give `r(1+2.02*10^{-9})>0.999`, verifying `|epsilon_1|=1.98<C_1 phi(g_1)`. Its worst-case effective allowance satisfies `bar_e_*>1.998`, so `E=1.01` exceeds both sharp worst-case thresholds (`<1.001` and `<0.501`).
  5. **`PROVED-CONDITIONAL` / `PROOF SKETCH WITH GAPS` / `OPEN`.** The comparison/trajectory part of the UV-OS frontier is already supplied by the state-dependent band. The residual Remark 4.7 reading of Balaban `(B4)` remains a source-reading gap; the literal `(0.31)` lower half on short windows is **not** a theorem of actual `DS1/DS2` in the sharp regime `2E+e_*>=A` (respectively `>3A/4` for the fixed `A/4` form). Actual 4D SU(2) Wilson existence, continuum, and mass gap remain `OPEN`.
- **Scope:** exact `DS1/DS2` coupling-band algebra, a sharp fixed-point threshold, and explicit admissible model-parameter counterexamples. No actual 4D SU(2) Wilson theorem is proved; no band or model-class result is promoted to Wilson. The numerical values of `A,E,C_1,gamma` for Wilson are not evaluated; whether Wilson lies below `2E+e_*<A` is `OPEN`.
- **Constants:** `v=gamma^{-2}>=e^{20}`; `eta=C_1 phi(gamma)<=A/2`; `r(1)=1`, `r` strictly decreasing; `e_*=eta r(1+(A-e_*)/v)`; `bar_e_*=e_*(A/2)`; thresholds `2E+e_*<=3A/4` / `2E+bar_e_*<=3A/4` and `2E+e_*<A` / `2E+bar_e_*<A`; main tuple `A=E=10^{11}`, `v=10^{12}`, `eta=A/4`; rational tuple `A=4`, `v=10^9`, `E=101/100`, `eta=2`, `e=99/50`, certified `r(1+2.02*10^{-9})>0.999`, `r(1+4*10^{-9})>0.999`, `bar_e_*>1.998`.
- **Files:** report and a pure-Python 3 stdlib exact-rational audit script (`checks.py`) with its log (`checks.log`), 56 PASS / 0 FAIL, exact `Fraction` decisions, deterministic, no file reads.
- **One-line public summary:** Retaining the state-dependent increment bound yields an exact fixed-point threshold for the all-window lower bound in the constructive UV/RG chain, sharp worst-case thresholds strictly above the relaxed-class constants, and explicit admissible counterexamples showing the literal lower bound cannot replace the remaining source-reading input.

---

## 1. Setting and the state-dependent effective allowance

Fix `A=A_L=c_G log L>0`, `E>=0`, `C_1>=0`, and `gamma>0` satisfying `gamma<=min(gamma_B,e^{-10})`, `4E gamma^2<=1`, and `C_1 gamma^2(1+log(1/gamma))^{20}<=A/2`. Put

```
phi(g)=g^2(1+log(1/g))^{20},   v=gamma^{-2}>=e^{20},   eta=C_1 phi(gamma) in [0,A/2].
```

`phi` is strictly increasing on `(0,e^{-10}]`. An admitted history through `N` satisfies `g_j<=gamma` (`u_j>=v`), the recurrence `u_j-u_{j+1}=b_j+epsilon_j` with `b_j=B_{j+1}-B_j`, `B_n=sum_{j<n}b_j`, the state-dependent increment bound

```
(DS1)   |epsilon_j| <= C_1 phi(g_j),
(DS2)   |B_n - nA| <= E        (n>=0),
```

and the terminal condition `u_N=h>=h_1=v+2E`. For `j<N`,

```
|epsilon_j| <= C_1 phi(g_j) = eta * r(u_j/v),      r(x):=x^{-1}[(1+(1/2)log(vx))/(1+(1/2)log v)]^{20}, x>=1.
```

**Lemma 1 (`PROVED`).** `r(1)=1`, `r(x)>0`, and `r` is strictly decreasing on `[1,infty)`. For `v>=e^{20}` and `0<eta<=A/2`, the map `F(e)=eta r(1+(A-e)/v)` has a unique fixed point `e_*` in `(0,eta)` (and `e_*=0` when `eta=0`).

*Proof.* With `L_v=1+(1/2)log v>=11`, `d log r/d log x = -1 + 10/(L_v+(1/2)log x) <= -1+10/11 <0`, proving strict decrease. For `e in [0,eta]`, `x(e)=1+(A-e)/v>1` because `A-e>=A-eta>=A/2>0`. Thus `0<F(0)<F(e)<F(eta)<eta`; `F` is continuous and strictly increasing, so there is a unique fixed point `e_* in (0,eta)`. If `eta=0`, `C_1=0` and `e_*=0`. ∎

---

## 2. Exact state-dependent increment floor and sharp dichotomies

**Theorem 2 (`PROVED`).** Let `0<eta<=A/2` and let `(u_0,...,u_N)` be any history admitted through `N` with terminal `h=u_N>=h_1=v+2E`, satisfying `(DS1)` and `(DS2)`. Let `e_*` be the fixed point of Lemma 1.

1. **Uniform state-dependent floor.** For every `0<=j<N`, `u_j >= v+A-e_*`.
2. **Per-step increment floor.** For every `0<=j<N`, `u_j-u_{j+1} = b_j+epsilon_j >= A-2E-e_*`.
3. **Fixed lower half.** The inequality `u_k-u_N >= (A/4)(N-k)` holds for all `0<=k<N` and all such histories (at fixed parameters) **iff** `2E+e_* <= 3A/4`.
4. **Positive all-window linear bound.** There exists a fixed `c>0` (depending on `A,E,gamma,C_1,L`, not on `k,N`) such that `u_k-u_N >= c(N-k)log L` for all `0<=k<N` and all such histories **iff** `2E+e_* < A`.

*Proof.*

**Band.** By `(DS2)`, `B_n-B_k-A(n-k)` has absolute value at most `2E`; by `(DS1)`, `|sum_{j=k}^{n-1}epsilon_j|<=eta(n-k)`. Hence for `t=n-k>=1`,
`(A-eta)t-2E <= u_k-u_n <= (A+eta)t+2E`. Applying this on `[j,N]` (`t=N-j>=1`) gives `u_j-h >= (A-eta)(N-j)-2E >= A-eta-2E`, so

```
u_j >= h+A-eta-2E >= v+A-eta              (A)
```

because `h>=v+2E`.

**Step 1 (`j<=N-2`).** If `N-j>=2`, the band gives `u_j >= h+2(A-eta)-2E >= v+2(A-eta) >= v+A`, since `eta<=A/2`; and `v+A>v+A-e_*`. For `N<=1` there is no such `j`.

**Step 2 (`j=N-1`).** Put `a_0=eta`, `a_{k+1}=F(a_k)=eta r(1+(A-a_k)/v)`. Since `a_1=F(eta)<eta` and `F` is increasing, `a_k` decreases to `e_*`. We prove `u_{N-1}>=v+A-a_k` by induction. For `k=0` this is (A). If `u_{N-1}>=v+A-a_k`, then `u_{N-1}/v>=1+(A-a_k)/v`, so

```
|epsilon_{N-1}| <= eta r(u_{N-1}/v) <= eta r(1+(A-a_k)/v) = a_{k+1}.
```

Also `b_{N-1}>=A-2E` from `(DS2)`. Hence

```
u_{N-1}=h+b_{N-1}+epsilon_{N-1} >= (v+2E)+(A-2E)-a_{k+1}=v+A-a_{k+1}.
```

Letting `k->infty` gives `u_{N-1}>=v+A-e_*`. Together with Step 1, item 1 holds for every `j<N`.

**Step 3.** For every `j<N`, item 1 gives `u_j/v>=1+(A-e_*)/v`, so `|epsilon_j|<=eta r(1+(A-e_*)/v)=e_*`. With `b_j>=A-2E`, item 2 follows.

**Step 4 (sufficiency).** Put `delta_0=A-2E-e_*`. If `2E+e_*<=3A/4`, then `delta_0>=A/4`, and summing item 2 gives `u_k-u_N>=delta_0(N-k)>=(A/4)(N-k)`. If `2E+e_*<A`, then `delta_0>0`, so `u_k-u_N>=delta_0(N-k)` and the positive bound holds with `c=delta_0/log L>0`.

**Step 5 (necessity).** Suppose `2E+e_*>=3A/4` (respectively `>=A`). Define

```
B_0=0,  B_1=A+E,  B_2=2A-E      (deviations 0,+E,-E: DS2 holds),
b_0=B_1=A+E,  b_1=B_2-B_1=A-2E,
epsilon_0=0,  epsilon_1=-e_*,
u_2=h_1=v+2E,  u_1=u_2+b_1+epsilon_1=v+A-e_*,  u_0=u_1+b_0.
```

Since `e_*<eta<=A/2`, `u_1=v+A-e_*>v`, `u_0>u_1>v`, `u_2=h_1>=v`. At step 1, `u_1/v=1+(A-e_*)/v`, so `C_1 phi(g_1)=eta r(1+(A-e_*)/v)=e_*=|epsilon_1|`; at step 0, `|epsilon_0|=0<=C_1 phi(g_0)`. Thus actual `(DS1)` and `(DS2)` hold and all `g_j<=gamma`. Finally `u_1-u_2=delta_0`. If `2E+e_*>=A`, then `delta_0<=0` and the positive all-window bound fails for every `c>0`. If `2E+e_*>3A/4`, then `delta_0<A/4` and the fixed `(A/4)` bound fails at `k=1,N=2`. ∎

**Remark (`C_1=0`).** If `eta=0`, `(DS1)` forces `epsilon_j=0`; both dichotomies hold with `e_*=0`: fixed bound iff `2E<=3A/4`, positive all-window bound iff `2E<A`.

---

## 3. Sharp worst-case thresholds

**Corollary 3 (`PROVED`).** Define `bar_e_*=e_*(A/2) in (0,A/2)` (the fixed point at `eta=A/2`, i.e. `C_1=A/(2 phi(gamma))`). Then:

1. For every admissible `C_1`, the fixed `(A/4)` bound holds for all admitted histories if `2E+bar_e_*<=3A/4`; if `2E+bar_e_*>3A/4`, the choice `C_1=A/(2 phi(gamma))` and the Step-5 history violate it.
2. For every admissible `C_1`, the positive all-window bound holds for all admitted histories if `2E+bar_e_*<A`; if `2E+bar_e_*>=A`, the choice `C_1=A/(2 phi(gamma))` and the Step-5 history violate it.
3. `bar_e_*<A/2` strictly for finite `v` and `A>0`; hence the worst-case thresholds `3A/8-bar_e_*/2` and `A/2-bar_e_*/2` are strictly larger than the relaxed-class thresholds `A/8` and `A/4`.

*Proof.* `e_*(eta)` is nondecreasing in `eta` (monotone iteration of `F_{eta}`), so `e_*(eta)<=bar_e_*`; the sufficient directions follow from Theorem 2. The failure directions use the admissible choice `C_1=A/(2 phi(gamma))` and the Step-5 history. At `eta=A/2`, the argument `1+(A/2)/v>1`, so `r<1` and `bar_e_*<A/2`. ∎

In the relaxed constant-allowance class `|epsilon_j|<=eta` the fixed point condition is `e<=eta`, giving the constant-allowance thresholds `2E+eta<=3A/4` and `2E+eta<A`. Since `e_*<eta` for `eta>0`, actual state-dependent `DS1` strictly enlarges the admissible region. The Step-5 history with `epsilon_1=-e_*` saturates `C_1 phi(g_1)=e_*<eta=C_1 phi(gamma)` at `g_1<gamma`; it is genuinely inside the state-dependent allowance, not a relaxed boundary artifact.

---

## 4. Explicit admissible counterexamples

### 4.1 Main tuple (`A=E=10^{11}`, `gamma=10^{-6}`, `eta=A/4`)

Take `A=E=10^{11}`, `v=10^{12}`, `gamma=10^{-6}`, `C_1=eta/phi(gamma)` with `eta=A/4=2.5*10^{10}`. All smallness conditions hold: `gamma^2=10^{-12}<e^{-20}`, `4E gamma^2=2/5<=1`, `eta=A/4<=A/2`. Define

```
N=2,  h=u_2=v+2E=1.2*10^{12},  b_0=A+E=2*10^{11},  b_1=A-2E=-10^{11},
epsilon_0=epsilon_1=0,
u_1=u_2+b_1+epsilon_1=1.1*10^{12},  u_0=u_1+b_0+epsilon_0=1.3*10^{12}.
```

Then `B=(0,2*10^{11},1*10^{11})`, so `B_1-A=+E`, `B_2-2A=-E`: `(DS2)` holds with equality. `(DS1)` holds since `epsilon_j=0<=C_1 phi(g_j)`. All `u_j>=v`. Yet `u_1-u_2=-10^{11}<0`, so both the positive all-window bound and the fixed `(A/4)` bound fail. The history lies inside the state-dependent band: `u_1-u_2=-10^{11} in [-1.25*10^{11},3.25*10^{11}]`.

### 4.2 Sharp rational tuple (`A=4`, `v=10^9`, `E=101/100`, `eta=2`)

Take `A=4`, `gamma=10^{-9/2}` (`v=10^9`), `E=101/100`, `C_1=2/phi(gamma)` so `eta=C_1 phi(gamma)=2=A/2`. Admissibility: `gamma^2=10^{-9}<e^{-20}` (certified by `e<2.72` giving `e^{20}<4.92*10^8<10^9`), `4E gamma^2=4.04*10^{-9}<=1`, `eta=A/2`. Let `e=99/50=1.98`; define

```
h=u_2=v+2E=10^9+101/50,   b_0=A+E=501/100,   b_1=A-2E=99/50,
epsilon_0=0,   epsilon_1=-99/50,
u_1=u_2+b_1+epsilon_1=u_2,   u_0=u_1+b_0=10^9+703/100.
```

Then `B_1=501/100=A+E`, `B_2=699/100=2A-E`; `(DS2)` holds with deviations `+E,-E`. All `u_j>=v` and `u_2=h_1`. At step 1, `u_1/v=1+2.02*10^{-9}` and `C_1 phi(g_1)=2 r(1+2.02*10^{-9})`. Using `20<log(10^9)<21`, `delta-delta^2/2<log(1+delta)<delta` (`delta>0`), and `(1+a)^{20}>=1+20a`, exact rational arithmetic certifies `r(1+2.02*10^{-9})>0.999`, hence `C_1 phi(g_1)>1.998>1.98=|epsilon_1|`: state-dependent `(DS1)` holds strictly. Yet `u_1-u_2=0`: the positive all-window bound fails (0 is not positive) and the fixed `(A/4)` bound fails (`0<1`). At step 0, `epsilon_0=0<=C_1 phi(g_0)`.

For this tuple, `r(1+4*10^{-9})>0.999` gives `bar_e_* >= eta r(1+A/v)=2 r(1+4*10^{-9})>1.998`. Hence the worst-case thresholds satisfy `3A/8-bar_e_*/2<0.501` and `A/2-bar_e_*/2<1.001`; the chosen `E=101/100` exceeds both by about `0.01`, showing failure persists arbitrarily close above the sharp boundary.

---

## 5. Checks and reproducibility

Run `python3 checks.py` -> writes `checks.log`: **SUMMARY PASS=56 FAIL=0 TOTAL=56** (pure Python 3 stdlib, deterministic, reads no files; exact `Fraction` decisions, no floating-point decision).

- **A (9):** Taylor bounds `2.71<e<2.72`; exact rational powers `e^{20}<10^9<e^{21}` giving `20<log(10^9)<21`; `10^{-9}<e^{-20}`; `R1(1/7)=15/49`, `R2(1/7)=15/64`; main-tuple `4E/v=2/5`; `D_eta/(h-rho_eta)=13/43<=15/49`.
- **B (7):** derivative bound `10<1+0.5*20`; `r(1)=1`; `A-eta>=A/2`; strict worst-case threshold improvements; algebra `delta_0>=A/4` under `2E+e<=3A/4`.
- **C (7):** certified rational lower bounds `r(1+4*10^{-9})>0.999`, `r(1+2.02*10^{-9})>0.999` and `>0.99`; exact monotone bracket `1.98<bar_e_*<2`; `bar_e_*>1.998`; worst-case thresholds `<1.001` and `<0.501`; `E=101/100` exceeds both.
- **D (9):** main-tuple admissible history: `b_1=-10^{11}`, `B_1=A+E`, `B_2=2A-E`, all `u_j>=v`, terminal `h=h_1`, increment `-10^{11}<0`, fixed-bound failure, compatibility with the band.
- **E (16):** sharp rational tuple: `4E gamma^2<=1`, `gamma<=e^{-10}`, `eta=A/2`, `(DS2)` deviations `+E,-E`, terminal `h=h_1`, `u_1=u_2`, admissibility, certified `|epsilon_1|=1.98<C_1 phi(g_1)`, zero increment, fixed-bound failure, threshold comparisons, band membership.
- **F (5):** corruption controls: `epsilon_1=2.08>eta=2` violates `(DS1)`; `E=2/5` is not above the worst fixed threshold; `u_1=v-1` rejected; equality `2E+e_*=3A/4` gives `delta_0=A/4` (bound holds) and `2E+e_*=A` gives `delta_0=0` (positive bound fails).

---

## 6. Relation to the constructive UV/RG frontier and minimal missing lemma

1. **Analytic consequences closed.** The state-dependent band proves the comparisons, summation bound, upper half of the bound at every step, lower half on windows `m>=n_0=ceil(8E/A)`, and the envelope. This report adds the exact state-dependent threshold for the stronger literal all-window lower half and its sharp failure boundary. No additional analytic inequality remains between `(DS1)/(DS2)` and these consequences.
2. **Literal lower half obstructed in the sharp regime.** If `2E+e_*>=A` (respectively `>3A/4` for the fixed `A/4` form), the literal all-window lower bound is false in the actual state-dependent `(DS1)/(DS2)` class; explicit admissible histories above fail it. Therefore the Remark 4.7 reading of Balaban `(B4)` cannot be replaced by proving the literal bound from the printed analytic inputs alone.
3. **Minimal remaining lemma.** The remaining source-reading gap is precisely the reading that Balaban `(B4)` uses only the comparison/summation/upper-half and `m>=n_0` lower-half properties (Smith Remark 4.7, `sec03.tex:558-598`), not the literal lower half on short windows. Equivalently, if one insists on proving the literal bound, the minimal missing input is `2E+e_*<A` (or an independent positive-last-increment/step-invariance theorem, itself unsupported by the printed/formal source and refuted by exact rational block-spin models). The true open-leaf cut-set of the existence core remains the five-leaf set `{B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47}`.
4. **Scope guard.** None of this is a 4D SU(2) Wilson theorem. Actual Wilson values of `A,E,C_1,gamma` are not known numerically, whether Wilson satisfies `2E+e_*<A` is `OPEN`, and actual existence, continuum, mass gap, and Clay remain `OPEN`.

---

## 7. Credits and final labels

**Credits:** A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979, CC-BY-4.0, deposited `sec03.tex` snapshot read-only; T. Balaban CMP papers via existing source audits. Predecessor campaign derivations (state-dependent band, criterion lattice, cut-set audit, band witnesses) are internal read-only inputs used with credit. No external files copied; no network used.

**Exact final labels.**
- **`PROVED`:** Lemma 1 (`r` strictly decreasing, unique state-dependent effective allowance `e_*`); Theorem 2 (uniform floor `u_j>=v+A-e_*`, per-step floor `A-2E-e_*`, exact fixed-bound and positive-all-window dichotomies); Corollary 3 (worst-case `bar_e_*` thresholds, strict improvement over relaxed-class constants); 56/0 exact rational certificate.
- **`COUNTEREXAMPLE` (state-dependent `DS1` model-parameter class only):** main-tuple history with `epsilon=0` and increment `-10^{11}<0`; sharp rational tuple with increment `0` and certified strict `(DS1)` admissibility; these refute the literal all-window lower half in the sharp regime `2E+e_*>=A` (fixed form `>3A/4`).
- **`PROVED-CONDITIONAL`:** conditional statements on the qualified Smith/Bałaban frontier; no actual-Wilson claim.
- **`PROOF SKETCH WITH GAPS`:** Remark 4.7 source reading of `(B4)`.
- **`OPEN`:** actual numerical values of `A,E,C_1,gamma` and sign of `A-2E-e_*` for Wilson; `B5/B6` line readings; Smith section 4.5 one-loop audit; step invariance; actual Wilson existence, continuum, Wightman/E1/E4, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
