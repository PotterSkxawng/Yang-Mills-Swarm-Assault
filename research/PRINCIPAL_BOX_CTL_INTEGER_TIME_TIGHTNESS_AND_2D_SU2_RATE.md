# Principal-box limit: integer-time tightness criterion, sharp 2D SU(2) rate, and C03 state map

**Scope:** campaign C03 (principal-tuned thermodynamic trace/spectral limit). This note gives a concise state map, a new exact criterion for `(CTL)_s`, a sharp fixed-level rate theorem for the exact 2D SU(2) Wilson principal tuning, and three concrete attacks for actual 4D Wilson. All actual 4D principal-tuned targets remain **OPEN**; no Clay or 4D mass-gap claim is made.

**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Finite computations are certified by `checks.py` (pure Python 3 stdlib, deterministic, no file reads): **81 PASS / 0 FAIL**.

---

## 0. One-screen verdict

1. **Actual 4D SU(2) Wilson status is unchanged: `OPEN`.** `(CTL)_s`, `(P)`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, and the Clay problem remain open. No 4D principal-tuned proof or counterexample is given here.
2. **New exact criterion (`PROVED`).** For the positive trace-class sector spectra `E_{e,j}^{(N,s)}` of the principal-box Wilson transfer operator,
   \[
   (CTL)_s\iff (U)_s\wedge (ITC)_s,
   \]
   where `(U)_s` is uniform exponential tightness (`sup_N L_{e,N}^{(s)}(a)<\infty` for every `a>0`) and `(ITC)_s` is convergence of the **integer-time** sector traces `L_{e,N}^{(s)}(m)` for every integer `m≥1`. The proof uses weak compactness of the weighted spectral measures on `[0,1]` and uniqueness of the Hausdorff moment problem, replacing vague convergence `(V)` by integer-time partition-function convergence. Sharpness is exact: `(ITC)` without `(U)` fails by `E_N=N` with multiplicity `≈e^{3N/4}`; `(U)` with only finitely many integer moments fails by the exact PTE(4,3) rational pair and Thue-Morse pairs; `(U)` at one scale `a0` is insufficient.
3. **New sharp 2D SU(2) rate (`PROVED` exact identities + Hankel remainder; `NUMERICAL` table).** Along the exact 2D SU(2) Wilson principal tuning `N²[-log(I_2(β_N)/I_1(β_N))]=σ`,
   \[
   E_j^{(N,s)}=\frac{8\sigma s}{3}j(j+1)-\frac{8s\sigma^3}{81N^4}\,j(j+1)\bigl(4j(j+1)-3\bigr)+O_{j,\sigma,s}(N^{-6}),
   \]
   with `E_{1/2}^{(N,s)}=2σs` exactly for every `N` and the `N^{-2}` term cancelling identically. The `j=1/2` coefficient `4j(j+1)-3=0` vanishes exactly. Certified threshold for `σ=1`: `s*=2.1225989508054867727...` (80-digit bracket width `<1e-66`); the quoted `2.122598951` is correct rounding.
4. **All-`L` straight-path equivariance audited.** The sectorwise intertwining `Q_b∘C_k^{\rm fine}(Lc)=C_k^{\rm coarse}(c)∘Q_b` holds for every `L≥2` when the twist hyperplane is perpendicular to the twist direction (exact `Z_2` enumeration, `L=2,3,4`). A transverse-plane flip is not the holonomy twist and carries `(-1)^L`; for non-straight/gauge-covariant-average maps the intertwining remains an extra hypothesis.
5. **State map and attacks.** The inherited exact machinery (Laplace reconstruction, escape dichotomy, rank-`K` tightness, purity sandwich `X≤P≤2X`, slab/twisted dictionary, 2D SU(2) and `Z_2` benchmarks) is consolidated below with the new criterion and rate; three concrete attacks are isolated in §5.

---

## 1. Setting and exact state map

Fix `s>0`, `a_N=1/N`, `T_N=⌊Ns⌋`, `s_N=T_N/N→s`. On the spatial lattice torus of side `2T_N`, let `R_{N,s}=T_{(2T_N)^3}(β_N)/\|T_{(2T_N)^3}(β_N)\|` be the normalized positive Wilson transfer operator on gauge-invariant wavefunctions, `H_{N,s}=-N\log R_{N,s}≥0`, with centre decomposition `e∈Z_2^3`. Write `E_{e,j}^{(N,s)}` in increasing order with multiplicity, `j_0=1` for the neutral sector and `j_e=0` for `e≠0`, and
\[
L_{e,N}^{(s)}(t):=\sum_{j\ge j_e}e^{-tE_{e,j}^{(N,s)}}\quad(t>0),\qquad
X_N(s):=\log\operatorname{Tr}R_{N,s}^{T_N}=\log\!\Bigl(1+\sum_e L_{e,N}^{(s)}(s_N)\Bigr).
\]
The defining targets are:

