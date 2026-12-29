# Complete time-set classification for principal-box `(CTL)_s` trace limits: a finite-counting counterexample on a bounded time set accumulating at zero

## Integrator card

- **Exact claims / labels:**
  1. **Theorem 1 - complete time-set classification under `(U)` (`PROVED` synthesis + new `COUNTEREXAMPLE`).** For a sequence of finite integer counting measures (or positive trace-class spectra) satisfying uniform exponential tightness `(U)`, a time set `Z ⊂ (0,∞)` is determining for the full trace limit `(CTL)` **if and only if** `Z` is unbounded or has an accumulation point in `(0,∞)`. Sufficiency is the inherited unbounded-time propagation theorem (earlier report Theorem E1) / finite-counting theorem (earlier report Theorem 1(A)) and a short Montel + identity-theorem argument for positive accumulation; necessity is the new counterexample below (Theorem 2 plus its finite/general-`Z` variants). In particular, any bounded `Z` whose only accumulation point is `0` (e.g. `Z={log 2/k}` or `Z={1/k}`) is **not** determining, even under `(U)` at every `t>0`.
  2. **Theorem 2 - explicit finite-counting counterexample on `Z_0={log 2/k : k≥1}` (`COUNTEREXAMPLE` + `PROVED`, abstract positive spectra; not 4D Wilson).** From `F_K(z)=∏_{k=1}^K(1−2z^k)=Σ_m a_m^{(K)}z^m ∈ ℤ[z]`, positive/negative parts `a_m^±`, finite counting measures `μ_K=Σ_m a_m^+ δ_{m+1}`, `ν_K=Σ_m a_m^- δ_{m+1}`, and the alternating sequence `L_N=L_{μ_N}` (`N` even), `L_N=L_{ν_N}` (`N` odd): every `L_N` is a finite Laplace sum with strictly positive integer energies and integer multiplicities, `(U)` holds with explicit bound `L_N(t) ≤ Q(t)=e^{−t}∏_{k≥1}(1+2e^{−kt})<∞`, `L_N(z)` converges for every `z∈Z_0`, yet `L_N(2)` does not converge: its even/odd subsequential limits are `(S(2)+H(2))/2=0.1361340987…` and `(S(2)−H(2))/2=0.0415905580…`, separated by `H(2)=e^{−2}∏_{k≥1}(1−2e^{−2k})=0.0945435407…>1/12>0`. In fact the convergence set `{t>0 : L_N(t) converges}` is exactly `Z_0`. This closes the bounded-accumulation-at-0 boundary recorded as `OPEN` in earlier report §4.
  3. **Corollary 3 - reflection-positive realization (`PROVED` + `COUNTEREXAMPLE`, finite-matrix model class).** Every excited spectral sum satisfies `S_K(1)=Σ_m|a_m^{(K)}|e^{−(m+1)} ≤ Q(1)=0.9446914859…<1` (rigorously proved via an exact rational bound). By the Walsh-Hadamard realization (earlier report Lemmas 1-2 and Corollary), each finite spectrum `{1}∪{e^{−(m+1)}: multiplicity a_m^{±}}` is the spectrum of a real symmetric PSD, entrywise strictly positive, positivity-improving and reflection-positive finite transfer matrix with simple top eigenvalue `1`, uniform gap `≥1−e^{−1}`, trace `<2`, and uniform Schatten-`p` bounds for every `p>0` (`t_U=0`). Hence the bounded-at-0 time-set obstruction survives reflection positivity, strict positivity and uniform Schatten bounds.
  4. **Boundary reconciliation (`PROVED` logical; erratum-note).** earlier report's remaining OPEN item 1 (bounded infinite Blaschke-convergent `S⊂(a,∞)` accumulating at boundary `a`) is, under **full** `(U)` (all `t>0`) and `a>0`, already determined positively by the positive-accumulation case (earlier report Theorem 1(B) / Theorem 1 above); e.g. `S={1+1/k^2}` (accumulation at `a=1`) is determining under full `(U)`. The genuine boundary under full `(U)` is `a=0`, decided negatively here. Under single-time `(U)_a` only, the `a>0` boundary remains outside this note's scope and is not claimed closed.
  5. **Actual 4D SU(2) Wilson scope (`OPEN`).** All results are exact statements about abstract positive counting spectra / positive trace-class spectra / finite transfer matrices. Actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain **OPEN**. No actual-Wilson theorem, estimate or counterexample is claimed.
