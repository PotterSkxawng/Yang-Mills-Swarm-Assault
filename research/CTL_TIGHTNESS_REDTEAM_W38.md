# Red-team audit of the principal-box tightness-limit dictionary

**Scope.** A hostile audit of the abstract spectral/trace implications used in the principal-box `(CTL)_s`, `(P)`, `(FV-LIM)` and `(RG-LIM)` programme, with exact positive-spectrum counterexamples, a repaired tightness-limit theorem, and an independent exact check suite (`checks.py`, 3015 PASS / 0 FAIL). Nothing here is an actual 4D SU(2) Wilson proof or counterexample; the actual-Wilson status remains `OPEN`.

**Labels.** `PROVED` = complete proof given or exact finite arithmetic; `COUNTEREXAMPLE` = explicit abstract positive-spectrum family or formula refutation; `OPEN` = actual 4D SU(2) Wilson.

---

## 0. Verdict card

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** No result here proves or refutes principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, or Smith `E` for actual 4D Wilson; no actual-Wilson principal-tuning counterexample is constructed.

2. **Repaired tightness-limit theorem (`PROVED`).** For each centre sector fix finite-multiplicity nonnegative spectra `E_{N,j}`, counting measures `mu_N=sum_j delta_{E_{N,j}}`, and `L_N(t)=int e^{-tE} dmu_N(E)`. Define:
   - `(U)` uniform exponential tightness: for every `t>0`, `sup_N L_N(t)<infinity`;
   - `(V)` vague convergence `mu_N -> mu` to a locally finite measure with finite Laplace transform for every `t>0`;
   - `(I)` convergence of `L_N(m)` for every positive integer `m`.
   Then
   \[
   (CTL) \iff (U)+(V) \iff (U)+(I).
   \]
   Under `(CTL)`, the limit is a unique purely atomic integer-multiplicity counting measure with no finite accumulation, ordered levels converge in `[0,infinity]`, and
   \[
   (P) \iff \text{every sector has infinitely many limit atoms} \iff \lim_{t\downarrow0}L(t)=\infty.
   \]
   Equivalently `(CTL)∧(P)` is `(U)+(V to an infinite-atom counting measure)`.