| Object | Exact statement | Actual 4D SU(2) Wilson |
|---|---|---|
| `(P)_s` | ordered finite spectral convergence `E_{e,j}^{(N,s)}→E_{e,j}^{(\infty,s)}<∞` for all `e,j` | **OPEN** |
| `(CTL)_s` | `∀e∈Z_2^3, ∀t>0: L_{e,N}^{(s)}(t)→L_{e,\infty}^{(s)}(t)<∞` | **OPEN** |
| `(FV-LIM)_s` | `(CTL)_s` plus an infinite-atom discrete limit in every sector; under `(CTL)_s`, equivalent to `(CTL)_s∧(P)_s` | **OPEN** |
| `(RG-LIM)_s` | convergence of fixed-coarse-spacing sector traces `L_{e,N_0}^{(s)}(t;A_K^{(N_0)})` along `N_K=L^K N_0` | **OPEN**; equivalent to `(CTL)_s` along the cofinal sequence for all `L≥2` |
| `(B_tun)` | `∃s>0∃N_0∀N≥N_0: X_N(s)≤c`, `c=1/8192=2^{-13}` | **OPEN**; strictly weaker than `(CTL)_s` and `(P)_s` |

Inherited exact results consolidated (all repeated/independent checks in `checks.py`):

- **Laplace reconstruction (`PROVED`).** Under `(CTL)_s`, the limits are Laplace transforms of unique locally finite atomic counting measures with integer multiplicities, and ordered levels converge in `[0,∞]`; finite atom number in a sector means all higher levels escape to `+∞`.
- **Escape dichotomy (`PROVED`).** Under `(CTL)_s`, each sector is either infinite-atom (`(P)`-no-escape) or finite `k`-atom with the entire tail escaping. `(CTL)_s` does not imply `(P)`; `(P)` does not imply `(CTL)_s` (simple-spectrum UV cloud in `(N,N+1)` with `⌊e^{N²}⌋` levels fails `(CTL)` at every `t>0`).
- **Abstract tightness-oscillation (`PROVED`).** With `μ_N=Σ_jδ_{E_{N,j}}`, `(CTL)⇔(U)+(V)` (`(V)` vague convergence), and under `(U)` alone the family `{L_N}` is relatively compact in local uniform convergence on `(0,∞)` with cluster points Laplace transforms; non-convergence under `(U)` is oscillation between distinct atomic limits.
- **Rank-`K` tightness and finite sampling (`PROVED`/`COUNTEREXAMPLE`).** If a sector has at most `K` excited levels uniformly in `N`, then convergence of the `K` integer traces `t=1,...,K` suffices for full ordered convergence. Without a rank bound no finite sample suffices: PTE(4,3) gives exact rational 4-level spectra `r_A={1,5,8,12}/13`, `r_B={2,3,10,11}/13` with equal traces at `t=1,2,3` (values `2,18/13,14/13`) and difference `720/28561` at `t=4`; Thue-Morse pairs match `M-1` integer moments and differ at `M`.
- **Purity sandwich (`PROVED`).** For `Z(t)=1+θ(t)`, `X=log Z(t)`, `P=2log Z(t)−log Z(2t)`: `X≤P≤2X`; at `X=c`, `P` approaches `2c=1/4096` as tiny weights are spread (`2c−P=1.49e-14` at `10^6` levels), while a single level at `θ=δ` gives `P=2.44125722e-4∈(c,2c)`. Thus `P≤c⇒B°` and `B°⇒P≤2c`, sharp.
- **2D exact benchmarks (`PROVED`).** 2D SU(2) tuned laws have exact `E_{1/2}=2σs` and limit `E_j=(8σs/3)j(j+1)` (`(CTL)` and `(P)` hold; threshold `s*` certified below); 2D `Z_2` Wilson gives `X_{n,T}=log(1+(\tanhβ)^{nT})`, ratio `(\tanhβ)^n`, and exact fixed-`β` escape; a scale-tuned 2D SU(2) family with oscillating `σ_N∈{1,2}` fails `(CTL)` by two subsequential limits.
- **Constants audited (`PROVED`).** `c=1/8192=1.220703125e-4`; `δ=e^c−1=1.220777633837710765035...e-4`; `a_*=log(1/δ)=9.010852311502157306090...`; `log8192−a_*=6.103577713171633...e-5`. All match the inherited 50-digit values (Decimal 80/120-digit recomputation).
- **Absolute/UV obstructions (`COUNTEREXAMPLE`).** `β=0` is rank one (total escape, `(CTL)` with zero limit); fixed `β<β_c` has total escape; fixed-`β` 2D SU(2) has total escape; fixed-spin character truncations fail uniformly as `β→∞` (retained mass `O(β^{-3/2})`). Positivity, reflection positivity, exact block-spin, zero-free strips, and integer-time free energies alone do not force `(CTL)_s`.