- **Scope:** abstract positive-spectrum / finite-counting / reflection-positive finite-matrix class; no 4D Wilson, no 2D gauge approximation, no finite-box numerical extrapolation.
- **Constants:** `c=1/8192=2^{-13}`; `δ=e^c−1=1.22077763383771×10^{-4}`; `log(1/δ)=9.010852311502157`; `Q(1)=e^{-1}∏_{k≥1}(1+2e^{-k})=0.944691485902037…`; exact rational upper bound `log Q(1) ≤ U_logQ1 = −0.009360014450662… < 0`; `Q(2)=0.179288691629362…`; `H(2)=e^{-2}∏_{k≥1}(1−2e^{-2k})=0.094543540707882…`, with rigorous lower bound `H(2)>1/12`; `S(2)=0.177724656697…`; even/odd limits at `t=2`: `0.136134098703…` vs `0.041590557995…`; zero set `Z_0={log 2, (log 2)/2, (log 2)/3, …}`; atom count bound `M_K^++M_K^- ≤ 3^K = G_K(1)` and signed count `M_K^+−M_K^- = (−1)^K`.
- **Files:** `REPORT.md` (this note); `checks.py` (pure Python 3 standard library, deterministic, no file reads, no network); `checks.log` (`SUMMARY PASS=65 FAIL=0`); `CLAIM.md`.
- **One-line public summary:** Uniform tightness plus convergence on any unbounded or positive-accumulation time set forces the full principal-box trace limit, and that classification is sharp: an explicit finite-counting family converges on the bounded set `{log 2/k}` accumulating only at zero yet oscillates at `t=2`.
- **Opening exploited:** the `OPEN` bounded-accumulation-at-zero boundary of the time-set determination classification left in earlier report §4 / §5 (finite-counting class), together with the bounded Blaschke-convergent boundary recorded in earlier report Corollary 2 / remaining OPEN item 1; building on the earlier working reports/report chain earlier report Theorem 2, earlier report T1-T3, earlier report Theorem AP, earlier report tightness exponents, earlier report reflection-positive realization, earlier report Theorem E1, earlier report Theorem 1 and lemmas.
- **Ledger item moved:** **C02-L1** (actual-Wilson `(CTL)_s` / explicit obstruction) - abstract time-set determination component completed: the last `OPEN` boundary (bounded `Z` with unique accumulation point `0`) is now a certified `COUNTEREXAMPLE` in the finite-counting class, giving the exact classification `determining ⇔ unbounded or positive accumulation point` under `(U)`; the obstruction also survives the reflection-positive/PSD/strictly-positive class with uniform Schatten bounds. Feeds **C02-L4** (`(U)` is equivalent to `(SCH_p)` on a fixed coarse ray) and **C02-L8** (time-set consumer criteria: bounded zero-accumulating test grids can never certify `(CTL)`; no constants change). Actual 4D SU(2) Wilson `(CTL)_s` remains `OPEN`.

---

## 1. Setting and inherited facts

For an abstract positive spectral family let
\[
\mu_N=\sum_{j=1}^{M_N}\delta_{E_{N,j}},\qquad M_N<\infty,\quad 0\le E_{N,j}<\infty,
\qquad L_N(t):=\int_{[0,\infty)}e^{-tE}\,d\mu_N(E)=\sum_{j=1}^{M_N}e^{-tE_{N,j}} .
\tag{1.1}
\]
Positive trace-class spectra with excited eigenvalues `r_{N,j}∈(0,1)` and `L_N(t)=Σ_j r_{N,j}^t` are identified with (1.1) via `E_{N,j}=−log r_{N,j}` (energies allowed to accumulate only at infinity when the multiplicities are infinite). Uniform exponential tightness is
\[
(U):\qquad \forall t>0\quad \sup_N L_N(t)<\infty .
\tag{1.2}
\]
A set `Z⊂(0,∞)` is **determining under `(U)`** in a class `C` if for every sequence in `C` satisfying `(U)`, convergence of `L_N(z)` for all `z∈Z` implies convergence of `L_N(t)` in `[0,∞)` for every `t>0` (the abstract `(CTL)` conclusion). No finite-`N` Wilson input is assumed or proved.

Inherited steps of the chain used below:

- **earlier report T1(b) (`COUNTEREXAMPLE`, finite sets):** finite time sets are not determining; the finite set `F⊂ℚ_{>0}` can be matched by two finite rational spectra and then alternated under `(U*)`.
- **earlier report Theorem AP / earlier report:** convergence on `{m s_0}` (or on any unbounded or positive-accumulation set) together with `(U)` forces full `(CTL)`; the general-`Z` half-plane Blaschke proof needs the half-plane condition and a predicted zero-accumulation case at the boundary.
- **earlier report Theorem E1 and Corollary 2 (`PROVED`, positive trace-class):** fix `a>0` and assume `(U)_a`; if `S⊂(a,∞)` is **unbounded** and `L_N(s)` converges for every `s∈S`, then `L_N(t)` converges for every `t>a`. Hence under `(U)` at all `t>0`, convergence on any unbounded set is determining. The convergence set above `a` is either bounded or all of `(a,∞)`.
- **earlier report Theorem 1 (`PROVED`, finite-counting class):** under `(U)`, if `Z` is **unbounded** or has an **accumulation point in `(0,∞)`** and `L_N(z)` converges for all `z∈Z`, then full `(CTL)` holds. Its §4 records as an exact `OPEN` boundary the case where `Z` is bounded with unique accumulation point `0` (e.g. `Z={1/k}`), and its §5 contrast table lists `Z={1/k}` as `OPEN`.
- **earlier report remaining OPEN item 1:** bounded infinite Blaschke-convergent `S⊂(a,∞)` accumulating at boundary `a` were left open in the single-`a` `(U)_a` setting; under full `(U)` the positive-accumulation theorem resolves all `a>0` (Section 5 below).
- **earlier report Lemmas 1-2 and Corollary (`PROVED`):** every finite positive spectrum `1=λ_1>λ_2≥…≥λ_d≥0` with `Σ_{k≥2}λ_k<1` is realized, after padding to `d=2^{⌈log_2(m+1)⌉}`, by a real symmetric PSD entrywise strictly positive Walsh-Hadamard matrix `T` that is positivity improving and reflection positive, with simple top eigenvalue `1`.

---

## 2. Theorem 1 - complete classification of determining time sets under `(U)` (`PROVED` + `COUNTEREXAMPLE`)

