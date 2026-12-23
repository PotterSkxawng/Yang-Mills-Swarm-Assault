# report - E2 Exploit-Bridge, Opening 37: R11 Bessel recurrence and intermediate-law invariants

**Slot:** report · **Opening 37** · **Role:** E2 Exploit-Bridge
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.
**Artifacts:** `checks.py` → `checks.log` (**64 PASS / 0 FAIL**, pure Python stdlib; exact `Fraction` arithmetic unless marked float/NUMERICAL); `explore.py`, `scan.py`, `scan2.py`, `oddk.py`, `asym.py` (exploration scripts).

---

## 0. Verdict at a glance

1. **Unconditional Wilson-curve rigidity is FALSE (`COUNTEREXAMPLE`, `PROVED`).** The positive central single-plaquette laws
   \[
   \mu_c=\tfrac{1+c}{2}\,\delta_{e}+\tfrac{1-c}{2}\,\delta_{-e}\qquad(c\in[-1,1])
   \]
   have `r_{2k}=1`, `r_{2k+1}=c` and satisfy `W_n(r)=0` for **all** `n≥1`; for `|c|<1` they are not Wilson (they violate the Wilson Turán inequality `r_1^2>r_0r_2`). An even larger exact family with first zero at `r_3=0` exists (Theorem 3 below; `PROVED`/`COUNTEREXAMPLE`). Hence `W_n=0 ∀n` does **not** characterize the Wilson curve among positive single-plaquette laws.
2. **Conditional rigidity is TRUE (`PROVED`).** If `r_n≠0` for all `n≥1` and `W_n(r)=0 ∀n`, then either `r_n=I_{n+1}(β)/I_1(β)` for some real `β≠0` (Wilson curve, `β<0` being its reflection) or `r_n=1` (even), `c` (odd) is the atomic family `μ_c`. In particular every **strictly positive-density** solution with nonvanishing moments is Wilson. Proof uses the exact discrete-derivative identity `W_n=(n+1)(n+2) r_n r_{n+1}(a_{n+1}-a_n)`, `a_n=(r_{n-1}-r_{n+1})/((n+1)r_n)`, plus the super-exponential growth of the second Bessel solution `(-1)^n K_{n+1}(β)`.
3. **Full zero-pattern classification (`PROVED` for the single-gap/alternating-tail class).** `r_1=0` gives only Haar or `μ_0`; an even first zero `k≥2` is impossible for a positive measure; odd first zeros `k=3,5,7,...` produce explicit positive non-Wilson families with `W_n=0 ∀n`. For `k=3` the family is completely explicit: `r_1=3α/(1+6α²)`, `r_2=b=1/(1+6α²)`, `r_3=0`, `r_{2j}=b (j≥1)`, `r_{2j+1}=0 (j≥1)`, positive iff `|α|≥2` (`b≤1/25`), with exact measure
   \[
   \mu=b\,\mu_0+\big[(1-b)+4r_1 x\big]\,d\nu_{\rm Haar}(x).
   \]
   Multiple-zero (non-alternating tail) patterns remain `OPEN`.
4. **Finite truncations always have non-Wilson solutions (`PROVED`, `PROVED-CONDITIONAL`).** For every `N≥1`, `β>0` and every `0<ε<e^{-β}/(N+4)`, the smooth strictly positive-density law
   \[
   d\mu_\varepsilon(x)\propto \big(e^{βx}+\varepsilon U_{N+3}(x)\big)\,d\nu_{\rm Haar}(x)
   \]
   satisfies `W_1=...=W_N=0` **exactly** and `W_{N+1}=-(N+2)r_{N+1}\,\delta\neq0` with `δ=ε/((N+4)c_0)`, `c_0=2I_1(β)/β`. Exact formal-series check through `β^{14}` for `N=1..4`; numeric check at `β=1`. Thus the infinite system is genuinely needed and no finite character-moment closure pins the Wilson curve.