---

## 2. New Theorem 1: integer-time tightness criterion (`PROVED`)

### 2.1 Statement

For each sector `e`, assume `E_{e,j}^{(N,s)}≥0` are finite-multiplicity spectra with `L_{e,N}^{(s)}(t)=Σ_{j≥j_e}e^{-tE_{e,j}^{(N,s)}}<∞` for all `t>0`. Define:
- `(U)_s`: for every `e` and every real `a>0`, `sup_N L_{e,N}^{(s)}(a)<∞`;
- `(ITC)_s`: for every `e` and every integer `m≥1`, `L_{e,N}^{(s)}(m)` converges as `N→∞` to a finite limit.

**Theorem 1.**
\[
\boxed{\ (CTL)_s\iff (U)_s\wedge(ITC)_s\ }
\]
sectorwise, with no extra tightness hypothesis.

### 2.2 Proof

`(CTL)_s⇒(U)_s` is immediate (a convergent sequence is bounded), and `(CTL)_s⇒(ITC)_s` is its restriction to integer `t`.

Conversely, fix a sector `e` and an integer `m0≥1`. Put `ν_N:=Σ_j δ_{x_{N,j}}` on `X=(0,1]`, where `x_{N,j}=e^{-E_{N,j}}` (multiplicities counted), so `L_N(t)=∫_X x^t dν_N(x)`. Define finite measures on `[0,1]` by
\[
\mu_N:=x^{m_0}\,dν_N,\qquad \mu_N([0,1])=L_N(m_0)\le M_{m_0}<\infty
\]
by `(U)_s`. By Helly/Banach-Alaoglu on the compact space `[0,1]`, every subsequence of `(μ_N)` has a further weakly convergent subsequence. Let `μ_N⇔μ` be any subsequential weak limit. For every real `t≥m0`, the function `x↦x^{t-m0}` is continuous on `[0,1]` (with `0^0:=1` at `t=m0`), hence
\[
L_N(t)=\int_{[0,1]}x^{t-m_0}\,d\mu_N(x)\longrightarrow \int_{[0,1]}x^{t-m_0}\,d\mu(x)
\quad\text{along that subsequence.}
\tag{2.1}
\]
For integers `m≥m0`, the left side converges to a limit `ℓ_m` independent of the subsequence by `(ITC)_s`; therefore
\[
\int_{[0,1]}x^{k}\,d\mu(x)=\ell_{m_0+k}\qquad(k=0,1,2,\ldots).
\tag{2.2}
\]
If `μ` and `μ'` are two subsequential weak limits, (2.2) gives equal moments of all orders `k≥0` on the compact interval `[0,1]`. Polynomials are uniformly dense in `C([0,1])` (Weierstrass), so `∫f dμ=∫f dμ'` for every continuous `f`, hence `μ=μ'`. Thus all subsequences have the same weak limit and `μ_N⇒μ`.

Two consequences follow. First, for every `t≥m0`, the limit (2.1) exists and is the same; varying `m0≥1` gives convergence of `L_N(t)` for every real `t>0`. Second, the limit measure cannot have an atom at `x=0`: if `μ({0})=c>0`, take any `t∈(0,m0)` and `δ>0`. Since `[0,δ)` is open in `[0,1]`, Portmanteau gives `μ_N([0,δ))≥c/2` for all large `N` along the subsequence, while on `[0,δ)` one has `x^{t-m0}≥δ^{t-m0}`; hence
\[
L_N(t)=\int x^{t-m_0}d\mu_N(x)\ge \delta^{t-m_0}\mu_N([0,\delta))\ge \tfrac c2\,\delta^{t-m_0}.
\]
Sending `δ↓0` (diagonalizing against large `N`) makes the right side unbounded, contradicting `(U)_s` at `t`. Therefore `μ({0})=0`, `L(t)=∫x^{t-m0}dμ` is continuous in `t>0`, and the limit is a finite Laplace transform with the reconstruction properties of §1. This proves `(CTL)_s`. ∎