**Theorem 1.** Let `C` be either the class of finite integer counting measures (1.1) or the class of positive trace-class spectra as in §1, with `(U)`. For `Z⊂(0,∞)`, the following are equivalent:
\[
Z\text{ is determining under }(U)
\quad\Longleftrightarrow\quad
Z\text{ is unbounded or has an accumulation point in }(0,\infty).
\tag{2.1}
\]
Equivalently, `Z` is **not** determining under `(U)` exactly when `Z` is bounded with no accumulation point in `(0,∞)` - that is, `Z` is finite or countably infinite with unique accumulation point `0`.

### Proof of sufficiency (`PROVED`)

**(a) `Z` unbounded.** Positive trace-class case is earlier report Theorem E1: pick any `a>0`; `(U)` gives `(U)_a`; `Z∩(a,∞)` is unbounded; hence `L_N(t)` converges for every `t>a`; let `a↓0`. Finite-counting case is included (and was earlier report Theorem 1(A)). ∎

**(b) `Z` has an accumulation point `z_*∈(0,∞)`.** Let `μ_N` be positive measures on `[0,∞)` obeying `(U)` (finite counting measures, or spectral measures `Σ_j δ_{E_{N,j}}` of positive trace-class operators with `L_N(t)=∫e^{-tE}dμ_N(E)`). For `z` with `Re z>0` put
\[
F_N(z):=\int_{[0,\infty)}e^{-zE}\,d\mu_N(E).
\]
Because `0≤E`, the integrand is dominated by `e^{-aE}` on `{Re z≥a}` for every `a>0`, so `F_N` is holomorphic on `{Re z>0}` and for every `a>0`
\[
\sup_N\sup_{\operatorname{Re}z\ge a}|F_N(z)|\le \sup_N L_N(a)<\infty .
\tag{2.2}
\]
Thus `(F_N)` is locally bounded on `{Re z>0}`, and by Montel's theorem every subsequence has a locally uniformly convergent subsubsequence; every subsequential limit `F` is holomorphic on `{Re z>0}`. If `F,G` are two subsequential limits, then `H=F−G` is holomorphic on the connected domain `{Re z>0}` and vanishes at every `z∈Z` (where `L_N(z)` converges). Since `Z` accumulates at `z_*∈{Re z>0}`, the identity theorem gives `H≡0`. Hence all subsequential limits agree, so `F_N→F` locally uniformly on `{Re z>0}`; evaluating at real `t>0` gives `L_N(t)→F(t)∈[0,∞)` for every `t>0`. ∎

*Remark.* This proof does not use finite multiplicity or Blaschke uniqueness; it covers any positive measures with finite exponential moments. For finite counting measures it recovers and slightly simplifies earlier report Theorem 1(B).

### Proof of necessity (`COUNTEREXAMPLE`, abstract finite-counting class)

Let `Z⊂(0,∞)` be bounded with no accumulation point in `(0,∞)`.

- If `Z` is infinite, enumerate `Z={t_k}_{k≥1}`. Then `t_k→0`: for every `ε>0`, the set `Z∩[ε,∞)` is finite (otherwise, being bounded, it would have an accumulation point in `[ε,∞)⊂(0,∞)`), so eventually `t_k<ε`.
- Choose integers `m_k≥2` recursively such that
  \[
  E_k:=\frac{\log m_k}{t_k}>1+\sum_{j<k}E_j\qquad(k\ge1).
  \tag{2.3}
  \]
  Such an `m_k` exists because `E_k` is an increasing function of `m_k` with `E_k→∞`. In particular `E_k>Σ_{j<k}E_j` (superincreasing) and `E_k≥2^{k−2}E_1`.
- Define for `K≥1`
  \[
  P_K(t):=e^{-t}\prod_{k=1}^K\bigl(1-m_ke^{-E_kt}\bigr),\qquad
  Q_K(t):=e^{-t}\prod_{k=1}^K\bigl(1+m_ke^{-E_kt}\bigr).
  \tag{2.4}
  \]
  Expanding over subsets of `{1,…,K}` gives
  \[
  P_K(t)=\sum_{S\subseteq\{1,\dots,K\}}(-1)^{|S|}m_S\,e^{-\lambda_S t},
  \qquad m_S:=\prod_{k\in S}m_k,\quad \lambda_S:=1+\sum_{k\in S}E_k .
  \tag{2.5}
  \]
  Because `(E_k)` is superincreasing, the subset sums `Σ_{k∈S}E_k` are pairwise distinct: if `S≠S'` and `k=max(S△S')`, then `|Σ_{j<k}(±E_j)|≤Σ_{j<k}E_j<E_k`, so `Σ_S E≠Σ_{S'}E`. Hence `S↦λ_S` is injective.
- Define finite counting measures
  \[
  \mu_K:=\sum_{\substack{S\subseteq\{1,\dots,K\}\\|S|\ \mathrm{even}}}m_S\,\delta_{\lambda_S},
  \qquad
  \nu_K:=\sum_{\substack{S\subseteq\{1,\dots,K\}\\|S|\ \mathrm{odd}}}m_S\,\delta_{\lambda_S}.
  \tag{2.6}
  \]
  Each is a finite integer counting measure with strictly positive energies `λ_S≥1`. By (2.5),
  \[
  L_{\mu_K}-L_{\nu_K}=P_K,\qquad L_{\mu_K}+L_{\nu_K}=Q_K.
  \tag{2.7}
  \]
  (The second identity uses injectivity of `S↦λ_S` and `m_S=|(−1)^{|S|}m_S|`.)