5. **Blocking action (`PROVED` identity + exact germs/asymptotics; `NUMERICAL` global sign).** For the `m`-fold convolution power `s_n=r_n^m` (`m≥2`; 2D `b=2` blocking is `m=4`),
   \[
   a_n(s)=a_n(r)\,\Phi_n^{(m)},\qquad \Phi_n^{(m)}=\frac{r_{n-1}^m-r_{n+1}^m}{(r_{n-1}-r_{n+1})\,r_n^{m-1}}
   =\frac{\sum_{j=0}^{m-1}r_{n-1}^{m-1-j}r_{n+1}^{j}}{r_n^{m-1}},
   \]
   so `W_n(r^m)=(n+1)(n+2)s_n s_{n+1}(a_{n+1}(s)-a_n(s))`. At leading order for Wilson `r`:
   \[
   \tfrac12 W_1(r^m)=\Big(\frac{1}{16^m}-\frac{3}{2\cdot24^m}\Big)β^{2m}+O(β^{2m+2})>0\quad\forall m\ge2,
   \]
   with `m=4`: `W_1(r^4)/2 = 19/1769472 β^8 - 7/1769472 β^{10} + 373/424673280 β^{12} - ...` (matches report; see normalization erratum §1.3) and large-`β` series `300/β^3 - 6660/β^4 + ...`. Numerically `W_1(r^4)/2>0` on `β∈[0.05,1000]`. Exact 4D one-step blocking shares the leading `19/27 r_1^2` coefficient through the `χ_2` mismatch `8/27` (earlier working reports), so it also leaves the Wilson curve at first rung.
6. **Bridge / route-map consequence.** The transferable lemmas are L1 (discrete-derivative identity), L2 (conditional rigidity), L3 (finite-truncation linear-response & positivity budget), L4 (blocking transform). They **retire** the hope that `W_n=0 ∀n` alone gives a Wilson/pinning classification (R11 card (a) is refuted unconditionally; only the nonvanishing-moment conditional form survives), while keeping `W_n` as an exact, cheap non-Wilson diagnostic and giving R3/R4/Opening 17 an explicit all-`N` non-rigidity statement. No actual 4D SU(2) Wilson estimate is proved; `(H2)`, `E` and the mass gap remain `OPEN`.

---

## 1. Setup, conventions and exact identities

### 1.1 Character ratios and positivity
On SU(2), `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(x)`, `x=cosθ∈[-1,1]`, `d_n=n+1`. A positive central single-plaquette probability law `dμ` has Haar moments `m_n:=∫U_n(x)dμ(x)≥` satisfying the truncated moment positivity (Gram matrices `G_{mn}=∫U_mU_n dμ` PSD for all `M`), and ratios
\[
r_n := \frac{m_n}{n+1},\qquad r_0=1,\qquad |r_n|\le 1.
\]
Conversely a finite/infinite sequence `(r_n)` with all `G_M` PSD defines a positive probability measure on `[-1,1]` (equivalently a positive central class-function single-plaquette law on SU(2)). For the Wilson weight `e^{βx}=Σ_{n≥0}(n+1)c_nχ_n` one has `c_n=2I_{n+1}(β)/β`, `r_n=I_{n+1}(β)/I_1(β)` (`β∈R`; `β>0` is the standard Wilson curve, `β<0` its reflection `r_n→(-1)^n r_n(|β|)`).

### 1.2 `W_n` and the discrete-derivative identity (`PROVED`)
Following report eq. (2.2):
\[
W_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}).
\]
Whenever `r_n r_{n+1}≠0`, put
\[
q_n:=\frac{r_{n-1}-r_{n+1}}{r_n},\qquad a_n:=\frac{q_n}{n+1}.
\]
Then exactly (`checks.py` C1, 30 random rational sequences, `n=1..9`):
\[
\boxed{\;W_n(r)=(n+1)(n+2)\,r_n r_{n+1}\,(a_{n+1}-a_n)\;}
\tag{1.1}
\]
Thus `W_n=0` is precisely constancy of `a_n` across `(n,n+1)`; `W_n` is the exact obstruction to a constant two-step ratio. Wilson satisfies the Bessel recurrence `r_{n-1}-r_{n+1}=(2(n+1)/β)r_n`, i.e. `a_n=2/β` constant, hence `W_n=0 ∀n` (`checks.py` C2: exact through `β^{18}` for `n=1..5`).

