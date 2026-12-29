# State-dependent UV-stability band, inherited-witness erratum, and exact all-window threshold for the running-coupling lower bound

## Summary card

- **Deliverable:** an exact sharpening of the UV-stability band for the constructive Wilson existence chain when the state-dependent increment bound of Smith's one-loop/two-loop coupling analysis is retained, an audit showing that a previously cited sharpness witness is not admissible for that bound, and an exact threshold for a literal all-window lower bound on the running inverse coupling. Includes a pure-stdlib exact rational audit (52 checks, 0 failures).
- **Exact claims and labels:**
  1. `PROVED` (coupling-band algebra). With actual state-dependent allowance `eta = C_1 phi(gamma) <= A/2`, where `phi(g) = g^2(1+log(1/g))^{20}` increases on `(0,e^{-10}]`, every admitted coupling history obeys `(A-eta)t - 2E <= u_k-u_n <= (A+eta)t + 2E` (`t=n-k`), with `D_eta = A+eta+2E` and `rho_eta = (2E-A+eta)_+`. The sharp terminal floor is `u_n >= h-rho_eta`; all comparisons hold on a fixed terminal `h` if `D_eta <= R1(beta)(h-rho_eta)`; and all comparisons hold for every admissible history if `D_eta G_eta <= R1(beta)`, where `G_eta = 1/(gamma^{-2}+delta_eta)`, `delta_eta = min(A-eta,2E)`, `R1(beta)=beta(2+beta)`. At `eta=A/2` these reduce exactly to the inherited constants `D'=3A/2+2E`, `rho=(2E-A/2)_+`, `G=1/(gamma^{-2}+min(A/2,2E))`; for `eta<A/2` they are strictly sharper.
  2. `COUNTEREXAMPLE` / `ERRATUM` (abstract parameter instance and inherited-witness audit). The scaled witness `A=E=10^{11}`, `u=(28,28,21,24)*10^{12}/20`, `b=(0,6,-2)*10^{12}/20`, `epsilon=(0,1,-1)*10^{12}/20` does not satisfy the actual state-dependent increment bound for any admissible `C_1`: at steps `j=1,2`, `u_j>gamma^{-2}` gives `g_j<gamma`, hence `C_1 phi(g_j) < C_1 phi(gamma) <= A/2 = lambda = |epsilon_j|`. It is sharp only for the relaxed step-independent allowance `|epsilon_j|<=A/2`. The old threshold `D'<=R1(beta)(h-rho)` is also not necessary under the actual bound: the admissible tuple `A=E=10^{11}`, `gamma=10^{-6}`, `eta=C_1 phi(gamma)=A/4=2.5*10^{10}`, `beta=1/7`, `h=h1=1.2*10^{12}` has old ratios `D'/(h-rho)=D'G=1/3>15/49=R1`, yet new ratios `D_eta/(h-rho_eta)=D_eta G_eta=13/43<=15/49`; by Theorem 2 every actual-bound history at these parameters satisfies both comparisons.
  3. `PROVED` (strict margin and all-window threshold). If `E>0`, every admissible history has `u_j>=gamma^{-2}+delta_eta>gamma^{-2}`, hence `|epsilon_j|<eta<=A/2` at every step: the boundary `|epsilon|=A/2` is never attained. In the constant-`eta` allowance class, the literal lower bound `u_k-u_N >= c(N-k) log L` for some fixed `c>0` and all `k<N` holds for all histories iff `E<(A-eta)/2`; the converse explicit `N=2` history has `u_1-u_2=A-2E-eta<=0`. Since `eta<=A/2`, the worst-case sufficient actual-bound threshold is `E<A/4`. The previously used window bound on `m>=n0=ceil(8E/A)` follows automatically for all `eta<=A/2`.
  4. `PROVED-CONDITIONAL` / `OPEN` (shortest existence-chain frontier). The comparison step is upgraded to `D_eta G_eta<=R1(beta)` (the parameter choice is constructible: choose `beta_B=1/7` first and then sufficiently small `gamma`, so `eta->0` and `G_eta->0` while all smallness conditions hold). The OS-core frontier is unchanged: Bałaban printed package `(B1)-(B6)` with citation/wording patches, the `(B5)/(B6)` line readings, Smith sections 4.5 and 5-11, the Remark 4.7 reading of `(B4)`, and the UV parameter-feasibility node. The precise failing lemma remains the Remark 4.7 reading. Actual 4D SU(2) Wilson existence, UV-OS continuum, uniqueness, Wightman/E1/E4 and mass gap remain `OPEN`; the Clay problem remains `OPEN`.