- Set `K_N:=N`, `L_N:=L_{\mu_N}` for even `N` and `L_N:=L_{\nu_N}` for odd `N`. (For finite `Z` of size `K_0`, take instead `K_N:=K_0` for all `N`, any integers `m_k≥2`; all statements below hold with finite products.)

**(i) `(U)` holds.** For every `t>0`,
\[
0\le L_N(t)\le Q_{K_N}(t)\le Q(t):=e^{-t}\prod_{k=1}^\infty\bigl(1+m_ke^{-E_kt}\bigr)<\infty .
\tag{2.8}
\]
Indeed, since `E_k≥2^{k−2}E_1` and `t_k→0`, for fixed `t>0` and all large `k` we have `t_k<t/2` and
\[
m_ke^{-E_kt}=\exp\bigl(E_k(t_k-t)\bigr)\le \exp\bigl(-\tfrac{t}{2}E_k\bigr)\le \exp\bigl(-c_t\,2^k\bigr),\qquad c_t:=\tfrac{t}{4}E_1>0,
\]
so `Σ_k m_ke^{-E_kt}<∞` and the infinite product `Q(t)` converges to a finite positive number.

**(ii) `L_N(z)` converges for every `z∈Z`.** If `z=t_j∈Z` and `K≥j`, the `j`-th factor of `P_K(t)` is `1−m_je^{-E_jz}=1−e^{−\log m_j}=0`, so `P_K(z)=0`. By (2.7), `L_{\mu_K}(z)=L_{\nu_K}(z)=Q_K(z)/2`. Since `Q_K(z)↑Q(z)<∞` (positive coefficients), `L_N(z)→Q(z)/2∈(0,∞)`.

**(iii) `L_N(t)` diverges for every `t∉Z`.** Fix `t>0` with `t∉Z`. Every factor `1−m_ke^{-E_kt}` is nonzero (its unique zero is at `t_k`) and `Σ_km_ke^{-E_kt}<∞`; the standard infinite-product theorem (write `log(1−u_k)=−Σ_{r≥1}u_k^r/r` for large `k`) gives
\[
P(t):=e^{-t}\prod_{k=1}^\infty\bigl(1-m_ke^{-E_kt}\bigr)\in\mathbb R\setminus\{0\},
\qquad Q_K(t)\longrightarrow Q(t).
\]
Hence by (2.7)
\[
L_{\mu_K}(t)=\frac{Q_K(t)+P_K(t)}2\longrightarrow\frac{Q(t)+P(t)}2,\qquad
L_{\nu_K}(t)=\frac{Q_K(t)-P_K(t)}2\longrightarrow\frac{Q(t)-P(t)}2 .
\]
These two limits differ by `P(t)≠0`; therefore the even and odd subsequences of `L_N(t)` converge to distinct limits and `L_N(t)` does not converge.

Thus `Z` is not determining: `(U)` holds, `L_N(z)` converges for all `z∈Z`, yet `(CTL)` fails at every `t∉Z`. This proves necessity in both classes (the `L_N` are finite-rank positive trace-class spectra). ∎

**Corollary 1 (`PROVED` + `COUNTEREXAMPLE`).** Under `(U)` the following hold in the finite-counting and positive trace-class classes:
1. Every unbounded time set, and every time set with an accumulation point in `(0,∞)`, is determining.
2. Every finite time set, and every bounded time set whose unique accumulation point is `0` (e.g. `Z={1/k}`, `Z={2^{-k}}`, `Z={log 2/k}`), is not determining; the construction (2.4)-(2.6) produces an explicit finite-counting witness for each such `Z` with convergence set exactly `Z`.
3. The bounded-at-0 open boundary recorded in earlier report §4 is therefore closed in the negative.

---

## 3. Theorem 2 - the closed-form counterexample on `Z_0={log 2/k}` (`COUNTEREXAMPLE` + `PROVED`)

The general proof of Theorem 1 already yields a witness, but for `Z_0={log 2/k:k≥1}` there is a completely elementary closed form with `m_k=2`, `E_k=k` (which is `log 2/t_k`), finite-polynomial coefficients, and exact integer data.

### 3.1 Construction

For `K≥1` put `N_K:=K(K+1)/2` and
\[
F_K(z):=\prod_{k=1}^K(1-2z^k)=\sum_{m=0}^{N_K}a_m^{(K)}z^m\in\mathbb Z[z],
\qquad
G_K(z):=\prod_{k=1}^K(1+2z^k)=\sum_{m=0}^{N_K}b_m^{(K)}z^m\in\mathbb Z_{>0}[z].
\tag{3.1}
\]
Define `a_m^+:=(|a_m^{(K)}|+a_m^{(K)})/2` and `a_m^-:=(|a_m^{(K)}|−a_m^{(K)})/2` (nonnegative integers with `a_m^+−a_m^-=a_m^{(K)}`, `a_m^++a_m^-=|a_m^{(K)}|≤b_m^{(K)}` coefficientwise because `b_m^{(K)}` is the sum of `2^{|S|}` over subsets `S⊂{1,…,K}` with `ΣS=m` while `a_m^{(K)}` is the same sum with signs `(−1)^{|S|}`).