**Equivalent forms and corollaries (`PROVED`).**
- Since `L_{e,N}^{(s)}(p)=Tr_{H_e}R_{N,s}^{p}` for `p>0`, `(U)_s` is equivalent to uniform Schatten-`p` bounds `sup_N Tr_{H_e}R_{N,s}^{p}<∞` for every `p>0` (or for one sequence `p_k↓0`); a bound at a single `p0` controls only `p≥p0`.
- `(ITC)_s` is equivalent to convergence for every integer `m≥1` and every twist `k∈Z_2^3` of the normalized twisted integer-time traces `ζ_{k,N}(m)=Tr(C_kR_{N,s}^{mN})=Σ_e(-1)^{e·k}Z_{e,N}(m)` (finite Fourier transform on `Z_2^3`).
- Combining with the exact slab/twisted dictionary of the prior wave: under `(U)_s`, convergence of the eight bulk-subtracted twisted **integer-multiple** free energies at all `m≥1` is equivalent to `(CTL)_s`. Thus the previous "integer-time insufficiency" caveat is fully resolved by adding `(U)_s`; without `(U)_s` it remains false (below).

### 2.3 Sharpness and counterexamples (`COUNTEREXAMPLE`, exact checks)

1. **`(ITC)` without `(U)` fails, even with `(B°)` at `s=1` and bound at `t≥1`.** Take one excited level `E_N=N` with multiplicity `M_N=⌊e^{3N/4}⌋` (neutral sector). Then `L_N(t)≈e^{-(t-3/4)N}`: integer-time traces converge to `0` for every `m≥1`; `L_N(1)≤1` for all `N`, so `(U)` holds at `t=1` and all `t≥1`; `X_N(1)=log(1+L_N(1))≤c` eventually, so `(B°)` and `(B_tun)` hold. But `L_N(1/2)≈e^{N/4}→∞`: `(U)` fails for `t<3/4` and `(CTL)` fails. Exact table: at `N=64`, `L_N(1/2)=8.886e6`, `L_N(3/4)=1.000000`, `L_N(1)=1.125e-7`, `L_N(2)=1.805e-35`. A positive trace-class positivity-improving rank-one smoothing preserves this.
2. **`(U)` plus finitely many integer moments is insufficient.** The exact PTE(4,3) rational pair `r_A,r_B` above has equal moments `m=1,2,3` and differs at `m=4`; alternating the two spectra as `N` varies gives a bounded-mass family satisfying `(U)` automatically (finite spectra with ≤4 levels) and `(ITC)` at `m=1,2,3`, but `L_N(4)` oscillates. For any fixed `K`, Thue-Morse `M=K+1` supplies two positive spectra matching `m=1,...,K` and differing at `K+1` (exact integer power-sum checks for `M=3,4,5`: `48,1536,122880` at the first differing moment). Hence all integer times (not a fixed finite sample) are needed in Theorem 1.
3. **`(U)` at one scale is insufficient.** The family in item 1 has `sup_N L_N(1)<∞` and all integer traces convergent, yet fails `(CTL)`; the hypothesis `∀a>0` cannot be weakened to one `a0`.
4. **Sharpness of Theorem 1's moment uniqueness.** Two finite measures on `[0,1]` with equal moments `k=0,1,...` coincide; on a non-compact state space (or without the uniform weighted bound `(U)` in the proof) moment indeterminacy and mass at `x=0` can occur, which is exactly the UV escape prohibited by `(U)`.

---

## 3. New Theorem 2: exact 2D SU(2) principal tuning and `N^{-4}` rate (`PROVED` + certified `NUMERICAL`)

### 3.1 Exact finite-`N` data (re-derived, standard Bessel representation)