### 1.3 Normalization erratum to report (`PROVED` trivial)
report writes `W_1(r)=r_1(r_1-r_3)-\frac32 r_2(1-r_2)` immediately after eq. (2.2). Eq. (2.2) at `n=1` is twice that expression. In our convention `W_1=2r_1(r_1-r_3)-3r_2(1-r_2)`; the published germ `19/1769472 β^8-7/1769472 β^{10}+373/424673280 β^{12}-…` belongs to `W_1/2`; the leading coefficient of `W_1` is `19/884736`. All report conclusions are unchanged (`checks.py` C3 confirms both).

---

## 2. Rigidity: refutation and conditional theorem

### 2.1 `PROVED` (conditional rigidity; no zero moments)
**Theorem 1.** Let `(r_n)_{n≥0}` be bounded real with `r_0=1`, `r_n≠0` for all `n≥1`, and `W_n(r)=0` for all `n≥1`. Then either
(i) `r_n=I_{n+1}(β)/I_1(β)` for some `β∈R\{0}` (Wilson); or
(ii) `a_n=0`, in which case `r_{2k}=1`, `r_{2k+1}=r_1=:c≠0` (the atomic family `μ_c`, positive iff `|c|≤1`).

*Proof.* By (1.1), `a_n=a` constant. If `a=0`, `r_{n+1}=r_{n-1}` gives (ii). If `β:=2/a≠0`, the recurrence `r_{n-1}-r_{n+1}=(2(n+1)/β)r_n` holds for all `n≥1`. Its real solution space is spanned by `I_{n+1}(β)` and `(-1)^nK_{n+1}(β)` (for `β<0`, `I_{n+1}(β)=(-1)^{n+1}I_{n+1}(|β|)` and the decaying branch is `(-1)^nI_{n+1}(|β|)`; the other is `K_{n+1}(|β|)`). Since `K_{n+1}(x)≥c_x (n!)(2/x)^{n+1}` grows super-exponentially while `I_{n+1}(x)` decays, boundedness forces the `K`-coefficient to vanish. `r_0=1` then gives (i). ∎

In particular, if `dμ=ρ\,dν` has strictly positive density `ρ>0` on `(-1,1)` (all sufficiently small smooth perturbations of Wilson), `r_n` could still vanish accidentally; but if `r_n≠0 ∀n` it must be Wilson. Non-Wilson `W_n=0` laws therefore require either atoms or zero moments.

### 2.2 `COUNTEREXAMPLE` (unconditional rigidity is false)
**Theorem 2 (`PROVED`).** For every `c∈[-1,1]`, `μ_c=((1+c)/2)δ_e+((1-c)/2)δ_{-e}` is a positive central probability law on SU(2), with `r_{2k}=1`, `r_{2k+1}=c` for all `k≥0`, and `W_n(r)=0` for all `n≥1`. For `|c|<1` it is not Wilson: Wilson satisfies `r_1^2>r_0r_2` (Turán `I_2^2>I_1I_3`), whereas `μ_c` has `r_1^2=c^2<1=r_0r_2`. `c=±1` are the `β→±∞` Wilson limits `δ_{±e}`.
*Check:* `checks.py` C5 (exact `W_n=0` for `n=1..160` at `c=0,1/3,-2/5,7/11,±1`; U-moments match; Turán violation). At `c=0`, `μ_0=(δ_e+δ_{-e})/2` has `r_{even}=1`, `r_{odd}=0`. Since `q_n=0` for all `n`, these are the `β=∞` degenerate constant-`a=0` branch.

### 2.3 Zero patterns: classification (`PROVED` single-gap/alternating-tail; `OPEN` multiple-gap)
Let `k≥1` be the first index with `r_k=0` (`r_1≠0` case).