- **Scope:** exact coupling-band/increment algebra, an explicit admissible-parameter model instance, and a source-reading frontier for the conditional actual-Wilson chain. No unconditional actual-Wilson theorem, continuum construction, or mass-gap claim is proved; no band or model-class result is promoted to Wilson.
- **Constants:** `A=A_L=c_G log L>0`, `E>=0`, `eta=C_1 phi(gamma)<=A/2`, `D_eta=A+eta+2E`, `rho_eta=(2E-A+eta)_+`, `delta_eta=min(A-eta,2E)`, `G_eta=1/(gamma^{-2}+delta_eta)`, `R1(1/7)=15/49`, `R2(1/7)=15/64`. Main witness `A=E=10^{11}`, `gamma=10^{-6}`, `gamma^{-2}=10^{12}`, `eta=25*10^9=A/4`, `beta=1/7`, `h=1.2*10^{12}=h1`: `D'=3.5*10^{11}`, `rho=1.5*10^{11}`, `D_eta=3.25*10^{11}`, `rho_eta=1.25*10^{11}`, `h-rho=1.05*10^{12}`, `h-rho_eta=1.075*10^{12}`, old ratio `1/3`, new ratio `13/43`, margin `15/49-13/43=8/2107>0`, old-vs-new gap `1/3-13/43=4/129>0`. Concrete constant-allowance negative-increment witness `A=4,E=2,eta=1,h=14`: `u=(19,13,14)`, `b=(6,0)`, `epsilon=(0,-1)`, `B=(0,6,6)`, deviations `(0,2,-2)`, `u_1-u_2=-1`.
- **Files:** report and a pure-Python 3 stdlib exact-rational audit script (52 PASS / 0 FAIL, `fractions.Fraction` decisions, deterministic, no file reads).
- **One-line public summary:** Retaining the state-dependent increment allowance strictly sharpens the UV-stability band and comparison criteria, shows the inherited constant-allowance sharpness witness is inadmissible, and fixes the exact threshold for a literal all-window lower bound on the running coupling.

---

## 1. Setting and exact inputs

Fix `A:=A_L=c_G log L>0` and `E>=0` as in Smith's trajectory analysis, and choose `gamma>0` satisfying `gamma<=min(gamma_B,e^{-10})`, `4E gamma^2<=1`, and `C_1 gamma^2(1+log(1/gamma))^{20}<=A/2`. Put

```
phi(g) = g^2 (1+log(1/g))^{20},       g in (0,e^{-10}],       eta := C_1 phi(gamma) <= A/2.
```

Smith's derivative `phi'(g)=2g(1+log(1/g))^{19}(log(1/g)-9)` is positive on `(0,e^{-10}]`, so `phi` is strictly increasing there.

For an admitted history `(g_0,...,g_N)` with `g_j<=gamma`, `u_j=g_j^{-2}`, increments `mathcal B_{j+1}` and `B_n=sum_{j<n} b_j`, the two analytic inputs are:

- **(increment bound)** `|mathcal B_{j+1}-b_j| <= C_1 phi(g_j)` for every `j`; writing `epsilon_j := mathcal B_{j+1}-b_j = u_j-u_{j+1}-b_j`, we have `|epsilon_j| <= C_1 phi(g_j) <= eta` because `g_j<=gamma`.
- **(cumulative bound)** `|B_n-nA| <= E` for every `n>=0`.

The previously used `|epsilon_j|<=A/2` is only the worst-case consequence `eta<=A/2`; it is strict whenever `g_j<gamma`. Set

```
D_eta := A+eta+2E,     rho_eta := max(0, 2E-A+eta),     delta_eta := min(A-eta, 2E),
G_eta := 1/(gamma^{-2}+delta_eta),     R1(beta):=beta(2+beta),     R2(beta):=1-(1+beta)^{-2}.
```

At `eta=A/2` these are the inherited constants `D'=3A/2+2E`, `rho=max(0,2E-A/2)`, `delta=min(A/2,2E)`, `G=1/(gamma^{-2}+delta)`.