In 2D pure SU(2) Wilson on a spatial cycle of `L=2Ns` links, the gauge-invariant Hilbert space is class functions on the holonomy with orthonormal character basis `χ_j`, `j∈½ℕ_0`, centre charge `(-1)^{2j}`. The one-link convolution `(C_β f)(g)=∫e^{β\cosθ(gh^{-1})}f(h)dh` acts on `χ_j` by `e_j(β)=2I_{2j+1}(β)/β` (`e_j(β)=e^{β\cosθ}` Fourier coefficients divided by `2j+1`), hence the transfer eigenvalues are `e_j(β)^L`. Therefore for `j≠0`
\[
E_j^{(N,s)}=-2N^2s\log\frac{I_{2j+1}(β_N)}{I_1(β_N)},\qquad
L_{e,N}^{(s)}(t)=\sum_{j\in e\ \mathrm{parity}}e^{-tE_j^{(N,s)}}.
\]
For fixed `σ>0` and each `N`, `β_N` is the unique positive root of the exact tuning
\[
N^2\!\left[-\log\frac{I_2(β_N)}{I_1(β_N)}\right]=σ.
\tag{3.1}
\]
(The map `β↦I_2(β)/I_1(β)` is continuous and strictly increasing from `0` to `1`; standard Bessel monotonicity.)

### 3.2 Statement

**Theorem 2.** Fix `σ,s>0`, let `β_N` solve (3.1), and let `j∈½ℕ`, `j>0`. Then:
1. **Exact half-integer level:** `E_{1/2}^{(N,s)}=2σs` for every `N≥1`.
2. **Sharp `N^{-4}` rate:** as `N→∞`,
   \[
   E_j^{(N,s)}=\frac{8σs}{3}j(j+1)
   -\frac{8sσ^3}{81N^4}\,j(j+1)\bigl(4j(j+1)-3\bigr)+O_{j,σ,s}(N^{-6}).
   \tag{3.2}
   \]
   The `N^{-2}` term cancels identically for every fixed `j`; the leading `N^{-4}` coefficient vanishes at `j=1/2` and equals `-80/81`, `-40/9`, `-112/9` (at `σ=s=1`) for `j=1,3/2,2`.
3. **Auxiliary tuning asymptotics:**
   \[
   \frac{N^2}{β_N}=\frac{2σ}{3}-\frac{2σ^2}{9N^2}+\frac{σ^3}{9N^4}+O(N^{-6}),\qquad
   β_N=\frac{3N^2}{2σ}+\frac12-\frac{σ}{12N^2}+O(N^{-4}).
   \tag{3.3}
   \]
4. **Limit and threshold:** `(CTL)_s` and `(P)` hold in this 2D benchmark with limit spectrum `E_j^{∞}=(8σs/3)j(j+1)`, centre grading `(-1)^{2j}`, and
   \[
   X_{\rm cont}(s)=\log\sum_{j\in\frac12\mathbb N_0}e^{-(8σs^2/3)j(j+1)}
   =\log\sum_{m\ge0}e^{-(2σs^2/3)m(m+2)}.
   \tag{3.4}
   \]
   The unique root `X_{\rm cont}(s*)=c=1/8192` satisfies `s*(σ)=s*(1)/√σ` and, for `σ=1`,
   \[
   s*(1)=2.12259895080548677270826374297030\ldots
   \]
   (80-digit certified interval; bracket width `<1e-66`). This rounds to `2.122598951`, matching the inherited quoted value. The leading term gives `sqrt(a_*/2)=2.122598915...`; the discrepancy `s*−sqrt(a_*/2)=3.53833860767e-8` is exactly the `m=2` and higher theta terms.
5. **`(U)` constants:** along this 2D principal trajectory, `E_j^{(N,s)}≥c_σ j²` for all `N≥N_0` and all sufficiently large `j` (standard Bessel ratio bounds), hence `sup_N L_{e,N}^{(s)}(t)<∞` for every `t>0`; Theorem 1 applies and its `(U)` hypothesis is non-vacuous.

### 3.3 Proof of (3.2)-(3.3)