- **`k=1`:** `r_1=0` gives `W_1=-\frac32r_2(1-r_2)=0`, so `r_2∈{0,1}`. If `r_2=0`, induction on `W_k` gives all `r_n=0` (Haar). If `r_2=1`, `m_2=3r_2=3` forces support on `x=±1`; `r_1=0` forces equal weights, giving `μ_0`.
- **`k=2`:** impossible for a positive measure. Candidate has `r_2=0, r_3=r_1=c`, alternating tail; `G_{0,n}=(n+1)c`, `G_{nn}=1` for all odd `n`, so Cauchy-Schwarz `(n+1)^2c^2≤1 ∀n` forces `c=0` (Haar).
- **even `k≥4`:** impossible for a positive measure; for odd `n→∞`, `r_n→r_{k-1}` (alternating tail) while `r_{even}≥k=0`, so `G_{0,n}=(n+1)r_{k-1}` grows linearly and `G_{nn}=1+3r_2+…+(k-1)r_{k-2}` is `n`-independent; Cauchy-Schwarz fails unless `r_{k-1}=0`, contradicting minimality. `checks.py` C7 verifies the exact violation for the `k=4, α=5` candidate at `n=3059` (`G_{0n}=102/101`, `G_{nn}=103/101`).
- **odd `k≥3`:** explicit families exist. For `k=3` (`PROVED` exact, verified C6):
  \[
  r_1=\frac{3α}{1+6α^2},\quad b:=r_2=\frac{1}{1+6α^2},\quad r_3=0,\quad r_{2j}=b\;(j\ge1),\quad r_{2j+1}=0\;(j\ge1),\quad α\in R\setminus\{0\}.
  \]
  Then `W_n=0` algebraically for all `n≥1`; positivity is equivalent to the density `(1-b)+4r_1x≥0` on `[-1,1]`, i.e. `|α|≥2` (`b≤1/25`). The measure is
  \[
  \mu=b\,(\delta_e+\delta_{-e})/2+\big[(1-b)+4r_1 x\big]\nu_{\rm Haar}.
  \]
  At `|α|=2`: `b=1/25`, `r_1=±6/25`, density `(24/25)(1±x)≥0`; for `|α|<2`, density at `x=-1` is negative and the Gram matrix has a negative leading minor (e.g. `α=3/2`: `M=8`). All `|α|≥2` are non-Wilson (`r_3=0`, `r_2=b≠1`) and not `μ_c`.
  For every odd `k≥3`, the same construction (pre-zero = `I/K` combination with `x_k=0`, alternating zero tail) gives a positive non-Wilson measure for all sufficiently small `|β|=2/|α|`: the residual density tends uniformly to `1` and `b=r_{k-1}→0` (`PROOF SKETCH WITH GAPS` for full uniformity; explicit `k=5, α=3/2,2,…` and `k=7,9, α=1,2,…` checked numerically in `oddk.py`, empty negative density). Multiple-zero non-alternating tails were not searched and remain `OPEN`.

**Consequence (`PROVED`).** The R11 target "does `W_n=0 ∀n` force Wilson?" is answered **no**; the correct theorem is Theorem 1 (conditional on nonvanishing moments). Any use of `W_n` as a Wilson/pinning certificate must additionally rule out atoms, zero moments and the odd-`k` towers.

---

## 3. Finite truncation non-Wilson solutions (`PROVED`)

**Theorem 3 (smooth full-support finite-truncation solutions).** Fix `N≥1`, `β>0`. Let `dν` be Haar on `[-1,1]` (`U`-orthonormal: `∫U_mU_n dν=δ_{mn}`) and
\[
\rho_\varepsilon(x)=e^{βx}+\varepsilon U_{N+3}(x),\qquad d\mu_\varepsilon=\rho_\varepsilon\,d\nu/c_0,\quad c_0=2I_1(β)/β.
\]
If `0<|ε|<e^{-β}/(N+4)`, then `ρ_\varepsilon>0` on `[-1,1]` (`e^{βx}≥e^{-β}`, `|U_{N+3}(x)|≤N+4`), so `μ_ε` is a strictly positive-density probability law. Its ratios are
\[
r_n^\varepsilon=r_n^{W}+\delta\,\mathbf 1_{n=N+3},\qquad \delta=\frac{\varepsilon}{(N+4)c_0}.
\]
Since `W_n` depends only on `r_{n-1},…,r_{n+2}`, one has `W_n(r^\varepsilon)=W_n(r^W)=0` for all `1≤n≤N`, while
\[
W_{N+1}(r^\varepsilon)=W_{N+1}(r^W)-(N+2)r_{N+1}\delta=-(N+2)\frac{I_{N+2}(β)}{I_1(β)}\,\delta\neq0.
\]
Exact formal-series verification for `N=1..4` (shift `r_{N+3}` by `δ=1`; `W_{N+1}` shift equals `-(N+2)r_{N+1}` as a series through `β^{14}`) and numeric `β=1, ε=10^{-4}` table are in `checks.py` C8 (`max_{n≤N}|W_n|≈1.4×10^{-17}`, `W_{N+1}∈[-2.1×10^{-6},-2.6×10^{-9}]`, density min `>0.36`). Together with `μ_c` and the `k=3` family (which solve all `n`), every finite truncation `W_1=…=W_N=0` admits non-Wilson smooth positive solutions **and** non-Wilson atomic/mixed solutions. Hence the exact all-`n` system is needed; finite-moment/Wilson-curve closure hypotheses cannot be relaxed to finitely many `W_n`.