## 2. Sharpened band, floor and UV-stability criteria (`PROVED`)

**Theorem 1 (eta-band).** Every admitted history satisfies, for all `0<=k<=n<=N` with `t=n-k>=1`,

```
(A-eta)t - 2E  <=  u_k-u_n  <=  (A+eta)t + 2E.                 (B_eta)
```

*Proof.* By the recursion, `u_k-u_n = (B_n-B_k) + sum_{j=k}^{n-1} epsilon_j`. The cumulative bound gives `|(B_n-B_k)-A(n-k)|<=2E`. The increment bound gives `|sum_{j=k}^{n-1} epsilon_j| <= sum_{j=k}^{n-1} C_1 phi(g_j) <= eta t`. Adding the two bounds yields `(B_eta)`; for `t=1`, `u_j-u_{j+1}=b_j+epsilon_j` with `B_{j+1}-B_j = b_j`, so the same argument gives the one-step interval `[(A-eta)-2E, (A+eta)+2E]`. ∎

At `eta=A/2`, `(B_eta)` is exactly the inherited band; for `eta<A/2` both sides are strictly tighter.

**Theorem 2 (floor and UV-stability criteria).** Let `0<eta<=A/2` and let `u_0,...,u_N` be an eta-band history with terminal `h=u_N>=h1:=gamma^{-2}+2E` and `u_j>=gamma^{-2}` (admitted). Put `D_eta=A+eta+2E`, `rho_eta=(2E-A+eta)_+`, `delta_eta=min(A-eta,2E)`, `G_eta=1/(gamma^{-2}+delta_eta)`.

1. **Sharp terminal floor.** For every `0<=n<=N`, `u_n >= h-rho_eta`.
2. **Fixed-terminal criterion.** If `D_eta <= R1(beta)(h-rho_eta)`, then for all `0<=m<n<=N` (`t=n-m`),
   ```
   g_n <= (1 + D_eta t/(h-rho_eta))^{1/2} g_m <= (1+beta) t^{1/2} g_m,
   g_m <= (1+beta) g_n.
   ```
3. **Admissible-history uniform criterion.** Every admissible history (`h>=h1`) satisfies `u_n >= gamma^{-2}+delta_eta` for all `n`, hence `g_n^2 <= G_eta`. If `D_eta G_eta <= R1(beta)`, both comparisons of item 2 hold for every admissible history, every terminal `h>=h1`, and every admissible box.
4. **Monotonicity.** As `eta` increases on `(0,A/2]`: `D_eta` increases to `D'`, `rho_eta` increases to `rho`, `delta_eta` decreases to `delta`, `G_eta` increases to `G`. Hence `D_eta G_eta <= D'G`; if `eta<A/2` and `A+E>0`, `D_eta<D'` and the criterion `D_eta G_eta<=R1` is strictly weaker than the inherited `D'G<=R1`.

*Proof.* (1) For `n=N` trivial. For `n<N`, apply `(B_eta)` to `(n,N)`: `u_n-h >= (A-eta)(N-n)-2E >= (A-eta)-2E`. If `2E<=A-eta`, this is `>=0` and `u_n>=h>=h1`; if `2E>A-eta`, this is `-(2E-A+eta)=-rho_eta`, so `u_n>=h-rho_eta`. In both cases `u_n>=h-rho_eta`.

(2) By `(B_eta)`, `u_m-u_n <= D_eta t` and `u_n-u_m <= rho_eta` (the latter because `u_m-u_n >= (A-eta)t-2E >= -rho_eta`). Also `u_m,u_n >= h-rho_eta`. Thus for `t>=1`:
```
g_n^2/g_m^2 = u_m/u_n <= 1 + D_eta t/(h-rho_eta) <= 1+R1(beta)t <= (1+beta)^2 t,
```
where the last step is `1+R1(beta)t = 1+((1+beta)^2-1)t <= (1+beta)^2 t`. Since `0<=rho_eta<=D_eta`, `D_eta/(h-rho_eta)<=R1` gives `rho_eta/(h-rho_eta)<=R1`, so
```
g_m^2/g_n^2 = u_n/u_m = 1+(u_n-u_m)/u_m <= 1+rho_eta/(h-rho_eta) <= 1+R1 = (1+beta)^2.
```
Taking square roots gives item 2.