The classical Hankel expansion of the modified Bessel function for fixed integer `n` and `β→∞` (DLMF 10.40; alternating asymptotic series with remainder of order of the first omitted term) gives
\[
\log I_n(β)=β-\tfrac12\log(2πβ)
-\frac{4n^2-1}{8β}
-\frac{4n^2-1}{16β^2}
+\frac{(4n^2-1)(4n^2-25)}{384β^3}
+O_n(β^{-4}).
\]
(For example, `log I_0(β)=β-½log(2πβ)+1/(8β)+1/(16β²)+25/(384β³)+O(β^{-4})`, matching the standard series.) Subtracting `n=1` and setting `Δ=n²−1=4j(j+1)`:
\[
-\log\frac{I_n(β)}{I_1(β)}
=\Delta\left[\frac{1}{2β}+\frac{1}{4β^2}-\frac{2n^2-11}{48β^3}\right]+O_n(β^{-4}).
\tag{3.5}
\]
For `n=2`, `Δ=3` and `2n²−11=−3`, so the tuning (3.1) with `x=1/β_N`, `y=N²x` reads
\[
σ=N^2\!\left[\frac32x+\frac34x^2+\frac3{16}x^3+O(x^4)\right]
=\frac32y+\frac34\frac{y^2}{N^2}+\frac3{16}\frac{y^3}{N^4}+O(N^{-6}).
\]
Solving `y=y_0+y_2N^{-2}+y_4N^{-4}+...` gives `y_0=2σ/3`, `y_2=−2σ²/9`, `y_4=σ³/9`, proving (3.3). Next, with `n=2j+1`, `Δ=4j(j+1)`, `2n²−11=8j(j+1)−9`,
\[
E_j=-2N^2s\log\frac{I_n(β_N)}{I_1(β_N)}
=2s\Delta\left[\frac{y}{2}+\frac{y^2}{4N^2}-\frac{(8j(j+1)-9)y^3}{48N^4}\right]+O_{j,σ,s}(N^{-6}).
\]
Substituting `y=y_0+y_2N^{-2}+y_4N^{-4}`: the `N^{-2}` bracket coefficient is `y_2/2+y_0²/4=0`. The `N^{-4}` bracket coefficient is
\[
\frac{y_4}{2}+\frac{y_0y_2}{2}-\frac{(8j(j+1)-9)y_0^3}{48}
=-\frac{y_0^3}{16}-\frac{(8j(j+1)-9)y_0^3}{48}
=-\frac{y_0^3}{48}\bigl(3+8j(j+1)-9\bigr)
=-\frac{y_0^3}{48}\bigl(8j(j+1)-6\bigr)
=-\frac{y_0^3}{24}\bigl(4j(j+1)-3\bigr).
\]
Multiplying by `2sΔ=8s j(j+1)` and using `y_0=2σ/3` gives
\[
-\frac{8s\,j(j+1)}{24}\cdot\frac{8σ^3}{27}\,(4j(j+1)-3)
=-\frac{8sσ^3}{81}j(j+1)\bigl(4j(j+1)-3\bigr),
\]
which is (3.2). For `j=1/2`, `4j(j+1)−3=0` and the exact identity `E_{1/2}=2σs` forces all higher coefficients also to vanish. ∎

### 3.4 Certified numerical table (`checks.py`; Decimal 80 digits)

At `σ=s=1`, solving (3.1) and evaluating Bessel ratios (`beta` values to 15+ digits; full 80-digit logs in `checks.log`):

| `N` | `β_N` | `E_{1/2}` | `E_1−16/3` | `(E_1−16/3)N^4` | predicted `−80/81` |
|---:|---:|---:|---:|---:|---:|
| 1 | 1.625282214298019 | 2.000000000000 | −0.617303600 | −0.6173 | −0.987654 |
| 2 | 6.466620755576127 | 2.000000000000 | −0.075170207 | −1.2027 | −0.987654 |
| 4 | 24.494209803185594 | 2.000000000000 | −0.004099847 | −1.0496 | −0.987654 |
| 8 | 96.498663435883699 | 2.000000000000 | −0.000244921 | −1.0031 | −0.987654 |
| 16 | 384.499672351094949 | 2.000000000000 | −0.000015133 | −0.9915 | −0.987654 |

For `j=3/2` and `j=2` at `N=16`, `(E_j−E_j^\infty)N^4=−4.461750` and `−12.492670` versus predicted `−40/9=−4.444444` and `−112/9=−12.444444`. At `t=1`, sector traces at `N=16` versus limits: neutral `0.004828135595` vs `0.004828062529` (error `7.31e-8`), flux `0.135380686331` vs `0.135380683240` (error `3.09e-9`). Bessel ratio bounds `I_n/I_0≤e^{-n²/(2(x+n))}`, `I_0/I_1≤e^{1/x}` verified on a grid; `min_j E_j/j²=2.9326>2.5` at `N=16`, consistent with `E_j/j²→8/3`.

### 3.5 Threshold theta identity

For `a=2σs²/3`,
\[
\sum_{m\ge0}e^{-a\,m(m+2)}=\sum_{m\ge0}e^{-a[(m+1)^2-1]}
=e^a\sum_{k\ge1}e^{-ak^2}
=\frac{e^a}{2}\bigl(\theta_3(0,e^{-a})-1\bigr).
\]
At `s*=2.1225989508054867...`, `a≈3.003619...`, the `m=0` term is `1`, the `m=1` term is `e^{-3a}≈δ−...`, and the `m=2` term `e^{-8a}≈3.7e-11` shifts the root relative to `sqrt(a_*/2)` by `3.538e-8`. The 80-digit bisection in `checks.py` uses `a≥3` and sums `m` up to 30 (`term<1e-75`), giving certified bracket width `<1e-66`.