Define finite integer counting measures
\[
\mu_K:=\sum_{m=0}^{N_K}a_m^+\,\delta_{m+1},\qquad
\nu_K:=\sum_{m=0}^{N_K}a_m^-\,\delta_{m+1},
\tag{3.2}
\]
with strictly positive integer energies `m+1≥1`. Set
\[
H_K(t):=e^{-t}F_K(e^{-t})=\sum_{m=0}^{N_K}a_m^{(K)}e^{-(m+1)t},\qquad
Q_K(t):=e^{-t}G_K(e^{-t})=\sum_{m=0}^{N_K}b_m^{(K)}e^{-(m+1)t},
\tag{3.3}
\]
and `S_K(t):=Σ_{m=0}^{N_K}|a_m^{(K)}|e^{-(m+1)t}`. Then
\[
L_{\mu_K}-L_{\nu_K}=H_K,\qquad L_{\mu_K}+L_{\nu_K}=S_K\le Q_K ,\qquad
L_{\mu_K}=\frac{S_K+H_K}2,\quad L_{\nu_K}=\frac{S_K-H_K}2 .
\tag{3.4}
\]
Define the sequence (recall `Z_0={log 2/k:k≥1}`)
\[
L_N:=\begin{cases}L_{\mu_N},&N\ \text{even},\\ L_{\nu_N},&N\ \text{odd}.\end{cases}
\tag{3.5}
\]
Every `L_N` is a finite Laplace sum `Σ_{j=1}^{M_N}e^{-tE_{N,j}}` with `M_N<∞` integer multiplicities and strictly positive integer energies (`E_{N,j}∈{1,…,N(N+1)/2+1}`), so the family lies in the exact finite-counting class of earlier report.

### 3.2 Exact zero set

Since `1−2z^j` divides `F_K(z)` for every `j≤K`, we have `F_K(2^{-1/j})=0`, i.e.
\[
H_K\!\left(\frac{\log 2}{j}\right)=0\qquad(1\le j\le K).
\tag{3.6}
\]
Conversely, the factors `1−2e^{-kt}` (`1≤k≤K`) vanish exactly at `t=(log 2)/k`, so the zero set of `H_K` on `(0,∞)` is `{log 2/k:1≤k≤K}`. The infinite product `H(t):=e^{-t}∏_{k=1}^∞(1−2e^{-kt})` converges absolutely for every `t>0` (since `Σ2e^{-kt}<∞`) and has zero set exactly `Z_0`.

### 3.3 Convergence bound and the limit functions

Fix `t>0`, put `w:=e^{-t}∈(0,1)`. For a power series `h(z)=Σ h_mz^m` write `‖h‖_w:=Σ|h_m|w^m`. Absolute convergence of `F(z):=∏_{k=1}^∞(1−2z^k)` for `|z|<1` follows from `∏_{k≥1}(1+2w^k)<∞`; let `a_m` be the coefficients of `F` and `S(t):=‖F‖_w=Σ_{m≥0}|a_m|w^m`. Put `G_K^*(z):=∏_{k>K}(1−2z^k)` and `P_K^+(t):=∏_{k>K}(1+2e^{-kt})`. Since `F=F_KG_K^*`,
\[
\|F_K-F\|_w=\|F_K(G_K^*-1)\|_w\le\|F_K\|_w\,\|G_K^*-1\|_w
\le Q_K(t)\,(P_K^+(t)-1)\le Q(t)\,(P_K^+(t)-1),
\tag{3.7}
\]
where `Q(t):=e^{-t}∏_{k=1}^∞(1+2e^{-kt})<∞` and `‖G_K^*-1‖_w≤P_K^+(t)−1` follows from the triangle inequality coefficientwise. Since `P_K^+(t)−1≤exp(2e^{-(K+1)t}/(1−e^{-t}))−1→0`,
\[
S_K(t)\longrightarrow S(t)\le Q(t),\qquad H_K(t)\longrightarrow H(t),\qquad
\max\bigl(|S_K(t)-S(t)|,\,|H_K(t)-H(t)|\bigr)\le Q(t)\,(P_K^+(t)-1)\to0.
\tag{3.8}
\]
Moreover `a_m^{(K)}=a_m` for all `K≥m` (subsets of `{1,…,K}` summing to `m` use only elements `≤m≤K`), which gives an alternative monotone-convergence proof of (3.8).

### 3.4 Convergence on `Z_0` and divergence at `t=2`

For `z_j=(log 2)/j∈Z_0` and `K≥j`, (3.6) gives `H_K(z_j)=0`, so by (3.4) `L_{\mu_K}(z_j)=L_{\nu_K}(z_j)=S_K(z_j)/2→S(z_j)/2∈(0,∞)`. Hence
\[
L_N(z)\longrightarrow \frac{S(z)}2\quad(z\in Z_0).
\tag{3.9}
\]

At `t=2`: `H_K(2)=e^{-2}∏_{k=1}^K(1−2e^{-2k})→H(2)=e^{-2}∏_{k=1}^∞(1−2e^{-2k})` and `S_K(2)→S(2)`. For every `k≥1`, `0<2e^{-2k}≤2e^{-2}<1` (since `e^2>7`), and the product lower bound `∏_{k≥1}(1−u_k)≥1−Σ_{k≥1}u_k` for `u_k∈[0,1]` yields
\[
H(2)\ge e^{-2}\Bigl(1-\frac{2}{e^2-1}\Bigr)>\frac18\cdot\frac23=\frac1{12}>0
\tag{3.10}
\]
(rigorously `e^2<8` and `2/(e^2−1)<1/3`; numerically `H(2)=0.094543540707881688…`). Therefore the even and odd subsequences of `L_N(2)` converge to
\[
\lim_{K\to\infty}L_{\mu_K}(2)=\frac{S(2)+H(2)}2=0.136134098703\ldots,
\qquad
\lim_{K\to\infty}L_{\nu_K}(2)=\frac{S(2)-H(2)}2=0.041590557995\ldots,
\tag{3.11}
\]
which differ by `H(2)>1/12`. Hence `L_N(2)` does not converge.