(3) Let `n<=N`. If `n=N`, `u_n=h>=gamma^{-2}+2E>=gamma^{-2}+delta_eta`. If `n<N`, item 1 with `h=h1` gives `u_n>=h1-rho_eta=gamma^{-2}+2E-rho_eta`. If `rho_eta=0` this is `gamma^{-2}+2E>=gamma^{-2}+delta_eta`; if `rho_eta=2E-A+eta` it is `gamma^{-2}+A-eta>=gamma^{-2}+delta_eta`. Thus `g_n^2=1/u_n<=G_eta`. Replacing `h-rho_eta` in the proof of item 2 by its lower bound `gamma^{-2}+delta_eta` gives the comparisons. ∎

**Exact witness of strict improvement.** Take `A=E=10^{11}`, `gamma=10^{-6}`, `eta=25*10^9=A/4`, `beta=1/7`, `h=h1=1.2*10^{12}`. Define `C_1:=eta/phi(gamma)>0`; then `C_1 phi(gamma)=eta=A/4<=A/2`, `gamma<=e^{-10}` (certified by `e^{10}<10^6`), and `4E gamma^2=2/5<=1`, so this is an admissible parameter instance. Then

| quantity | inherited (eta=A/2) | actual eta=A/4 |
|---|---|---|
| `D` | `D'=3.5*10^{11}` | `D_eta=3.25*10^{11}` |
| `rho` | `1.5*10^{11}` | `1.25*10^{11}` |
| `h-rho` | `1.05*10^{12}` | `1.075*10^{12}` |
| ratio at `h=h1` | `1/3` | `13/43` |
| uniform ratio | `D'G=1/3` | `D_eta G_eta=13/43` |

At `beta=1/7`, `R1=15/49`; `1/3>15/49` (old fails), while `13/43<=15/49` because `13*49=637<=645=15*43` (new holds, margin `8/2107`). The exact eta ceiling at this `h=h1` is `eta_max=[R1(h-2E+A)-(A+2E)]/(1+R1)=2.8125*10^{10}`, with `eta=2.5*10^{10}<eta_max<3*10^{10}`; `eta=3*10^{10}` violates the inequality.

## 3. Strict margin and erratum to the inherited sharpness witness

**Lemma 3 (strict increment margin; `PROVED`).** If `E>0`, every admissible history (`h>=h1`) and every `0<eta<=A/2` satisfies `u_j >= gamma^{-2}+delta_eta > gamma^{-2}` for all `j<=N`. Hence `g_j<gamma`, `phi(g_j)<phi(gamma)`, and

```
|epsilon_j| <= C_1 phi(g_j) < eta <= A/2        for every j<=N.
```

If `E=0`, the bound is strict for every `j<N`; only `j=N` can have `u_N=h=gamma^{-2}` when `h=h1`.

*Proof.* `delta_eta=min(A-eta,2E)>0` when `E>0` because `A-eta>=A/2>0`; Theorem 2(3) gives `u_j>=gamma^{-2}+delta_eta`. Strict monotonicity of `phi` on `(0,e^{-10}]` gives `C_1 phi(g_j)<C_1 phi(gamma)=eta` for `C_1>0` (if `C_1=0`, every `epsilon_j=0`). ∎

**Audit of the inherited sharpness witness (`COUNTEREXAMPLE/ERRATUM`).** A prior trajectory-sharp report constructed the unscaled history `u=(28,28,21,24)`, `b=(0,6,-2)`, `epsilon=(0,1,-1)` at `A=E=2`, `gamma^2=1/20`, then rescaled it by `lambda=10^{12}/20=5*10^{10}` to `A=E=10^{11}`, `gamma=10^{-6}`, `h=1.2*10^{12}`:

```
u=(1.4*10^{12}, 1.4*10^{12}, 1.05*10^{12}, 1.2*10^{12}),  b=(0, 3*10^{11}, -10^{11}),  epsilon=(0, 5*10^{10}, -5*10^{10}).
```

Checks: recurrence holds; `gamma^{-2}=10^{12}` and all `u_j>=10^{12}`; cumulative deviations are `(0,-10^{11},10^{11},-10^{11})`, bounded by `E=10^{11}`; the relaxed allowance `|epsilon_j|<=A/2=5*10^{10}` holds and is saturated at `j=1,2`; the relaxed band `(B_{A/2})` holds, with equality `u_1-u_2=3.5*10^{11}` at the upper edge and `u_2-u_3=-1.5*10^{11}` at the lower edge.

However, at `j=1,2` we have `u_j>gamma^{-2}` (`1.4*10^{12}` and `1.05*10^{12}` are both `>10^{12}`), hence `g_j<gamma`. By Lemma 3, for every admissible `C_1` (i.e. `C_1 phi(gamma)<=A/2=5*10^{10}`),

```
C_1 phi(g_j) < C_1 phi(gamma) <= 5*10^{10} = |epsilon_j|,     j=1,2.
```

Thus the scaled witness violates the actual state-dependent increment bound at both `j=1` and `j=2` for every admissible `C_1`; only the relaxed step-independent condition `|epsilon_j|<=A/2` holds. In the explicit instance `C_1 phi(gamma)=eta=A/4=2.5*10^{10}`, the violation is stronger: `|epsilon_j|=5*10^{10}>2.5*10^{10}`. The same argument applies to every scaling of the same profile: its error steps have `u_j>gamma^{-2}`, so they cannot saturate `A/2` under the actual bound. Consequently:

- The inherited floor `u_n>=h-rho` and sufficiency of `D'<=R1(h-rho)` survive as valid (weaker) statements because the actual bound implies the relaxed band `(B_{A/2})`.
- The inherited sharpness claim is not proved for the actual bound by that witness; it holds at most for the relaxed class `|epsilon_j|<=A/2`, i.e. for `eta=A/2` without the state-dependent constraint.
- The old trajectory threshold is not necessary under the actual bound. In the admissible tuple of Section 2, old `D'/(h-rho)=1/3>R1` and old `D'G=1/3>R1`, but new `D_eta/(h-rho_eta)=D_eta G_eta=13/43<=R1`; Theorem 2(2) then guarantees both comparisons for every actual-bound history ending at `h`, so no actual-bound counterexample to the comparisons exists at this tuple. (The band-class witness `(31,51/2,29)` of the earlier all-pairs audit is unaffected: it is explicitly a band-history statement, not an increment-bound sharpness claim.)

This is an erratum at the level of the abstract increment-bound parameter class and the inherited sharpness claim; it makes no assertion about the numerical value of the actual Wilson `C_1`.

## 4. Exact threshold for the literal all-window lower bound on the running coupling

Smith's Remark 4.7 records that the lower half of Balaban `(0.31)` on the last `n0=ceil(8E/A)` steps would require positive last increments; Proposition 4.30 proves the lower half only on windows `m>=n0` (`u_k>=h+(A/4)m`). The literal all-window statement is: there is a fixed `c>0` (depending on the fixed data, not on `k,N`) such that

```
u_k-u_N >= c (N-k) log L        for all 0<=k<N.                 (LIT)
```

**Theorem 4 (eta-allowance dichotomy; `PROVED`).** Let `0<eta<=A/2` and consider the class of histories satisfying the cumulative bound and the constant-`eta` bound `|epsilon_j|<=eta`.

1. If `E < (A-eta)/2`, then every history in this class ending at any `h>=h1` satisfies
   ```
   u_k-u_n >= (A-eta)(n-k)-2E >= (A-eta-2E)(n-k) > 0     (0<=k<n<=N),
   ```
   so `(LIT)` holds on all windows with `c=(A-eta-2E)/log L>0`.