---

## 4. Audit: all-`L` straight-path block-spin equivariance and conventions

Let `Q_b` be the straight-path block map `V_{y,μ}=∏_{j=0}^{L-1}U_{Ly+je_μ,μ}` for `L≥2`, and let `C_k` be the `Z_2^3` centre-twist operator multiplying links of direction `μ` based at the coordinate hyperplane `y_μ=c` by `−1`. The aligned fine hyperplane is `x_μ=Lc`, and it flips exactly the `j=0` factor of each coarse link `V_{y,μ}` with `y_μ=c` (and no other factor), for every `L≥2`. Hence
\[
Q_b\circ C_k^{\rm fine}(Lc)=C_k^{\rm coarse}(c)\circ Q_b,
\]
so the centre projections intertwine, sectorwise power traces match with the same label `e`, and `spec_{\ne0}(T_A(LS)^L)_e=spec_{\ne0}(T_{\mathcal B_LA}(S))_e`, `E_{e,j}^{(N/L,s)}(\mathcal B_LA)=E_{e,j}^{(N,s)}(A)`, for every `L≥2`. This confirms the inherited correction removing the odd-`L` restriction for the straight-path map.

**Convention warning (audited, prevents a false counterexample).** A twist in direction `μ` must be placed on a hyperplane perpendicular to `μ` (`y_μ=c`, links in direction `μ`). Flipping links in a *transverse* direction at a plane `x_ν=c` multiplies a coarse link by `(−1)^L` and gives no twist in the coarse sector for even `L`; it is not the centre-holonomy twist operator. In exact `Z_2` checks: 1D cycles `L=2,3,4`, `S=1,2,3` all verify both holonomy invariance and the aligned hyperplane intertwining; 2D samples `L=2,3` verify the aligned `x_1=0` twist. For block maps using gauge-covariant averages or non-straight paths, this intertwining remains an additional hypothesis, not a consequence of reflection positivity.

---

## 5. Top three concrete attacks on actual 4D Wilson

### Attack A1 - Prove uniform exponential tightness `(U)_s` at small `a>0` (the UV-tail input)

- **Target:** for every `a>0` (or a sequence `a_k↓0`), `sup_N L_{e,N}^{(s)}(a)<∞` along the principal tuning, equivalently uniform Schatten-`p` bounds `sup_N Tr_{H_e}R_{N,s}^{p}<∞` for all `p>0`.
- **Concrete routes:** (i) dominate the exact all-spin finite-torus partition sums by a convergent tail using the adaptive additivity/character-tail majorants (`N_pos` and `η_N` machinery) at the tuned `β_N`, not at fixed `β`; (ii) prove a uniform trace-class/Schatten bound for the exact coarse transfer operators `T_{A_K^{(N_0)}}` on the fixed coarse torus from the RG pushforward; (iii) establish a lower bound `E_{e,j}^{(N,s)}≥c\,j^{2/d_eff}` uniformly in `N` using trial states/character estimates. The exact 2D SU(2) benchmark (Theorem 2: `E_j~c j²`, `(U)` explicit) and 1D/2D `Z_q` exact spectra are the calibration testbeds.
- **Kill test:** fixed-spin truncation fails at `β_N→∞` (mass `O(β^{-3/2})`), so any proof must control all spins; UV pile-up `E_N=N` with multiplicity `e^{3N/4}` shows positivity/reflection positivity/block-spin alone cannot supply `(U)`. If `(U)` fails at some `a>0`, `(CTL)_s` fails unless `(ITC)` also fails; proving both fails is an explicit 4D obstruction.

### Attack A2 - Prove integer-time convergence `(ITC)_s`, then invoke Theorem 1