Finally, for `t∉Z_0`, `H(t)≠0` (the infinite product has no zero factor and converges absolutely to a nonzero limit), so `L_{\mu_K}(t)→(S(t)+H(t))/2` and `L_{\nu_K}(t)→(S(t)−H(t))/2` differ; hence the convergence set is exactly `Z_0`. Since `Z_0` is bounded with unique accumulation point `0`, Theorem 2 is proved. ∎

### 3.5 Exact and certified tables (`checks.py` S2-S4)

The coefficients `a_m^{(K)}` for `K≤28` are handled in exact Python integer arithmetic; snapshots up to `K=210` (degree `22155`, incremental multiplication) supply the Decimal evaluations (50-digit precision).

| `K` | `S_K(2)` | `H_K(2)` | `L_{\mu_K}(2)` | `L_{\nu_K}(2)` |
|---:|---:|---:|---:|---:|
| 1 | 0.171966561014 | 0.098704005459 | 0.135335283237 | 0.036631277777 |
| 2 | 0.178265915879 | 0.095088351617 | 0.136677133748 | 0.041588782131 |
| 3 | 0.177807819421 | 0.094616950700 | 0.136212385061 | 0.041595434361 |
| 5 | 0.177722863606 | 0.094544884357 | 0.136133873982 | 0.041588989625 |
| 10 | 0.177724656628 | 0.094543540769 | 0.136134098698 | 0.041590557929 |
| 15 | 0.177724656697 | 0.094543540708 | 0.136134098703 | 0.041590557995 |
| 28 | 0.177724656697 | 0.094543540708 | 0.136134098703 | 0.041590557995 |
| 210 | 0.177724656697 | 0.094543540708 | 0.136134098703 | 0.041590557995 |

Convergence at `z_j=(log 2)/j` (value `S_K(z_j)/2`):
`j=1: 0.790393960`; `j=2: 2.739693173`; `j=3: 6.239251706`; `j=4: 12.412377388`; `j=5: 23.266928884`; `j=6: 42.386080008` (`K=180`) vs `42.386079978` (`K=210`), difference `3.0×10^{-8}<10^{-6}`. The analytic tail bound `Q(2)(P_K^+(2)−1)` is `<10^{-120}` at `K=180` and `<10^{-140}` at `K=210`.

Exact checks: for all `K≤28` and `j≤K`, the remainder of `F_K(2^{-1/j})` vanishes exactly (rational arithmetic via `z^j=1/2` decomposition); `a_m^±∈ℤ_{\ge0}`, `a_m^+−a_m^-=a_m`, `|a_m|≤b_m`; `M_K^+−M_K^-=(−1)^K`; `M_K^++M_K^-≤3^K=Σ_mb_m^{(K)}`; coefficient stabilization `a_m^{(K+1)}=a_m^{(K)}` for `m≤K`; and at `K=3,m=3` the collision `a_3=2<b_3=6` illustrates that `Q_K` strictly dominates `S_K` in general.

---

## 4. Corollary 3 - reflection-positive realization and uniform Schatten bounds (`PROVED` + `COUNTEREXAMPLE`)

**Proposition 4.1 (`PROVED`).** `Q(1):=e^{-1}∏_{k≥1}(1+2e^{-k})<1`; more precisely `log Q(1)≤U_logQ1:=−1+2/(e−1)−2/(e^2−1)+(8/3)/(e^3−1)=−0.00936001445066…<0`.

*Proof.* For `0≤x≤1`, the alternating Taylor series gives `log(1+x)≤x−x^2/2+x^3/3`. Apply this to `x_k=2e^{-k}≤2/e<1` and sum the geometric series:
\[
\log Q(1)=-1+\sum_{k\ge1}\log(1+2e^{-k})
\le-1+\sum_{k\ge1}\Bigl(2e^{-k}-2e^{-2k}+\tfrac83e^{-3k}\Bigr)
=-1+\frac2{e-1}-\frac2{e^2-1}+\frac{8/3}{e^3-1}.
\]
`checks.py` evaluates the right-hand side rigorously in exact rational interval arithmetic using `e_lo=Σ_{n=0}^{30}1/n!≤e≤e_lo+32/(31·31!)` and verifies it is `<0` (value `−0.009360014450662583…`). Since `Q(1)>0`, `Q(1)<1`. ∎

Numerically `Q(1)=0.944691485902037…`.