2. If `E >= (A-eta)/2`, the explicit `N=2` history
   ```
   b_0=A+E,  b_1=A-2E,  epsilon_0=0,  epsilon_1=-eta,  u_2=h,  u_1=h+A-2E-eta,  u_0=u_1+A+E
   ```
   is admitted through `N=2` for every `h>=h1` (indeed `u_1>=gamma^{-2}+A-eta>=gamma^{-2}` for `h=h1`, and `u_0>=u_1`), satisfies the cumulative bound (`B=(0,A+E,2A-E)`, deviations `(0,E,-E)`), the eta-band, and has terminal increment `u_1-u_2=A-2E-eta <= 0`; hence `(LIT)` fails on the window `[1,2]` for every `c>0`.
3. In particular, for the actual increment bound, `eta<=A/2` gives the worst-case sufficient threshold **`E < A/4`** for `(LIT)` on all histories; the sharp constant-`eta` threshold is `E < (A-eta)/2`, which is strictly weaker when `eta<A/2`.
4. The inherited window bound on `m>=n0=ceil(8E/A)` does not need any new condition: for `m>=n0`, `2E<=Am/4`, so
   ```
   (A-eta)m-2E >= (A-eta)m-Am/4 = (3A/4-eta)m >= Am/4        (eta<=A/2).
   ```

*Proof.* Item 1 is `(B_eta)` with `t=n-k>=1`: `A-eta-2E>0` implies `(A-eta)t-2E >= (A-eta-2E)t`. Item 2 is direct substitution: recursion gives `u_0-u_1=b_0+epsilon_0=A+E`, `u_1-u_2=b_1+epsilon_1=A-2E-eta`; cumulative deviations `B_1-A=E`, `B_2-2A=-E`; `u_2=h>=gamma^{-2}+2E>=gamma^{-2}`, `u_1=h+A-2E-eta>=gamma^{-2}+A-eta>=gamma^{-2}`, `u_0>u_1`. The eta-band follows from the recursion and the cumulative bound as in Theorem 1. Item 3 follows from `eta<=A/2` in item 1 and the instance `eta=A/2` in item 2. Item 4 is the displayed inequality. ∎

**Concrete eta-class witness for item 2.** `A=4`, `E=2`, `eta=1`, `h=14=h1` (`gamma^{-2}=10`): `u=(19,13,14)`, `b=(6,0)`, `epsilon=(0,-1)`, `B=(0,6,6)`, deviations `(0,2,-2)` bounded by `E=2`; all `u_j>=10`; the eta-band holds on all three pairs; and `u_1-u_2=-1<0`. At the main actual-bound tuple `A=E=10^{11}`, `eta=2.5*10^{10}`, `E>=(A-eta)/2=3.75*10^{10}`, so Theorem 4 does not certify `(LIT)` there; the strict margin of Lemma 3 leaves this as an open refinement, not a Wilson claim.

## 5. Shortest-chain frontier and precise failing lemma (`PROVED-CONDITIONAL` / `OPEN`)

The eta-band theorem replaces only the UV-transfer comparison node; it does not discharge any source-reading or continuum input. The shortest actual-Wilson OS-core chain audited in the deposited Smith TeX and prior consumer certificates is:

| Node | Content | Depends on |
|---|---|---|
| Printed package | Bałaban `(B1)-(B6)` with citation/wording patches; `(B5)` insertions and `(B6)` large-field histories; Smith sections 4.5 and 5-11 | printed/source audits (`OPEN` line-audit obligations) |
| Coupling increments | `|epsilon_j|<=C_1 phi(g_j)` and `|B_n-nA|<=E` | Printed package |
| Eta-band | Theorem 1: `(B_eta)` with `eta=C_1 phi(gamma)<=A/2` | Coupling increments |
| UV stability | Theorem 2: floor, fixed-terminal criterion `D_eta<=R1(h-rho_eta)`, uniform criterion `D_eta G_eta<=R1`; power sums and window bounds | Eta-band, constructible parameter choice (`beta_B=1/7` first, then small `gamma`: `eta->0`, `G_eta->0`, so `D_eta G_eta->0<=R1` while all smallness conditions hold) |
| Trajectory | Exact shooting, asymptotic freedom, power/log sums, marked families, fixed-box comparison | UV stability, Printed package |
| Uniform sources | Multiscale representation and uniform signed cumulant estimates | Printed package, Trajectory |
| Continuum Schwinger | Subsequence, temperedness `E0'`, symmetry, reflection positivity, contact extension | Printed package, Uniform sources |
| OS axioms, Hilbert space, nontriviality | OS axioms, OS Hilbert space `H>=0`, scalar short-distance law/non-triviality | Continuum Schwinger, Printed package |
| Existence core | Theorem 1.1 parts (a), (b), (e), (f) and scalar short-distance law | OS axioms, Hilbert space, nontriviality |