---

## 4. Blocking action on `W_n`

### 4.1 Exact transform (`PROVED`)
For the `m`-fold central convolution power `s_n=r_n^m` (`r_n≠0`, `m≥1`), inserting (1.1) gives
\[
a_n(s)=a_n(r)\,\Phi_n^{(m)},\qquad
\Phi_n^{(m)}=\frac{r_{n-1}^m-r_{n+1}^m}{(r_{n-1}-r_{n+1})\,r_n^{m-1}}
=\frac{\sum_{j=0}^{m-1}r_{n-1}^{m-1-j}r_{n+1}^{j}}{r_n^{m-1}},
\]
\[
W_n(r^m)=(n+1)(n+2)\,r_n^m r_{n+1}^m\Big(a_{n+1}(r)\Phi_{n+1}^{(m)}-a_n(r)\Phi_n^{(m)}\Big).
\tag{4.1}
\]
In 2D, `b=2` block blocking gives the 4-fold central convolution `r_n↦r_n^4` (`m=4`), positivity-preserving at every rung (report §3.1). Formula (4.1) shows the Wilson curve (`a_n=2/β`) is **not** preserved: the multiplier `Φ_n^{(m)}` is `n`-dependent.

### 4.2 Exact germs, asymptotic and sign (`PROVED` germs/asymptotic; `NUMERICAL` global sign)
For Wilson `r`, expand `r_n=I_{n+1}/I_1`. Then (`checks.py` C3):
- For every integer `m≥2`, the first nonzero term is
  \[
  \tfrac12 W_1(r^m)=\Big(\frac{1}{16^m}-\frac{3}{2\cdot 24^m}\Big)β^{2m}+O(β^{2m+2}),\qquad
  W_1(r^m)=\Big(\frac{2}{16^m}-\frac{3}{24^m}\Big)β^{2m}+O(β^{2m+2}).
  \]
  The coefficient is `>0` for all `m≥2` (`2(3/2)^m>3`), and equals `0` exactly at `m=1` (Wilson). Values: `m=2: 1/384`, `m=3: 5/18432`, `m=4: 19/884736` (`W_1` convention; `19/1769472` for `W_1/2`).
- `m=4` exact series:
  `W_1(r^4)/2 = 19/1769472 β^8 - 7/1769472 β^{10} + 373/424673280 β^{12} - 155/1019215872 β^{14} + 37161251/1643791358361600 β^{16}+…`
  (first four terms match report).
- Large-`β` asymptotic from the exact `1/β` series (`asym.py`, `checks.py` C4):
  `W_1(r^4)/2 = 300/β^3 - 6660/β^4 + 144165/(2β^5) - 503580/β^6 + …`.
  The leading `β^{-2}` term cancels identically; the first nonzero term is positive `300/β^3` (at `β=1000`, numeric `2.934×10^{-7}` vs `3.000×10^{-7}`, ratio `0.978`).
- Numerical table `β=0.05…1000`: `W_1(r^4)/2>0` everywhere sampled (`min` positive; values `4.19×10^{-16}` at `0.05`, `7.53×10^{-6}` at `1`, `3.09×10^{-2}` at `10`, `2.93×10^{-7}` at `1000`). Global positivity for all `β>0` is `NUMERICAL` (formal germ and large-`β` signs are `PROVED`); a short analytic proof is `OPEN`.