**Corollary 4.2 (`PROVED` + `COUNTEREXAMPLE`, reflection-positive finite-matrix class).** For every `K≥1` and either choice `σ∈{μ_K,ν_K}`, the excited spectral sum satisfies `Σ_je^{-E_j}=L_σ(1)≤S_K(1)≤Q_K(1)≤Q(1)<1`. By earlier report Lemmas 1-2 and its Corollary, after padding by zero eigenvalues to dimension `d_K:=2^{⌈log_2(M_K^σ+1)⌉}` there is a real symmetric PSD, entrywise strictly positive, positivity-improving and reflection-positive matrix `T_K^σ` with simple top eigenvalue `1` and remaining spectrum `{e^{-(m+1)}: multiplicity a_m^+}` (respectively `a_m^-`). The alternating family `T_N:=T_N^{μ_N}` (`N` even), `T_N^{ν_N}` (`N` odd) has:
- excited trace `L_N(t)=Tr(T_N^t)−1` equal to the sequence (3.5), hence `(U)`, convergence on `Z_0` and failure at `t=2`;
- uniform gap `1−λ_max^exc≥1−e^{-1}` (all excited eigenvalues are `≤e^{-1}`);
- uniform trace `Tr T_N=1+L_N(1)≤1+Q(1)<2`;
- uniform Schatten-`p` bound `Tr T_N^p=1+L_N(p)≤1+Q(p)<∞` for every `p>0`, so `t_U=0`.

Thus the bounded-accumulation-at-0 time-set obstruction is not an artifact of non-positive or abstract kernels: it persists in the strictly positive PSD reflection-positive finite-matrix class with uniform gaps and uniform Schatten bounds. ∎

*Finite sanity check (`checks.py` S6).* For `K=2`, `μ_2` has `5` excited eigenvalues (`1` with multiplicity `1`, `4` with multiplicity `4`), `d=8`; the explicitly assembled Walsh-Hadamard matrix is symmetric, strictly positive, has row sums `1`, `Tr T=1+S`, eigen-identity `Ts_k=λ_ks_k` for every excited Walsh mode, and `Tr T^p=1+Σλ^p` for `p=1,2,3` (verified in 50-digit Decimal).

---

## 5. Boundary reconciliation, ledger impact, and scope

### 5.1 What changes in the inherited boundary map

| Time set `Z` | Half-plane Blaschke behavior | Under full `(U)` (finite-counting / trace-class) |
|---|---|---|
| unbounded (e.g. `ℕ`, `{k^2}`, `{2^k}`, `{2^k−1}`) | varies | **determines** (earlier report Thm E1; earlier report Thm 1(A)) |
| accumulation point in `(0,∞)` (e.g. `{1+1/k^2}`, `{1+2^{-k}}`, `{m s_0}`) | divergent for small `a` | **determines** (Theorem 1(b); earlier report Thm 1(B)) |
| bounded, unique accumulation point `0` (e.g. `{log 2/k}`, `{1/k}`, `{2^{-k}}`) | finite at every `a>0` | **does not determine** - `COUNTEREXAMPLE` (Theorem 1 necessity; explicit closed form Theorem 2) |
| nonempty finite `Z` | finite | **does not determine** - `COUNTEREXAMPLE` (earlier report T1(b); also the finite-`K` version of (2.4)-(2.6)) |

- **earlier report §4/§5 open boundary closed.** earlier report left bounded `Z` with unique accumulation point `0` (e.g. `Z={1/k}`) as the exact remaining `OPEN` boundary in the finite-counting class. Theorems 1-2 decide it negatively; the final entry of that contrast table should read `does not determine (COUNTEREXAMPLE, explicit finite counting)`.
- **earlier report remaining OPEN item 1 reconciled.** Under full `(U)` (the standard hypothesis of `(CTL)⇔(U)+(convergence)`), any bounded `S⊂(a,∞)` accumulating at `a>0` has a positive accumulation point and is therefore determining by Theorem 1(b) (already by earlier report Theorem 1(B)); e.g. `S={1+1/k^2}` is determining under full `(U)`. Only `a=0` fails, by Theorem 2. The weaker single-time `(U)_a` setting (only one `a>0` assumed) is not touched here and remains open.
- **Consistency with earlier report Corollary 2.** Our convergence set `Z_0` has `Z_0∩(a,∞)` finite (hence bounded) and nonempty for every `a>0`; for each `a>0` the convergence set above `a` is bounded, as the dichotomy requires.
- **No conflict with earlier report T1 / earlier report AP.** Unbounded and positive-accumulation sets remain determining; only the boundary `0` is added to the non-determining side.

### 5.2 Ledger movement (Campaign C02)