3. **Erratum R1 / counterexample (`COUNTEREXAMPLE`).** The "if and only if" in report Theorem 2.1(1) - `(CTL)_s` iff the counting measures converge vaguely to a counting measure with finite Laplace transform for all `t>0` - is false without `(U)`. Exact family: `mu_N=delta_{ln 2}+2^N delta_{N ln 2}` has vague limit `delta_{ln 2}` and finite Laplace transform, while `L_N(1/2)=2^{-1/2}+2^{N/2}->infinity`. Repair: add `(U)` (or equivalently use report's `(U)+(V)` statement). This also agrees with the report E1 pile-up family.

4. **Erratum R2 / boundary-time counterexample (`COUNTEREXAMPLE`).** The claim (report Corollary C2) that a single-time bound `sup_N L_N(s)<infinity` (in particular `(B°)` at `s`) yields subsequential trace convergence for all `t >= s` is false at the boundary `t=s`. Exact family at `s=1` below satisfies `X_N(1)<c` strictly for every `N`, converges for every `t>1`, yet `L_N(1)` alternates between two distinct limits. Repair: convergence holds for `t>s`; `t=s` additionally requires uniform integrability of `e^{-sE}` (e.g. a uniform bound at some `s-eps`).

5. **Erratum R3 (`COUNTEREXAMPLE`).** The boxed equivalence in report section 2.2 item 4 is missing `(CTL)_s` on its left side. A family with `(P)` (ordered level limits `E_j=j`, infinite atoms) and `L_N(t)>=2^{N^2}e^{-t(N+1)}->infinity` for every `t>0` shows `(P)` alone does not imply `(CTL)_s`. Correct statement: `(CTL)_s∧(P) <=> (CTL)_s∧(lim_{t↓0}L_infty=infinity)`.

6. **Adjudication R4 (`COUNTEREXAMPLE` for one of two incompatible readings).** The corpus uses two incompatible meanings of `(FV-LIM)`: report Result 1(a) claims `(FV-LIM) <=> (CTL)` ("`(P)` is not part of `(FV-LIM)`"), while report/039 state `(FV-LIM) <=> (CTL)∧(P)`. The finite-atom family `E_{N,1}=1`, `E_{N,j}=ln N+(j-2)` (`j>=2`) has `L_N(t)->e^{-t}` for all `t>0` (`(CTL)` true, `(P)` false). If Definition 2.1 of `RENORMALIZED_SPECTRUM` requires infinitely many finite limit atoms `E_j->infinity`, this family is `(CTL)` but not `(FV-LIM)`, refuting report Result 1(a). If finite support padded by `E_j=+infinity` is admitted, the family is `(FV-LIM)` and report Theorem 2.1(4)/report are refuted instead. Repair: use two explicitly named notions, `(FV-LIM)_tr` (all-sector trace convergence; equivalent to `(CTL)`) and `(FV-LIM)_inf` (trace convergence plus infinite atoms in every sector; equivalent to `(CTL)∧(P)`). Downstream `D_N` convergence uses only trace values on the four boxes, hence only `(FV-LIM)_tr`; compact-resolvent/gap statements need `(FV-LIM)_inf`.

7. **Erratum R5 / floor-compatibility lemma (`PROVED`).** Exact straight-path all-`L` block-spin spectral equivariance requires exact torus-side scaling `T_{L N_0}=L T_{N_0}`. For the principal floor box `T_N=floor(Ns)`, the equality `T_{L^K N_0}=L^K T_{N_0}` for all `K>=1` holds iff `N_0 s` is an integer. Hence for irrational `s` there is no positive floor-compatible geometric cofinal sequence; for rational `s=p/q` it exists iff `q|N_0`. Consequence: report/039's "floor adjustments are controlled by shifted-time continuity" does not turn exact finite-`N` block-spin identities into a full-sequence `(CTL)_s` equivalence on principal floor boxes; report F3 is confirmed and generalised.

8. **Surviving content independently checked (`PROVED`/exact).** report Theorem 3.1 (`(CTL) <=> (U)+(V)`), report's analytic interpolation lemma (proof valid; sharp at `t=t_0`), the PTE(4,3)/Thue-Morse finite-sampling barrier, the rank-`K` Newton tightness theorem, and the aligned-plane straight-path all-`L` sector geometry all survive. Exact arithmetic in `checks.py` reproduces PTE(4,3) equal traces at `t=1,2,3` and difference `720/28561` at `t=4`; Thue-Morse `m=4` difference `1536/83521` at `t=4`; Newton elementary symmetric `e_4=480/28561` vs `660/28561`.

---

## 1. Corrected tightness-limit theorem (`PROVED`)

Work in one centre sector (drop `e`). Let `(E_{N,j})_{j>=1}` be nondecreasing finite-multiplicity spectra in `[0,infinity)`, `mu_N=sum_j delta_{E_{N,j}}`, `L_N(t)=int e^{-tE} dmu_N(E)<infinity` for all `t>0`, and `L(t)` a candidate limit. Define `(U)`, `(V)`, `(I)`, `(CTL)`, `(P)` as in the verdict card.

### Theorem 1
1. `(CTL) <=> (U)∧(V) <=> (U)∧(I)`.
2. Under `(CTL)`, there is a unique purely atomic Radon counting measure `mu=sum_j delta_{E_j}` (finite integer multiplicities, no finite accumulation) with `L(t)=int e^{-tE}dmu(E)` for all `t>0`; ordered levels converge in `[0,infinity]`; and `(P)` is equivalent to `mu([0,infinity))=infinity`, equivalently `lim_{tdownarrow0}L(t)=infinity`.

### Proof
- `(CTL)=>(U)`: each convergent real sequence is bounded.
- `(CTL)=>(V)`: for any `t>0` and `R>0`,
  \[
  mu_N([0,R]) \le e^{tR}L_N(t)\le e^{tR}\sup_M L_M(t)<\infty .
  \]
  Thus `mu_N` is locally uniformly bounded; Helly's selection theorem gives a subsequence converging vaguely to a locally finite `mu`. For fixed `t>0`, choose `0<t'<t`; then
  \[
  \int_{E>R} e^{-tE}\,dmu_N \le e^{-(t-t')R}L_N(t')\le C_{t'}e^{-(t-t')R}
  \]
  uniformly in `N`, while on `[0,R]` the functions `e^{-tE}` are bounded continuous. Hence `L_{N_k}(t)->int e^{-tE}dmu(E)` for every `t>0`. Uniqueness of the Laplace transform of locally finite measures with finite exponential moments identifies `mu` across all subsequences, so `mu_N->mu` vaguely.
- `(V)+(U)=>(CTL)`: the same uniform tail estimate and compact convergence give `L_N(t)->int e^{-tE}dmu(E)` for every `t>0`.
- `(CTL)=>(I)` is immediate. Conversely assume `(U)+(I)`: fix `T>0` and choose `0<t_0<T`. Put `r_{N,j}=e^{-E_{N,j}}` and `F_N(z)=sum_{j:r_{N,j}>0} r_{N,j}^z` (principal branch `r^z=e^{z log r}`), holomorphic on `Re z>0`. For `Re z>=t_0`,
  \[
  |F_N(z)|\le \sum_j r_{N,j}^{Re z}\le L_N(t_0)\le C<\infty .
  \]
  Montel's theorem gives local uniform subsequential limits on `{Re z>t_0}`. If `F,G` are two such limits, `F-G` is bounded holomorphic there and vanishes at all integers `m>t_0` by `(I)` (this uses `m>=1` and `t_0` arbitrary). Shifting `w=z-t_0`, the zeros `w_m=m-t_0>0` satisfy `sum_m (Re w_m)/(1+|w_m|^2)=sum_m 1/m=infinity` (fails the Blaschke condition for bounded holomorphic functions on a half-plane), so `F=G`. Hence `F_N->F` locally uniformly and `L_N(T)=F_N(T)->F(T)`; `T` arbitrary gives `(CTL)`.
- Atomicity, ordered convergence and `(P)`: under `(CTL)`, `(U)` gives `mu_N([0,R])<=e^{tR}C_t` for every `R`. A vague limit of integer point masses with a uniform local counting bound is a locally finite integer counting measure with no finite accumulation (on each `[0,R]` at most a uniform finite number of atoms, so a diagonal subsequence of finite lists converges). The ordered quantiles then converge in `[0,infinity]` by portmanteau. Finally `mu([0,infinity))=sum_j 1` is either an integer `k` (`L(t)->k` as `t->0`) or `infinity` (`L(t)->infinity` by monotone convergence); finite support means a last finite limit atom, and by local boundedness all later ordered levels must diverge to `+infinity` (otherwise a bounded subsequence would carry extra vague mass). This is `(P)` failing, and conversely infinite limit atoms give finite limits for every fixed `j`. QED.

### Sharp necessity of `(U)` and `(I)`
- `(V)` without `(U)`: R1 below.
- `(U)` without `(I)`: alternating `O(1)` atoms (`E_{N,1}=1` for even `N`, `2` for odd, remainder escaping) satisfy `(U)` and have two vague limits; `(CTL)` fails.
- `(I)` without `(U)`: R1 has `L_N(1)=3/2`, `L_N(2)=1/4+2^{-N}` converging at integers `1,2` (and at every integer `m>=1`, `L_N(m)->2^{-m}`), while `L_N(1/2)->infinity`.

## 2. Exact counterexamples

### R1. Vague convergence plus finite Laplace limit does not imply `(CTL)`
Let `N` be even, `mu_N=delta_{ln 2}+2^N delta_{N ln 2}`, so
\[
L_N(t)=2^{-t}+2^{N(1-t)}.
\]
For every compactly supported continuous `phi`, `mu_N(phi)=phi(ln 2)` once `N ln 2>supp(phi)`, so `mu_N->delta_{ln 2}` vaguely. The limit `delta_{ln 2}` is purely atomic of integer multiplicity, has no finite accumulation, and finite Laplace transform `2^{-t}` for all `t>0` - all hypotheses of report Theorem 2.1(1). But `L_N(1/2)=2^{-1/2}+2^{N/2}->infinity`, so `(CTL)` fails at `t=1/2`; `(U)` fails at `t=1/2`. At `t=1`, `L_N(1)=3/2`; at `t=2`, `L_N(2)->1/4`.

### R2. Boundary time `t=s` under `(B°)` at `s=1`
Let `s=1`, `delta=e^c-1` with `c=1/8192`, `E_0=ln(4/delta)`, and for `N>=1`
\[
E_{N,j}=\begin{cases}
E_0,&j=1,\\
N ln 2,&2\le j\le M_N+1,
\end{cases}
\]
a single atom at `E_0` plus `M_N=floor(alpha_N 2^N)` atoms at `E_N=N ln 2`, where
\[
alpha_N=\begin{cases}1/40000,&N\text{ even},\\1/20000,&N\text{ odd}.\end{cases}
\]
Then
\[
L_N(t)=\Bigl(\frac{\delta}{4}\Bigr)^t+M_N 2^{-Nt}.
\]
Exact rational bounds: `delta>c=1/8192` and `delta<c/(1-c)` (alternating Taylor bound for `e^c-1`), and
\[
0<M_N 2^{-N}\le \alpha_N\le \frac1{20000},\qquad
\frac{\delta}{4}+\frac1{20000}<\delta .
\]
Hence `L_N(1)<delta` for every `N`, so `X_N(1)=log(1+L_N(1))<log(1+delta)=c` strictly: `(B°)` at `s=1` holds with strict margin, uniformly in `N`. For every fixed `t>1`,
\[
0\le M_N 2^{-Nt}\le \alpha_N 2^{-(t-1)N}\longrightarrow 0,
\]
so `L_N(t)->(delta/4)^t`. But at `t=1`,
\[
L_N(1)\longrightarrow \frac{\delta}{4}+\frac{1}{40000}\quad(N\text{ even}),\qquad
\frac{\delta}{4}+\frac{1}{20000}\quad(N\text{ odd}),
\]
two distinct limits (difference `1/40000`). Thus the single-time bound at `s=1` controls `t>1` but not the boundary `t=1`; the subsequential limit at `t=1` is not a vague limit-spectrum oscillation (the vague limit is the single `delta_{E_0}` in both parities), but loss of uniform integrability of `e^{-E}` from escaping mass at infinity. Repair of report Corollary C2: `t>s`; the endpoint `s` requires an extra uniform bound at some `s-eps` or equi-integrability of `e^{-sE}`. This is consistent with report Corollary 3.2, which explicitly excludes the boundary `t=a`.

### R3. `(P)` does not imply `(CTL)_s`
For `N>=1`, take `E_{N,j}=j` for `1<=j<=N`, plus `M_N=2^{N^2}` atoms at energy `N+1`. Every fixed `j` satisfies `E_{N,j}=j` for all `N>=j`, so `E_{N,j}->j`: `(P)` holds with the infinite discrete limit `E_j=j` and `E_j->infinity`. For every `t>0`,
\[
L_N(t)\ge 2^{N^2}e^{-t(N+1)}=\exp\bigl(N^2\ln 2-t(N+1)\bigr)\longrightarrow\infty
\]
because `ln 2>1/2` (exact rational bound `e<4` gives `ln2>1/2`). Thus `(CTL)_s` fails at every `t>0`. This refutes the literal boxed formula in report section 2.2 item 4; inserting `(CTL)_s` on the left gives the true equivalence of Theorem 1.

### R4. Finite-atom separation for `(FV-LIM)` readings
Let `E_{N,1}=1` and `E_{N,j}=ln N+(j-2)` for `j>=2`. Then
\[
L_N(t)=e^{-t}+\frac{N^{-t}}{1-e^{-t}}\longrightarrow e^{-t}\qquad(\forall t>0),
\]
so `(CTL)` holds in every sector, while `E_{N,2}=ln N->infinity` means `(P)` fails. The limit Laplace transform `e^{-t}` belongs to a one-atom measure `delta_1`; it cannot equal `sum_{j>=1}e^{-tE_j}` for a sequence of finite energies with `E_j->infinity` (Laplace uniqueness, or subtract `e^{-t}` and get a zero sum of positive terms). Hence:
- if `(FV-LIM)` is read as requiring an infinite discrete limit spectrum with finite `E_j->infinity`, this family is `(CTL)` but not `(FV-LIM)`, so report Result 1(a) is false;
- if finite support padded by `E_j=+infinity` is allowed in Definition 2.1, this family is `(FV-LIM)` while `(P)` fails, so report Theorem 2.1(4) and report's `(FV-LIM)<=>(CTL)∧(P)` are false.
Both cannot hold simultaneously. Adopt the explicit pair `(FV-LIM)_tr` (all-sector trace convergence on the specified boxes; `=(CTL)` at the same boxes) and `(FV-LIM)_inf` (`(FV-LIM)_tr` plus infinite limit atoms in every sector; `=(CTL)∧(P)`). The Smith-`D` consumer uses only finitely many trace values and hence only `(FV-LIM)_tr`; statements about compact-resolvent Hamiltonians, positive gaps after vacuum subtraction, and `(P)` require `(FV-LIM)_inf`.

## 3. Floor-compatibility obstruction to exact all-`L` RG along principal boxes

**Proposition (`PROVED`).** Fix `s>0`, `L>=2`, `N_0>=1`, and `T_N=floor(Ns)`. Then
\[
T_{L^K N_0}=L^K T_{N_0}\quad\text{for all }K\ge1
\quad\Longleftrightarrow\quad N_0s\in\mathbb Z.
\]
**Proof.** Write `N_0s=m+theta` with `m=T_{N_0}\in Z` and `0<=theta<1`. Then `T_{L^K N_0}=floor(L^K m+L^K theta)=L^K m+floor(L^K theta)`. Equality to `L^K m` for all `K` is equivalent to `L^K theta<1` for all `K>=1`; since `L>=2`, this forces `theta=0`. Conversely `theta=0` gives equality for every `K`. QED.

For rational `s=p/q` in lowest terms, this says `q|N_0`; for irrational `s` no positive `N_0` works. Examples: `s=7/10`, `L=3`, `N_0=2`: `T_2=floor(1.4)=1`, `T_6=floor(4.2)=4 != 3·1`. Consequence: the exact all-`L` straight-path spectral identity `spec(T_A(L S)^L)_e=spec(T_{B_L A}(S))_e` (report/034/036/039, valid on exact rescaled tori, including even `L`) applies along a principal floor sequence only on the compatible subsequence `q|N_0` (rational `s`), and to no geometric cofinal sequence when `s` is irrational. The shifted-time continuity lemma (report Lemma 2.3) compares limits once convergence is known and does not supply exact finite-`N` block identities for incompatible boxes. Hence report/039's claim that floor adjustments are automatically controlled in the full-sequence `(CTL)_s <=> (RG-LIM)_s` equivalence is too strong as written. Repair: state `(RG-LIM)` equivalence for exact box sequences `T_{L^K m}=L^K T_m` (e.g. rational `s` with `q|m`) or add an explicit approximate-blocking/translation comparison for the other `N`; full principal-floor `(CTL)_s` needs the `(U)+(I)` or `(U)+(V)` conditions directly.

## 4. What survives, and consumer bridge

- **Survives (`PROVED`):** report Theorem 3.1 `(CTL)<=>(U)+(V)`; report analytic interpolation lemma (Montel + Blaschke proof valid; boundary `t=t_0` genuinely sharp with `L_{2m}(t)=2·10^{m(1-2t)}`, `L_{2m+1}=0`); the rank-`K` Newton tightness theorem and PTE/Thue-Morse sharpness (exact certificates in `checks.py`); the aligned-plane proof of even-`L` sectorwise block-spin equivariance on exact boxes; the 2D `Z_2`/SU(2) exact reduced-model benchmarks as reduced-model statements. The interpolation lemma plus Theorem 1 upgrades report Corollary 3.1: uniform coarse-action convergence gives `(I)` (integer-time twisted partition functions), so it yields `(CTL)` at all `t>0` if and only if the missing UV input `(U)` (equivalently a uniform fractional trace bound at a sequence `t_k downarrow 0`) is supplied; without it, only `t>1` is obtained, matching the boundary example R2.
- **Actual 4D Wilson consumer bridge:** To close principal-tuned `(CTL)_s` for Wilson it is necessary and sufficient to prove (i) integer-time trace convergence `(I)` - e.g. uniform convergence of exact coarse actions giving twisted partition functions - and (ii) uniform exponential tightness `(U)` at small `t` (the UV multiplicity input). `(P)` is a separate infinite-atom condition, not part of `(CTL)`; `(B°)`/`(B_tun)` are strictly weaker single-time conditions and cannot supply the boundary `t=s` or small-`t` control (R2, R3). No actual Wilson estimate for (i) or (ii) is supplied here; `(CTL)_s`, `(P)`, `(FV-LIM)`, `(B_tun)`, and Smith `E` remain `OPEN` for actual 4D SU(2) Wilson.

## 5. Reproducibility

`checks.py` is pure Python 3 stdlib, deterministic, reads no files; `checks.log` records `3015 PASS / 0 FAIL`. It covers exact rational `delta` bounds; the R1-R4 counterexample tables and exact floor inequalities; floor lemma enumeration over rational `s`, `L=2..5`, `N_0<=17`; PTE(4,3) and Thue-Morse exact rational traces and Newton reconstruction; and classification sanity tables. No external unlicensed material is copied; no external input is used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