### 4.3 Exact 4D one-step blocking (`QUOTE` earlier working reports + `PROVED` leading algebra)
The exact 4D blocked single-plaquette marginal is non-Wilson with `χ_2` mismatch ratio `8/27` and `χ_3` ratio `1/27` at matched `r_1`, identical to the 2D rung-1 `r^4` law (report §2.2; report). Inserting `r_2=(16/81)r_1^2` into `W_1/2=r_1^2-r_1r_3-\frac32r_2+\frac32r_2^2` gives
\[
\tfrac12 W_1(\text{4D blocked})=\big(1-\tfrac{16}{27}\big)r_1^2+\dots=\tfrac{19}{27}r_1^2+\dots>0,
\]
the same universal leading coefficient `19/27` as `r^4` (`r_1^{(1)}=r_1^4`). Higher-order 4D differences (single-plaquette vs pair couplings, area-10 count `96` vs `36`, corrected series) are `QUOTE` earlier working reports and not re-derived here.

U(1) Wilson satisfies the analogous Bessel recurrence; U(1) Villain `r_n=e^{-n^2/(2β)}` and cyclic `Z_q` heat-kernel laws violate it (table in report §2.3, `QUOTE`/`NUMERICAL` there; not re-run here).

---

## 5. Bridge to adjacent openings / consumer chains

**Transferable lemmas.**
- **L1 (discrete-derivative identity, `PROVED`):** `W_n=(n+1)(n+2)r_nr_{n+1}(a_{n+1}-a_n)`. Any proof needing "`W_n` small/zero ⇒ Wilson-like" must control `a_n` constancy AND exclude the zero/atomic branches.
- **L2 (conditional rigidity, `PROVED`):** nonvanishing moments + `W_n=0 ∀n` ⇒ Wilson `β∈R` or `μ_c`; smooth strictly positive-density solutions with `r_n≠0` are Wilson. This is a sharp statement for opening 17's intermediate-law classification: blocked laws can be non-Wilson while satisfying any finite set of `W_n=0` (L3), so `W_n` alone cannot distinguish Wilson from blocked laws unless all orders plus a nonvanishing-moment hypothesis are available.
- **L3 (finite truncation non-rigidity, `PROVED`):** explicit density perturbation `e^{βx}+εU_{N+3}(x)` with positivity budget `|ε|<e^{-β}/(N+4)` and exact response `W_{N+1}\mapsto W_{N+1}-(N+2)r_{N+1}ε/((N+4)c_0)`. This supplies **R3** (all-order multi-plaquette/character closure impossibility) with an exact statement: no finite character-moment closure forces Wilson; the first unfixed equation is `W_{N+1}`, controlled linearly by the first unfixed moment `r_{N+3}`. It also gives **R4** a concrete sensitivity: truncation error in character `N+3` enters `W_{N+1}` with coefficient `-(N+2)I_{N+2}(β)/I_1(β)`.
- **L4 (blocking transform, `PROVED` identity + germs):** `a_n(r^m)=a_n(r)\Phi_n^{(m)}`; `W_1(r^m)` starts positive `[1/16^m-3/(2·24^m)]β^{2m}` for every `m≥2`; `m=4` exact series/asymptotic above. Gives **Opening 17/12** a closed invariant diagnostic at rung 1 and explains why the exact 4D blocked law and 2D character toy share `19/27 r_1^2`; tells **Opening 12/17** the `W_n` route cannot provide an all-`f` `(H2)` estimate for intermediate laws by itself.

**What downstream target moves / does not move.** R11 was a P1 route-map item ("`W_n=0 ∀n ⇒ Wilson`"). Its unconditional form is now closed (`COUNTEREXAMPLE`), its correct conditional form is `PROVED`, finite truncations are explicitly non-rigid, and the blocking action is exactly classified. This *removes* a false Wilson-certification route; actual 4D SU(2) Wilson `(H2)_diag` / `E` / mass gap remain `OPEN` and no constant in the mass-gap route/II budgets changes. The useful residue is the exact diagnostic `W_n` (series/germ tests `19/1769472`, `8/27`, `1/27`) and the perturbation lemma L3.

---

## 6. External comparison (verified report snapshot, 2026-12-23 04:20Z)