| Item | Before | After | Evidence |
|---|---|---|---|
| **C02-L1** time-set determination component | earlier report: unbounded or positive-accumulation sets determine; bounded accumulation at `0` explicitly `OPEN`; earlier report: any unbounded set suffices for trace-class | **PROVED complete classification + COUNTEREXAMPLE at the `0` boundary**: `Z` determining under `(U)` iff unbounded or has a positive accumulation point; explicit finite-counting counterexample on `Z_0={log 2/k}`; RP/Schatten realization. Actual-Wilson `(CTL)_s` remains `OPEN` (`(U)_{(0,1)}` and unbounded-time convergence still missing). | Theorems 1-2, Corollary 3, `checks.py` S1-S6 (65 PASS / 0 FAIL) |
| **C02-L4** | `(SCH_p)⇔(U)_ray` on fixed coarse ray (earlier report/earlier report/earlier report) | no actual-Wilson change; abstract tail input `(U)` is the same object; time-set completeness shows `(U)` plus any unbounded/positive-accumulation test set closes `(CTL)` in the abstract class, while bounded-at-0 test sets cannot | Theorem 1; scope note |
| **C02-L8** consumer time-set criteria | convergence on integers / Blaschke-divergent sets / any unbounded set suffices | **exact criterion**: a time set is determining under `(U)` iff unbounded or positive accumulation; bounded zero-accumulating grids (finite sampling, `{1/k}`, `{log 2/k}`) are provably insufficient to certify `(CTL)`; no consumer constants change (`c,δ,a_*,2/137` unchanged) | Corollary 1; §1.2 constants rechecked |
| C02-L2, L3, L5, L6, L7 | unchanged | no change; actual-Wilson `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, floor smoothing, single-time `X_cont(s)≤c`, 2D/UV exponents remain `OPEN` | - |
| Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap, Clay | `OPEN` | **`OPEN` unchanged**; no actual-Wilson theorem, estimate or counterexample | throughout |

### 5.3 Scope guardrails

Every new theorem and counterexample here is a statement about abstract positive counting measures, positive trace-class spectra, or finite reflection-positive matrices. None is an actual 4D SU(2) Wilson transfer operator along the principal tuning `β_N→∞`; in particular the finite-counting family (3.5) is not claimed to arise from Wilson gauge dynamics. Actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain **`OPEN`**.

---

## 6. Reproducibility and checks

`checks.py` is pure Python 3 standard library (`math`, `sys`, `fractions`, `decimal`), deterministic, reads no files, uses no network and no randomness. From the report directory:
```
python3 checks.py > checks.log
```
Result: `SUMMARY PASS=65 FAIL=0` (log in `checks.log`). Sections:

- **S0 inherited constants:** exact rational `c=2^{-13}`, `2c=1/4096`, `2/137>c`, pinning margins `<c`, `C_*D_*=3416/3425`; exact rational enclosure of `e` from `Σ_{n=0}^{30}1/n!` with tail `≤32/(31·31!)`; rigorous `2.718<e<2.719`, `7<e^2<8`, `e^3>19`; Decimal `δ`, `log(1/δ)=9.010852311502157…`, `log 2>c`, ratio `log 2/c=5678.26…`.
- **S1 exact rational proof `Q(1)<1`:** `U_logQ1=−0.009360014450662583…<0` in exact `Fraction` arithmetic (162/164-digit numerator/denominator); `Q(1)=0.944691485902037…<1`.
- **S2 exact polynomial algebra (`K≤28`):** degrees, leading/constant coefficients, exact divisibility/zeros `F_K(2^{-1/j})=0`, integer positive/negative parts, coefficientwise domination `|a_m|≤b_m`, atom-count identities `M_K^+−M_K^-=(−1)^K` and `M_K^++M_K^-≤3^K`, sum `Σb_m=3^K`, `K=3` collision check, coefficient stabilization.
- **S3 rigorous positivity of `H(2)`:** exact rational proofs `2/(e^2−1)<1/3`, `e^{-2}>1/8`, `H(2)>1/12`; Decimal `H(2)=0.094543540707881688…`, `Q(2)=0.179288691629361957…`.
- **S4 finite-`K` tables and limits:** incremental polynomial snapshots through `K=210` (degree `22155`); table of `S_K(2),H_K(2),L_{\mu_K}(2),L_{\nu_K}(2)` for `K=1,…,210`; analytic tail bound via `expm1`; convergence at `z_j=(log 2)/j`, `j=1..6`; Decimal zero checks `H_K(z_j)=0`; `(U)` domination checks at sampled `t`.
- **S5 boundary reconciliation:** `#{z∈Z_0:z>0.1}=6` (finite); half-plane Blaschke term `≥8/25` at `a=1/2` for `S={1+1/k^2}`; `B({2^k−1})=1.0701716…<2`.
- **S6 reflection-positive realization:** excited spectral sum `S_K(1)≤Q(1)<1` for sampled `K≤210`; explicit `K=2, d=8` Walsh-Hadamard matrix check (symmetry, strict positivity, row sums, trace, eigen-identity, trace powers).
- **S7 scope guard and summary.**

---

## 7. Credits, labels, and guardrails

**Internal lineage (quoted/proved where cited).** earlier report Theorem 2 (Müntz-Laplace propagation), earlier report tightness exponent `t_U`/`h_+`, earlier report T1-T3 (finite-time sharpness, grid/counting), earlier report Theorem AP (arithmetic-progression tightness), earlier report Theorem U/W, earlier report Lemmas 1-2/Corollary (Walsh-Hadamard positive-PSD reflection-positive realization), earlier report Theorem E1/Corollary 2 (unbounded-time propagation, convergence-set dichotomy), earlier report Theorem 1/Lemmas 1-3/§4 (finite-counting sparse determination and bounded-at-0 open boundary), earlier report/040 scope locks. Standard textbook tools: Montel's theorem, identity theorem, infinite products, `log(1+x)` Taylor bound, geometric series. No external data or unlicensed material used; no new external claims.

**Labels.**
- `PROVED`: Theorem 1 classification (sufficiency proof and general necessity construction), Theorem 2 identities and convergence/divergence proofs, Proposition 4.1 (`Q(1)<1` exact rational bound), Corollary 4.2 (RP realization, gap, trace, Schatten bounds), all exact identities in `checks.py` S0-S2.
- `COUNTEREXAMPLE`: abstract finite-counting family (3.5) on `Z_0={log 2/k}` (not 4D Wilson); general finite/general-`Z` construction in the proof of Theorem 1; reflection-positive matrix family of Corollary 4.2 (finite-matrix model class).
- `OPEN`: actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap, Clay; and the single-`(U)_a` boundary-`a>0` question outside this note's full-`(U)` scope.
- `PROVED-CONDITIONAL` (inherited, unchanged): consumer interface of C02-L8; no actual-Wilson input is supplied here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