No `I1`, `I2` or mass-gap seed `E` appears in the ancestry of the existence core; `I1` enters only the full operator product expansion, `I2` only the stress-tensor Ward identity, and `E` only the mass-gap/coordinate-clustering enrichment. The frontier is the printed package plus the `(B5)/(B6)` line readings, Smith sections 4.5 and 5-11, the Remark 4.7 reading of `(B4)`, and the constructible UV parameter-feasibility node. **The precise failing lemma remains the Remark 4.7 reading:** it is a reading of Bałaban's proofs, not a printed theorem, and its load-bearing point is the replacement of the literal two-sided `(0.31)` at every step by the Proposition 4.30 package, in particular the lower half only on windows `m>=n0`. The eta-band proves the upper half at every step and the `m>=n0` lower half, and the literal all-window lower half on every history only under `E<(A-eta)/2` (worst case `E<A/4`), which is not known for actual 4D SU(2) Wilson. The alternative step-invariance route remains unsupported by the printed/formal source, and the last-window negative increment witness survives in the eta-allowance class (Theorem 4(2)).

## 6. Audit and reproduction

The audit script uses pure Python 3 standard library only; all decisions use exact `fractions.Fraction` (including `e^{10}<10^6` via an exact rational upper bound), is deterministic, and reads no files. It runs 52 checks with 0 failures: constants and admissibility (9), eta-band constants and strict-improvement witness including a corruption control (19), inherited-witness audit against the actual state-dependent bound (12), strict-margin and all-window threshold grid plus concrete witness (10), and inherited-constant/boundary cross-checks (4).

## 7. Credits and final labels

Internal credits: prior trajectory-sharp report (criterion, scaled witness), prior all-pairs audit and frontier qualification, prior uniform-envelope criterion `D'G<=R1`, prior user-contract open cut-sets, prior step-invariance source obstruction. External credits: A. T. Smith, Zenodo 24094979, DOI 10.5281/zenodo.24094979 (CC-BY-4.0), deposited TeX snapshot read-only; T. Bałaban, Comm. Math. Phys. 85/86/99/102/109/116/119/122 (publisher OCR extracts; no page images). No new external code or unlicensed material was used.

**Final labels.**
- `PROVED`: eta-sharpened band Theorem 1; floor and UV-stability criteria Theorem 2; strict increment margin Lemma 3; exact constant-allowance all-window dichotomy Theorem 4; exact rational audit 52/0.
- `COUNTEREXAMPLE` / `ERRATUM` (abstract parameter instance): inherited scaled witness inadmissible for the actual state-dependent bound; old `D'<=R1(h-rho)` / `D'G<=R1` not necessary under that bound (`A=E=10^{11}`, `eta=A/4`, `h=1.2*10^{12}`, old `1/3>15/49`, new `13/43<=15/49`); `eta=A/2` boundary witnesses are relaxed-class only.
- `PROVED-CONDITIONAL`: shortest actual-Wilson OS-core chain on the printed package plus `(B5)/(B6)` line readings, Smith sections 4.5 and 5-11, the Remark 4.7 reading, and the constructible UV parameter node.
- `PROOF SKETCH WITH GAPS`: Remark 4.7 reading; `(B5)/(B6)` line readings; `(B3)(b)` packing as inherited.
- `OPEN`: actual 4D SU(2) Wilson existence, uniqueness, UV-OS continuum, mass gap, E1/E4 all-field, Wightman/sharp-time/contacts, seed `E`, `(I1)`, `(I2)`, source-level step invariance, frame inputs, diagonal/H2 inputs, and Clay problem. Actual 4D SU(2) Wilson remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