- **Status:** Clay Yang-Mills remains "Unsolved" (`FACT`, report §0/§1). an external public claim October package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files, 9,508 blobs) proves Wightman QFT from Wilson lattice for every simple compact G, **no unique infinite-volume limit, no mass gap** (`FACT`/`QUOTE`, report §0/§3.1). Shoal issues #8/#11 closed; no gap proof (`FACT`, report §0/§1). Alpöge-Sussman SU(2) subsequential one-observable construction (no licence, cite only, do not copy) still existence only (`FACT`, report §0). None of this bears on single-plaquette `W_n`.
- **3D / adjacent results are dimension- and observable-specific:** Francescato 3D SU(2) Wilson at all couplings (`Hexagon 2612.00919v3`, `2612.03348v2`, CC-BY-4.0; transfer gap, unique dyadic limit, area law for `0<β≤1.80`, AI-generated/unrefereed) is about the full 3D transfer matrix, not the single-plaquette law. **The bare single-plaquette marginal of 3D SU(2) Wilson is the same Bessel curve `r_n=I_{n+1}/I_1`, so `W_n=0 ∀n` holds identically in 3D and 4D at bare coupling; `W_n` is dimension-blind and cannot distinguish 3D from 4D nor import Francescato's transfer gap into 4D.** Misumi arXiv:2612.00849 (SU(2) on R²×T² with 't Hooft flux, fixed compact N, weak coupling) and Shen arXiv:2611.39042 (anisotropic semi-strong couplings), Nissim arXiv:2510.22788 (U(N) 't Hooft large-N), Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all couplings) likewise concern different dimensions/observables; none gives a `W_n` invariant or a 4D Wilson estimate. rStation (#2/#4/#10/#11/#20, AI-generated, no explicit licence, cite only), arhancanli conditional reduction (no licence; threshold `0.058`; "mass gap NOT proved"), Smith, One Cube/v4, da Silva etc. are `CLAIMED`/unrefereed or conditional with open seeds (report §4); no input to R11.
- **Credit lines:** Shoal <https://shoal.club/shoal/yang-mills-mass-gap> issues #8/#11; an external public claim package pin `319ecd5…` (Apache-2.0); Alpöge-Sussman GitHub (no licence, cite only); Goldstein-Guevara 3D abelian Higgs `marikgoldstein/qed3-mass-gap` (Apache-2.0; not pure YM, no bearing on R11); Francescato Hexagon items (CC-BY-4.0); Misumi arXiv:2612.00849; Shen arXiv:2611.39042; Piazza-Shen arXiv:2610.35286; Nissim arXiv:2510.22788; rStation URLs; internal sources report, report, report, report, report, report.

---

## 7. Exact checks, logs, reproducibility

All in `the working archive`, pure Python stdlib:
- `checks.py` → `checks.log`: **64 PASS / 0 FAIL**. Sections C1 identity; C2 Wilson exact series through `β^18`; C3 blocking `r^m` leading coefficients/germs `m=2..6` and `m=4` report match; C4 numeric Wilson/continued fraction + `W_1(r^4)/2` positivity table + exact `1/β` asymptotic `300/β^3-6660/β^4+…` + Turán; C5 `μ_c` exact `W_n=0`/Turán/U-moments; C6 `k=3` exact family and positivity/failure certificates; C7 even `k=4` exact Cauchy-Schwarz violation; C8 finite-`N` smooth perturbation exact series and numeric table.
- `explore.py` (early exploratory series/counterexamples), `scan.py`/`scan2.py` (zero-case scans/Jacobi eigenvalues), `oddk.py` (odd-`k` density scans `k=5,7,9`), `asym.py` (asymptotic `1/β` series).
- Run: `cd the working archive && python3 checks.py` (regenerates `checks.log`, ~few seconds).

---

## 8. OPEN / blockers

1. `OPEN`: global positivity of `W_1(r^4)` for every `β>0` (proved germ `19/1769472 β^8>0`, asymptotic `300/β^3>0`, `NUMERICAL` on `[0.05,1000]`; no global analytic proof attempted).
2. `OPEN`: classification of bounded positive `W_n=0` solutions with a **non-alternating multiple-zero tail**; all explicit families here have first zero followed by an alternating zero/constant tail (`k=1,3,5,…`; even `k` ruled out).
3. `OPEN` (by design, not addressed here): whether any all-`f` intermediate-law `(H2)` estimate or actual 4D SU(2) Wilson gap proof can be extracted from `W_n`-type single-plaquette invariants; L2/L3 show finite-order `W_n` constraints cannot pin Wilson, so this route is retired rather than advanced.
4. No blocker for the reported finite/exact results; public submission prepared only through `the release process/submit_public.py` (never editing `the public repository`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