- **Target:** convergence of the normalized integer-time sector traces `L_{e,N}^{(s)}(m)` (equivalently the eight twisted integer-time traces/torus partition functions) for every `m≥1`, plus `(U)_s` from A1.
- **Concrete routes:** (i) prove fixed-coarse-action compactness `(ALIM)_s`/`(UB)_s` on the fixed coarse torus and use `L=2` sectorwise equivariance to convert `(CTL)_s` into convergence of coarse action traces at fixed coarse spacing; (ii) use constructive RG/cluster expansion for integer-time partition functions on the tuned torus (integer `m` avoids fractional-power interpolation and only needs periodic time extents `mT_N`); (iii) combine the exact slab/twisted free-energy dictionary with Theorem 1: under `(U)`, convergence of all twisted integer-multiple free energies is equivalent to `(CTL)_s`.
- **Kill test:** oscillating integration constant (`σ_N∈{1,2}` in the exact 2D SU(2) tuned family) kills `(ITC)` and `(CTL)` by two subsequential limits; a fixed-`β` or fixed-strong-coupling escape has a valid `(CTL)` zero limit but trivial `(P)`. Theorem 1 shows there is no remaining gap between `(U)+(ITC)` and `(CTL)`; any failure must be in `(U)` or `(ITC)`.

### Attack A3 - Separate `(P)`/`(FV-LIM)` from `(B_tun)`: prove infinite atoms or accept escape

- **Target:** under `(CTL)_s`, show every sector's limit counting measure has infinitely many atoms (`(P)`), hence `(FV-LIM)_s`; or construct a 4D principal-tuned finite-atom limit (which would disprove `(P)` but not necessarily `(CTL)` or `(B_tun)`).
- **Concrete routes:** prove a lower bound on the number of levels `#{j:E_{e,j}^{(N,s)}≤M}≥cM^α` (or `lim_{t↓0}L_{e,∞}(t)=∞`) from variational trial states/glueball towers, or from an exact small-`t` asymptotic of the limit; test on exact 2D SU(2) (`E_j~j²`, infinite atoms), exact 2D `Z_2` tuned/strong-coupling escape, and 3D finite-group strong-coupling expansions. Note `(B_tun)` needs only one-time trace and is strictly weaker; `(P)` is not needed to prove `(B_tun)`.
- **Kill test:** at `β=0` and fixed strong coupling 4D Wilson has total escape with `(CTL)` zero limit; low-level convergence without UV control fails `(CTL)` and `(P)`. A finite-atom `(CTL)` limit would show `(P)` fails dynamically, while a divergent low-`t` trace at fixed `s` would obstruct `(P)` but not a single-time `(B_tun)` bound.

---

## 6. External context and credits (no external 4D input)

No external theorem/estimate closes or directly bounds actual 4D Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, or `(B_tun)`. Clay status: **unsolved**. Context only, with licences: October 2026 `yang-mills-group/YM` package pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0) is existence-only (no unique infinite-volume limit, no mass gap); Shoal `shoal/yang-mills-mass-gap` issues #8/#11; Alpöge-Sussman (no licence, cite only); KITP statements 3-4; Goldstein-Guevara 3D abelian Higgs (`marikgoldstein/qed3-mass-gap`, Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0) and `scottnarmstrong/balaban-lean` (Apache-2.0); Francescato 3D SU(2) (Hexagon 2612.00919v3/2612.03348v2, CC-BY-4.0); Piazza-Shen (2610.35286), Shen (2611.39042), Nissim (2510.22788), Misumi (2612.00849), Aronow-Lopatto (2610.00512v1); rStation preprints, arhancanli/yang-mills-mass-gap, Yi Yu Zenodo 25530047 (cite only; no licence/terms); Smith Zenodo 24094979, One Cube 2610.00341v7, da Silva Jr Zenodo 25508176 (MIT), and conditional purity-bootstrap lineage (an external public claim Haldane, Grover arXiv:2611.07400). All external claims are lower-dimensional, strong-coupling/fixed-spacing, conditional with open seeds, or statement/verification infrastructure; none substitutes for a 4D Wilson estimate.

---

## 7. Final labels

- **Theorem 1 (`(CTL)_s ⇔ (U)_s∧(ITC)_s`) and corollaries:** `PROVED` (abstract positive trace-class spectra; sectorwise; sharpness examples `COUNTEREXAMPLE`).
- **Theorem 2 exact identities (`E_{1/2}=2σs`), tuning expansion, and fixed-`j` `O(N^{-4})` rate:** `PROVED` (classical Bessel/Hankel remainder); numerical table and certified `s*` interval: `NUMERICAL`/certified (`checks.py`, 81 PASS / 0 FAIL).
- **2D SU(2) `(CTL)_s`/`(P)` benchmark and all-`L` straight-path equivariance audit:** `PROVED` (finite exact/standard Bessel and exact `Z_2` enumeration; non-straight map caveat stated).
- **Actual 4D principal-tuned `(CTL)_s`, `(P)`, `(FV-LIM)_s`, `(RG-LIM)_s`, `(B_tun)`, Smith `E`, Clay mass gap:** **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
