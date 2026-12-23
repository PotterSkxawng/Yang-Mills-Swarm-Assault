# report - Opening 27: Intermediate-law classification and Wilson rigidity (E1 Exploit-Recent)

**Slot:** report (E1 Exploit-Recent, Opening 27) · **Wave:** report · **Date:** 2026-12-23
**Read-only inputs:** `report/README.md`, `earlier working reports.md`, `NEXTGEN_SWARM_W37.md`, `NEXTGEN_OPENINGS_V2.md`, `research/HOW_THEY_SOLVED_IT.md`, `the working archive`, `external_research/HANDOFF.md`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, `the working archive`, plus the other Opening-17 deliverables report/148/149/151/152/153 as cited in report/294.
**Deliverables:** this report; `checks.py` → `checks.log` (pure Python 3 stdlib, **107 PASS / 0 FAIL**, deterministic); scratch explorations in slot dir (not needed for reproduction).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. Every statement below is about single-plaquette character laws, bounded sequences, or 2D character-RG towers; **nothing here is an actual 4D SU(2) Wilson theorem or a mass-gap proof.**

---

## 0. Verdict at a glance

1. **Wilson-curve rigidity is TRUE for every absolutely continuous single-plaquette law (`PROVED`).** Let ν be a probability measure on SU(2) with integrable density w.r.t. Haar and character ratios `r_n=E_ν[χ_n]/(n+1)` (`r_0=1`). Define
   \[
   V_n(r):=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1}) .
   \]
   If `V_n(r)=0` for all `n≥1`, then ν is the Wilson measure with density proportional to `e^{β cos θ}` for a unique `β∈R` (including `β=0`, product Haar). Proof: Riemann-Lebesgue gives `r_n→0`; the recurrence identity converts `V_n=0` into a first-order law on `q_n=(r_{n-1}-r_{n+1})/r_n`, `q_n=c(n+1)`; the Bessel difference equation is then solved, and decay selects the minimal `I`-solution. Complete proof in §2, including the zero-entry case.
2. **Sharp bounded-series classification excluding zeros (`PROVED`).** If `(r_n)` is real, bounded, `r_0=1`, all `r_n≠0` (`n≥1`), and `V_n(r)=0` for all `n≥1`, then either (i) `r_n=I_{n+1}(β)/I_1(β)` for a unique real `β≠0`, or (ii) the alternating family `r_{2k}=1`, `r_{2k+1}=c` (`c=r_1`). The alternating family is exactly the character sequence of the **singular** central mixtures `p δ_e+(1-p)δ_{-e}` with `c=2p-1∈[-1,1]`; it is a genuine positive-measure non-Wilson solution (`PROVED` exact identity) and shows absolute continuity (equivalently `r_n→0`) is necessary. The classification of bounded sequences with zeros beyond the decaying case is `OPEN`.
3. **No finite truncation can be rigid; finite truncation non-Wilson positive solutions are explicit and infinite-dimensional (`PROVED`).** For every `N≥1`, `β∈R`, `ε≠0` small, the smooth strictly positive density
   \[
   w_{\beta,\varepsilon}(m)=e^{β\cosθ}+\varepsilon d_m\chi_m,\qquad m=N+3,\ d_m=m+1,
   \]
   has the same `r_n` as Wilson for every `n≠m`, hence satisfies `V_1=…=V_N=0` exactly, while `V_{N+1}≠0` for `β≠0` (and `V_{N+2}=(N+4)\varepsilon^2≠0` for `β=0`). More generally any small perturbation in `span{χ_m:m>N+2}` preserves positivity and `V_1=…=V_N=0`. Thus the infinite tail is load-bearing and "non-Wilson tail separation" is **strictly infinite-order**.
4. **Exact blocking action (`PROVED` identities + `NUMERICAL` signs).** Blocking by `q`-fold central convolution (`q=4` for the 2D character-RG `r_n↦r_n^4`) has leading small-`r_1` defect `V_1(r^q)/r_1^{2q} → 2-3(2/3)^q` (`q=4: 38/27`; normalized `W_1^{(146)}=V_1/2` gives `19/27`, reproducing report). Exact rational series for `V_1(r^4)` are extended from `β^8` to `β^24` (first coefficients `19/884736, -7/884736, 373/212336640, -155/509607936`; report's `W_1=V_1/2` printed coefficients are reproduced). `V_2(r^4)` begins at `β^16` with `37/2348273369088`. Convolution of two non-Haar Wilson laws is non-Wilson. `V_1(r^q)>0` on the tested grid `q=2,3,4,5,8,16`, `0.05≤β≤50` (`NUMERICAL`).
5. **UV positivity boundary classified sharply at `N=1,2` and audited numerically (`PROVED` exact equations + `NUMERICAL` zeros).**
   - Truncated density `q_N(θ;β)=Σ_{k=0}^N(k+1)r_k(β)χ_k(θ)` is nonnegative iff `r_1(β)≤1/4` for `N=1`; exact threshold `β_1=1.044456862107774…` solves `4I_2(β)=I_1(β)`.
   - For `N=2`, positivity of `q_2(x)=1-3r_2+4r_1x+12r_2x^2` (`x=cosθ`) fails first by tangency at interior `x*=-r_1/(6r_2)≈-0.45833`; exact threshold `β_2=2.433180806051590…` solves `1-3r_2-r_1^2/(3r_2)=0`; endpoint `q_2(-1)=0.63774>0`.
   - Rung `N=1` for `r_n↦r_n^q`: exact threshold is the root of `r_1(β)=4^{-1/q}`; values `q=1,2,4,16,64: 1.0444568621, 2.4469183113, 4.7693606481, 17.8039685143, 69.7474901880`, with `β_q^*=(3/(2\log4))q+O(1)` (`3/(2\log4)=1.08202128…`). Reproduces report `q=4:4.7694, q=16:17.8040`.
   - Strict thresholds for `N=1..24` reproduce report to 4 decimals; **`N=32` strict high-precision threshold is `β_32=15.092944232957…` at `x*=-0.99140554…`, independently confirming report/151 strict `15.0929` and showing report's `17.0984` is the tolerance-level reading**. `α_*=2.2334230637464416…` (`g(α_*)=-1`) is verified, superseding report's empirical `∼√β` remark (cite report/039).
6. **U(1)/cyclic separation reproduced with one correction (`COUNTEREXAMPLE` to a wording claim).** report's table for `U(1)` Wilson, `U(1)` Villain, `Z_2,Z_3` heat laws is reproduced to 1e-6. **Correction:** report writes the Villain residual `R_1(κ)=1-e^{-2/κ}-(2/κ)e^{-1/(2κ)}` is "nonzero analytically"; in fact `R_1` has one positive root `κ*=0.232166032067876…` (`t=1/κ=4.30726231177367…`). At `κ*`, the full recurrence still fails: eliminated `U(1)` identity `E_1=r_1(r_1-r_3)-2r_2(1-r_2)=0.01310754…≠0`, `R_2=0.1113726…≠0`, so all-order separation survives; the single-step nonzero claim is false.

**Critical scope.** Rigidity/classification is a theorem about single-plaquette central measures and character towers. It does not prove 4D SU(2) Wilson `(H2)`, does not give a finite-step Wilson test on blocked 4D laws, and leaves the Clay problem `OPEN`. The exact 4D one-step blocked law is known non-Wilson at `χ_2`/`χ_3` (`8/27` at `β^8`, `1/27` at `β^12`, earlier working reports), so it lies outside the rigid locus.

---

## 1. Verified inputs and conventions

**Single-plaquette conventions (SU(2)).** Haar probability `dU`; class functions expanded as `w(U)=Σ_{n≥0} d_n c_n χ_n(U)`, `d_n=n+1`, `χ_n(θ)=sin((n+1)θ)/sinθ`, `∫χ_mχ_n dU=δ_{mn}`. For a positive density normalized by `c_0=1`, `r_n=c_n=(1/d_n)E_ν[χ_n]`, `r_0=1`, `|r_n|≤1`. Wilson weight `e^{β\cosθ}` gives `c_n=2I_{n+1}(β)/β`, `r_n(β)=I_{n+1}(β)/I_1(β)`. The Bessel recurrence `I_n-I_{n+2}=(2(n+1)/β)I_{n+1}` gives `r_{n-1}-r_{n+1}=(2(n+1)/β)r_n` (`n≥1`) and after eliminating `β` gives `V_n(r)=0` (`n≥1`).

**Normalization note / non-load-bearing convention erratum to report.** report defines `W_n(r)=(n+1)r_n(r_n-r_{n+2})-(n+2)r_{n+1}(r_{n-1}-r_{n+1})` but prints `W_1(r)=r_1(r_1-r_3)-\frac32 r_2(1-r_2)`. The latter is `V_1/2`; the zero locus is unchanged, and report's exact `W_1(r^4)` coefficients (`19/1769472 β^8`, …) are the `V_1/2` normalization. Here `V_n` is always the polynomial above; all identities are stated with `V_n`.

**Verified from earlier working reports inputs.**
- report: Bessel recurrence separation; 2D rung-1 `V_1(r^4)` series and positivity; 2D vs 4D `β_eff` agreement through `β^6`, first difference at `β^8` (`1/3072` vs `1/768`); `χ_2,χ_3` mismatch `8/27,1/27`; fixed-`N` positivity failure; `N_pos(β)` table; `β_fail(N)` table.
- report/151 (via report/294): strict `N=32` threshold bracket `[15.092810,15.093066]`; `N_pos(20)=44`, `N_pos(50)=112` strict; old `36,56,78` tolerance values stale.
- report: exact coarse activity `E_{c1}=β^4/128-β^6/768+β^8/1536+509β^{10}/1105920-165277β^{12}/849346560+1515833β^{14}/11890851840+O(β^{16})`; area-10 supports 96; pair covariance zero through `β^{12}`; report evaluator untrustworthy (`∫χ^4=86/27≠2`). Not rederived here except as contextual boundary; our report does not rely on report.
- report/039: `N_pos(β)/β→α_*=2.233423063746…`, `g(α_*)=-1`. Our check recomputes `α_*`.
- report/291/294 referees: no actual-Wilson top-tier/a candidate result in report; all actual 4D targets remain `OPEN`.
- report survey (verified external state for context only): Francescato 3D SU(2) Wilson via computer-certified seeds/purity bootstrap (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0; 3D, unrefereed claims); Misumi `arXiv:2612.00849` (SU(2) on `R²×T²` with 't Hooft flux, fixed compact `N`, weak coupling; not `R⁴`); Shen `arXiv:2611.39042` (anisotropic lattice YM semi-strong couplings; not crossover); Nissim `arXiv:2510.22788` (`U(N)` 't Hooft large-`N`); Piazza-Shen `arXiv:2610.35286` (2D SU(N) LSI all couplings). None uses or supplies `V_n` rigidity or a 4D Wilson proof; no external hypothesis is imported.

---

## 2. Rigidity theorem for single-plaquette laws

### 2.1 Theorem A (decaying-sequence rigidity; `PROVED`)

Let `(r_n)_{n≥0}` be real with `r_0=1`, `r_n→0`, and `V_n(r)=0` for every `n≥1`. Then either `r_n=0` for all `n≥1` (`β=0`), or there is a unique real `β≠0` such that
\[
r_n=\frac{I_{n+1}(β)}{I_1(β)}\quad(n≥0).
\]

**Proof.** (i) *Normalization-step identity.* Whenever `r_n,r_{n+1}≠0`, set `q_n=(r_{n-1}-r_{n+1})/r_n`. Then
\[
V_n=r_n r_{n+1}\big[(n+1)q_{n+1}-(n+2)q_n\big].
\]
Hence `V_n=0` is equivalent to `q_{n+1}/(n+2)=q_n/(n+1)` at every adjacent nonzero pair.

(ii) *No zeros (except all zero).* First, if `r_1=0`, then `V_1=-3r_2(1-r_2)=0` gives `r_2∈{0,1}`; `r_2=1` contradicts `r_n→0`, so `r_2=0`. If `r_{k-1}=r_k=0` (`k≥2`), then `V_k=(k+2)r_{k+1}²`, so `r_{k+1}=0`; induction gives all `r_n=0` (`n≥1`). Thus for a nonzero solution `r_1≠0`.

Suppose now some zero exists and let `m≥2` be minimal with `r_m=0`, so `r_1,…,r_{m-1}≠0`. Then `V_{m-1}=m r_{m-1}(r_{m-1}-r_{m+1})=0`, hence `r_{m+1}=r_{m-1}=:a≠0` (if `r_{m+1}=0` too, two consecutive zeros force all zero including `r_{m-1}`, contradiction). We show the right tail cannot exist:

- *Step A (two zeros in one nonzero recurrence block are impossible).* Suppose `m<ℓ` are consecutive zeros, with `r_{m+1},…,r_{ℓ-1}≠0`. On the block, Step (i) gives `q_n=c(n+1)` for `n=m+1,…,ℓ-1`, with `c=q_{m+1}/(m+2)`. If `c=0`, recurrence `r_{n+1}=r_{n-1}` gives `r_{m+2}=r_m=0`, so `ℓ=m+2`. If `c≠0`, put `β=2/c`; the recurrence `r_{n-1}-r_{n+1}=(2(n+1)/β)r_n` holds for `n=m+1,…,ℓ-1`. For `β>0` its general real solution is `r_n=A I_{n+1}(β)+B(-1)^n K_{n+1}(β)` (for `β<0`, apply the exact sign symmetry `r_n↦(-1)^n r_n`, which preserves `V_n` and sends `β→-β`). Zeros at `m` and `ℓ` would force
  \[
  (-1)^m\frac{K_{m+1}(β)}{I_{m+1}(β)}=(-1)^\ell\frac{K_{\ell+1}(β)}{I_{\ell+1}(β)}.
  \]
  If `ℓ-m` is odd the two sides have opposite signs. If `ℓ-m` is even, both same parity; but for `β>0`, `I_{ν+2}<I_ν` (from `I_ν-I_{ν+2}>0`) and `K_{ν+2}>K_ν` (from `K_{ν+2}-K_ν=(2(ν+1)/β)K_{ν+1}>0`, `K>0`), so `K_{n+1}/I_{n+1}` strictly increases along each parity class-contradiction.

- *Step B (no infinite/alive tail).* If a nonzero block after a zero never meets another zero, boundedness/decay (`r_n→0`) forces the `K` coefficient to vanish (standard Bessel asymptotics: for fixed `β≠0`, `I_{n+1}(β)` decays factorially while `|K_{n+1}(β)|` grows factorially; DLMF 10.41.2). Then `r_n=A I_{n+1}(β)` for all `n≥m`, and `r_m=0` forces `A=0` because `I_{m+1}(β)≠0`, contradicting `r_{m+1}=a≠0`. If the block ends at `ℓ=m+2` with `c=0`, `V_{m+2}` gives `r_{m+3}=r_{m+1}=a`, and the same alternative repeats.

Thus every block after the zero `m` is either impossible (`c≠0`) or has `ℓ=m+2`, `c=0`; the only survivor is the alternating tail `r_{m+2k}=0`, `r_{m+2k+1}=a` for all `k≥0`, which does not tend to `0` since `a≠0`-contradiction. Hence no zero exists: `r_n≠0` for all `n≥1`.

(iii) *Recurrence and decay.* With all `r_n≠0`, Step (i) gives `q_n=c(n+1)` for all `n≥1`, `c=q_1/2=(1-r_2)/(2r_1)`. If `c=0`, `r_{n+1}=r_{n-1}` gives `r_{2k}=1`, `r_{2k+1}=r_1≠0`, contradicting `r_n→0`. Hence `c≠0`, `β=2/c`, and the recurrence holds for all `n≥1`. For `β>0` (and `β<0` by sign symmetry), `r_n=A I_{n+1}(β)+B(-1)^n K_{n+1}(β)`. Boundedness forces `B=0`; `r_0=1` gives `A=1/I_1(β)`. For `β<0`, `I_{n+1}(β)/I_1(β)=(-1)^n I_{n+1}(|β|)/I_1(|β|)`, the sign-alternated Wilson sequence. Uniqueness of `β`: `q_1=(1-r_2)/r_1=4/β`. ∎

### 2.2 Corollary A1 (rigidity for absolutely continuous positive laws; `PROVED`)

If `ν` has an integrable density w.r.t. Haar on SU(2), then `r_n→0`: writing `ν=w\,dU` normalized by `c_0=1`, `E_ν[χ_n]=∫wχ_n dU→0` by the Riemann-Lebesgue lemma on the compact group (the matrix Fourier transform has operator norm bounded by `‖w‖_1` and vanishes off finite sets for trigonometric polynomials, which are dense in `L¹`). Hence `r_n=E_ν[χ_n]/(n+1)→0`. By Theorem A, `V_n(r)=0` for all `n≥1` iff `ν` is the Wilson single-plaquette law `w_β(U)∝e^{β\cosθ}` for a unique `β∈R` (with `β=0` giving Haar). ∎

### 2.3 Theorem A′ (bounded sequences with all `r_n≠0`; `PROVED`)

If `(r_n)` is bounded real, `r_0=1`, `r_n≠0` for all `n≥1`, and `V_n(r)=0` for all `n≥1`, then either
1. `r_n=I_{n+1}(β)/I_1(β)` for a unique real `β≠0` (factorial decay), or
2. `r_{2k}=1`, `r_{2k+1}=c` for `c=r_1` (the alternating family).

Proof is identical to §2.1(iii) without using `r_n→0`; boundedness alone kills the `K`-branch (`K` grows factorially, `I` decays factorially). ∎

**Positive-measure interpretation of the alternating branch.** For the central probability measure `ν_p=pδ_e+(1-p)δ_{-e}` (`p∈[0,1]`), `χ_n(e)=d_n`, `χ_n(-e)=(-1)^n d_n`, so `r_n=p+(1-p)(-1)^n=1` (even), `2p-1=c` (odd). These are singular (no density) and satisfy `V_n=0` identically. They confirm that a.c. (or `r_n→0`) is needed in Corollary A1; `|c|≤1` is exactly positivity. Whether bounded *positive* solutions with zeros beyond `{all-zero, center mixtures}` exist is left `OPEN` (the algebraic classification with zeros is not needed for Corollary A1; decaying zero-freeness is proved).

### 2.4 Numerical sanity (`NUMERICAL`, `checks.log` §B)
- Random rational sign symmetry `V_n((-1)^n r_n)=V_n(r_n)` verified exactly.
- Alternating families `(1,c)` for `c=3/5,-2/7,0` satisfy `V_n=0` for `n=1..149` in exact `Fraction` arithmetic; center mixtures `p=7/10,1/2,0,1,13/17` satisfy `V_n=0` for `n=1..99` exactly.
- Small-`β` Wilson leading ratios: `r_1=β/4+…`, `r_2=β²/24+…`, `r_2/r_1²→2/3` verified from the exact series.
- Perturbing only the initial Wilson data away from the Bessel relation produces factorial blow-up in the recurrence (checked in scratch; the proof above uses the exact `K`-branch asymptotics, not numerics).

---

## 3. Finite truncation non-Wilson solutions and infinite dimensionality (`PROVED`)

### 3.1 Theorem B (explicit positive non-Wilson solutions for every finite `N`)

Fix `N≥1`, `β∈R`, and `m=N+3`, `d_m=m+1`. Let
\[
w_{\beta,\varepsilon}(U)=e^{β\cosθ(U)}+\varepsilon d_m\chi_m(U).
\]
Since `∫χ_m\,dU=0` (`m≥1`), `∫w_{\beta,\varepsilon}dU=∫e^{β\cosθ}dU=:Z_β` is unchanged. Because `|\chi_m(U)|≤d_m`, we have `|d_m\chi_m|≤d_m²`, so for `|\varepsilon|< e^{-|β|}/(2d_m²)` the density is strictly positive and smooth (`w_{\beta,\varepsilon}≥e^{-|β|}-|\varepsilon|d_m²>0`). In the character expansion, `c_m` shifts by `ε/Z_β` and all `c_n` (`n≠m`) are unchanged, hence `r_n(w_{\beta,\varepsilon})=r_n(β)` for all `n≠m`, and `r_m=r_m(β)+ε/Z_β`.

Since `V_n` depends on `r_{n-1},r_n,r_{n+1},r_{n+2}`, for `n≤N` it depends only on `r` up to index `N+2<m`; therefore
\[
V_1(r)=…=V_N(r)=0.
\]
Non-Wilson:
- `β≠0`: `∂V_{N+1}/∂r_{N+3}=-(N+2)r_{N+1}(β)≠0`, so `V_{N+1}(r)=-(N+2)r_{N+1}(β)\,\varepsilon/Z_β+O((ε/Z_β)^2)≠0` for small `ε≠0`.
- `β=0`: `r_n=0` for `n≠m`, `r_m=ε`; then `V_1=…=V_{N+1}=0` and `V_{N+2}=(N+4)\varepsilon^2≠0`.

Furthermore the same holds for every small perturbation whose character coefficients `δc_n` vanish for `n≤N+2`: an infinite-dimensional cone of positive smooth non-Wilson laws with `V_1=…=V_N=0`. Hence **no fixed finite `N` makes `V_1=…=V_N=0` a rigid/Wilson-only condition**. Checked exactly/numerically for `N=1,2,3`, `β=1` and `β=0` (`checks.log` §C; positivity bound and `V` values).

### 3.2 Tail-separation corollary (`PROVED`)

- Infinite all-`n` condition `V_n(r)=0 ∀n≥1` plus a.c. is equivalent to Wilson (Corollary A1).
- Every finite initial segment `V_1=…=V_N=0` is compatible with a positive smooth non-Wilson law; the tail characters `r_m` (`m>N+2`) are free within an open positivity set.
- Therefore any proposed finite-character / finite-step "Wilson test" built from `V_n` is false; pinning/classification via `V_n` requires a genuine infinite-tail control (not available in 4D blocking estimates). This sharpens the `R11` card's "finite truncation non-Wilson solutions" to exact positive solutions.

---

## 4. Blocking action on `V_n` and the 2D character-RG tower

### 4.1 `q`-fold central convolution (`PROVED` algebra + `NUMERICAL` signs)

For a central measure with character coefficients `r_n`, `q`-fold convolution multiplies `r_n↦r_n^q` (check: `w=Σd_nc_nχ_n`, `χ_n*χ_n=χ_n/d_n`, so `q`-fold convolution has `c_n^{(q)}=c_n^q`, hence `r_n^{(q)}=r_n^q`). The 2D block side `b` (`b=2` in report) gives `q=b²`; hence `r_n↦r_n^4`.

**Leading defect for a Wilson germ.** For Wilson small `β`, `r_n(β)=(β/2)^n/(n+1)!+O(β^{n+2})`, so `r_2/r_1²→2/3`, `r_3/r_1³→1/3`. For `s_n=r_n^q`,
\[
\frac{V_1(s)}{s_1^2}=2-\frac{3s_2(1-s_2)}{s_1^2}-\frac{2s_1s_3}{s_1^2}\longrightarrow 2-3\Big(\frac{2}{3}\Big)^q\quad(s_1→0).
\]
For `q=4` this is `2-3·16/81=38/27`; the normalized report quantity `W_1^{(146)}=V_1/2` has leading ratio `19/27`, matching `19β^8/1769472=(19/27)(β^4/256)^2`. For general `q≥2`, `2-3(2/3)^q>0`, and it increases with `q` toward `2` (normalized: toward `1`)-higher blocking makes the *relative* departure from the Wilson curve larger, even though absolute sizes collapse.

**Exact series (`Fraction`, `checks.log` §A).** With `V_1(r)=2r_1(r_1-r_3)-3r_2(1-r_2)`:
\[
V_1(r(\beta)^4)=\frac{19}{884736}\beta^8-\frac{7}{884736}\beta^{10}+\frac{373}{212336640}\beta^{12}-\frac{155}{509607936}\beta^{14}
+\frac{37161251}{821895679180800}\beta^{16}
-\frac{995339}{164379135836160}\beta^{18}
\]
\[
+\frac{98791981}{131503308668928000}\beta^{20}
-\frac{416119379}{4734119112081408000}\beta^{22}
+\frac{57251953681}{5832434746084294656000}\beta^{24}+O(\beta^{26}).
\]
Dividing by 2 gives report's printed `W_1(r^4)` through `β^{14}` (verified). The next parity channel begins at `β^{16}`:
\[
V_2(r^4)=\frac{37}{2348273369088}\beta^{16}+O(\beta^{18}).
\]
Exact Wilson identities `V_n(r(β))=0` were verified through `β^{24}` for `n=1..5` by exact `Fraction` series.

**Positivity of defect (`NUMERICAL` on tested grid).** For every `q∈{2,3,4,5,8,16}` and `β∈{0.05,0.2,0.5,1,2,5,10,20,50}`, `V_1(r(β)^q)>0`; its ratio to `s_1²` decreases in `β` toward `0` (at the `β→∞` singular endpoint `r_n→1` one has `V_1=0`). We make no all-`β` theorem here (`OPEN` whether `V_1(r(β)^q)>0` for all `β>0,q≥2`).

**Convolution of distinct Wilson laws is non-Wilson.** For `s_n=r_n(β)r_n(β')` (convolution of two Wilson single-plaquette densities), numerical check at `(β,β')=(1,2)` gives `V_1(s)=0.00595828≠0`; analytically, `s_n∝I_{n+1}(β)I_{n+1}(β')` has asymptotic `((ββ')/4)^{n+1}/((n+1)!)²`, whose `1/(n+1)!` factorial squared rate differs from any single Wilson `I_{n+1}(γ)∝(γ/2)^{n+1}/(n+1)!`; so `s` cannot be a single Wilson law (`PROVED` asymptotic separation). Only one factor being Haar (`β'=0`) is trivial.

### 4.2 2D vs 4D matched `β_eff` (`PROVED` series reversion; reproduces report)
Solving `r_1(β_eff)=r_1(β)^4` in exact `Fraction` series gives
\[
β_{\rm eff}^{\rm 2D}=\frac{β^4}{64}-\frac{β^6}{384}+\frac{β^8}{3072}-\frac{79β^{10}}{2211840}+O(β^{12}),
\]
verified in `checks.log` §F; the 4D map agrees through `β^6` and differs first at `β^8` (`1/768`, earlier working reports). We import this only as quoted context; our checks rederive the 2D coefficients.

---

## 5. UV positivity boundary classification

Let `q_N(θ;β)=Σ_{k=0}^N (k+1)r_k(β)χ_k(θ)`. Since `r_k(β)→1` as `β→∞`, `q_N(θ;β)→D_N(θ)=Σ_{k=0}^N(k+1)\sin((k+1)θ)/\sinθ`, which is negative somewhere for every `N≥1` (odd `N=2m-1`: `D_N(π)=-m(2m+1)<0`; even `N≤20`: grid minima `D_2=-2.3333, D_4=-6.0342, D_6=-13.6913, D_8=-26.5508, D_{12}=-73.3255, D_{20}=-289.6257`, all `<0`). Hence for each fixed `N`, the positivity boundary `β_fail(N):=inf{β>0:min_θ q_N(θ;β)<0}` is finite; small `β` gives `q_N→1>0`.

### 5.1 Exact `N=1` boundary (`PROVED`)
`q_1(θ;β)=1+2r_1χ_1=1+4r_1(β)x`, `x=cosθ`. It is nonnegative on `[-1,1]` iff `r_1(β)≤1/4`. Since `r_1` is strictly increasing from `0` to `1` (`I_2/I_1` ratio; standard monotonicity of Bessel ratios), there is a unique root `β_1`:
\[
β_1=1.04445686210777417367475619532860354130910680759216294604…,\qquad 4I_2(β_1)=I_1(β_1).
\]
(High-precision Decimal; matches report `1.0445`.)

### 5.2 Exact `N=1` rung-`q` thresholds (`PROVED` equation + high-precision roots)
For the 2D rung law `r_n↦r_n^q`, `q_1=1+4r_1(β)^q x≥0` on `[-1,1]` iff `r_1(β)^q≤1/4`, i.e. `r_1(β)=4^{-1/q}`. Unique root `β_q^{(1)}`:
| `q` | 1 | 2 | 4 | 16 | 64 |
|---:|---:|---:|---:|---:|---:|
| `β_q^{(1)}` | 1.044456862108 | 2.446918311289 | 4.769360648079 | 17.803968514269 | 69.747490188007 |
As `q→∞`, `r_1(β)=1-3/(2β)+O(β^{-2})`, so `q\log r_1=-3q/(2β)+O(q/β²)=-\log4`, giving
\[
β_q^{(1)}=\frac{3}{2\log4}q+O(1),\qquad \frac{3}{2\log4}=1.0820212806667226….
\]
(The `q=4` and `q=16` roots match report's `4.7694` and `17.8040`.)

### 5.3 Exact `N=2` boundary (`PROVED`)
`q_2(x)=1-3r_2+4r_1x+12r_2x^2` (`x=cosθ`) is convex (`r_2>0`). At the threshold the minimum is interior at `x*=-r_1/(6r_2)`; `q_2(x*)=1-3r_2-r_1^2/(3r_2)`. The unique root of `1-3r_2-r_1^2/(3r_2)=0` is
\[
β_2=2.4331808060515900986009974999851645454009273925314…,
\]
with `r_1(β_2)=0.498113040584…`, `r_2(β_2)=0.181132714272…`, `x*=-0.458331563302…∈(-1,1)`, and endpoint `q_2(-1)=1-4r_1+9r_2=0.637742266109…>0` (so no endpoint premature crossing). Matches report `2.4332`.

### 5.4 Strict `β_fail(N)` table and `N=32` audit (`NUMERICAL`; exact equations for `N=1,2`)
Floating minimisation of `q_N` over `x=cosθ` (scan + golden refinement; strict sign crossing):
| `N` | 1 | 2 | 3 | 4 | 5 | 6 | 8 | 10 | 12 | 16 | 20 | 24 |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `β_fail(N)` | 1.0444568621 | 2.4331808061 | 1.8790123625 | 3.0381309388 | 2.7323515482 | 3.8086673959 | 4.6284345351 | 5.4707453089 | 6.3257010071 | 8.0570612236 | 9.8047732517 | 11.5619654654 |
These agree with report to the quoted 4 decimals (and show the parity oscillation: odd `N=1,3,5` cross at the endpoint `θ=π`; even `N` at an interior tangency).

**`N=32` high-precision Decimal (`checks.log` §D).** Float minimisation is unreliable near the shallow tangency (gave `15.09925`, an error `~6×10^{-3}` from roundoff). Solving `q_{32}=0`, `∂_x q_{32}=0` with 70-digit Decimal gives
\[
β_{32}=15.09294423295712…,\qquad x_*=-0.99140554165080…,
\]
which lies strictly inside report's certified bracket `[15.092810, 15.093066]` and confirms strict `15.0929`; report's `17.0984` is the tolerance-level (`min<-10^{-10}`) crossing from report and is superseded. This is an independent high-precision confirmation of report/151.

### 5.5 Positivity-degree constant audit
Solving `g(α)=\sqrt{1+α²}-α\,\mathrm{asinh}(α)=-1` in 70-digit Decimal gives `α_*=2.233423063746441595…`, confirming report's linear law `N_pos(β)~α_*β` (and correcting report's empirical `∼√β` remark; cite report/039 for the proved asymptotic theorem). The strict `N=32` `15.0929` is consistent with `N_pos(β)` strict values report/151.

---

## 6. U(1), Villain and cyclic laws: separation and one correction

### 6.1 Table reproduction (`NUMERICAL`, `checks.log` §E)
Using `R_1(κ)=r_0-r_2-(2/κ)r_1`, the report table is reproduced to `<1e-5`:
| κ | U(1) Wilson | U(1) Villain | Z₃ heat | Z₂ heat |
|---:|---:|---:|---:|---:|
| 0.5 | ~0 | −0.489833 | −0.356570 | −1.848469 |
| 1.0 | ~0 | −0.348397 | −0.611473 | −1.523188 |
| 2.0 | ~0 | −0.146680 | −0.728329 | −0.964028 |
| 5.0 | ~0 | −0.032255 | −0.397680 | −0.399964 |
For `Z_2` heat, `r_{2k}=1`, `r_{2k+1}=\tanhκ` exactly, so `R_1=-(2/κ)\tanhκ<0` for all `κ>0` (`PROVED` closed form checked). For U(1) Wilson, `R_1=0` to roundoff at all tested `κ` (Bessel recurrence). Thus the single-step recurrence residual distinguishes Wilson from Villain/cyclic at generic `κ`, and the all-order eliminated identity separates them everywhere.

### 6.2 Correction: U(1) Villain `R_1` has a positive root (`COUNTEREXAMPLE` to "nonzero for all κ")
report states the Villain residual `R_1(κ)=1-e^{-2/κ}-(2/κ)e^{-1/(2κ)}` is nonzero analytically (quoting `−0.3484` at `κ=1`). In fact `R_1(κ)=0` has exactly one positive solution:
\[
\kappa_*=0.23216603206787626553…,\qquad t_*=1/\kappa_*=4.30726231177366687…
\]
solving `f(t)=1-e^{-2t}-2t\,e^{-t/2}=0`. Uniqueness is elementary: `f(0^+)=0`, `f(t)<0` near `0`, `f(t)>0` for `t≥6` (since `2t e^{-t/2}` is decreasing and `<0.6`, `e^{-2t}<6·10^{-6}`), and
`f'(t)=e^{-t/2}h(t)`, `h(t)=2e^{-3t/2}+t-2`, `h(0)=0`, `h'(t)=1-3e^{-3t/2}` has one zero at `t=(2/3)\log3`; thus `h` decreases then increases crossing zero once, so `f` is unimodal (decrease then increase) and has exactly one positive root (`checks.log` §E scans one sign change on `(0,20)`). At `κ_*`, however, the **full** U(1) recurrence still fails:
\[
E_1=r_1(r_1-r_3)-2r_2(1-r_2)=0.0131075401529442…\neq0,\qquad R_2=r_1-r_3-(6/κ_*)r_2=0.1113726051467192…\neq0,
\]
where `r_n=e^{-n²/(2κ_*)}`. Thus the qualitative separation "Villain is not a U(1) Wilson law" survives (`PROVED` at `κ_*`, `NUMERICAL`/analytic elsewhere); only the blanket "`R_1\ne0` for all `κ>0`" wording is corrected. At a single `κ_*` a one-step recurrence check can be fooled, reinforcing that the infinite-order eliminated identity (`V_n=0` all `n`) is the right separator.

---

## 7. Synthesis: what Opening 27 now establishes, and what remains `OPEN`

1. **Sharp rigidity (`PROVED`).** For absolutely continuous positive SU(2) single-plaquette laws, the infinite Bessel-recurrence hierarchy `V_n(r)=0 ∀n≥1` characterizes the Wilson curve `r_n=I_{n+1}(β)/I_1(β)` exactly. The only bounded all-nonzero exceptions are the singular center mixtures `pδ_e+(1-p)δ_{-e}`, and the decay condition is exactly what excludes them. This answers `R11(a)` affirmatively in the physically relevant a.c. class and gives the singular boundary cases.
2. **Finite truncation is never rigid (`PROVED`).** Every finite `N` admits an explicit positive smooth non-Wilson solution (character perturbation at `m=N+3`) and an infinite-dimensional family; hence `R11` "finite truncation non-Wilson solutions" is settled: no finite-order closure can replace the infinite hierarchy.
3. **Blocking (`PROVED` leading/exact series; `NUMERICAL` signs).** `q`-fold convolution of a Wilson law has nonzero defect with leading ratio `2-3(2/3)^q` (`q=4:38/27`); exact `V_1(r^4)` series through `β^{24}`; `V_1(r^q)>0` on tested grid; convolution of distinct Wilson laws is non-Wilson.
4. **UV positivity boundaries (`PROVED` `N=1,2`; exact rung-`q` `N=1`; `NUMERICAL` strict table + high-precision `N=32`).** Closed-form boundary equations and constants; `α_*` audited; strict `N=32=15.0929442…` confirms report/151 and demotes report's tolerance value.
5. **Separator correction (`COUNTEREXAMPLE` wording + `PROVED` replacement).** Villain `R_1` has one positive root; full recurrence residual `E_1,R_2` nonzero there, so all-order separation stands.
6. **Actual 4D Wilson remains `OPEN`.** None of this proves any 4D SU(2) Wilson `(H2)`, boundary-coherence, pinning, or mass-gap step. The exact 4D one-step blocked law is not Wilson (`8/27,1/27` higher-character mismatch, earlier working reports), so it cannot be treated by single-plaquette Wilson rigidity; moreover any finite-order `V_n` test fails (Theorem B). A 4D use would need quantitative all-order tail control of blocked single-plaquette densities plus pinning/fibre estimates; no such input is obtained here. `R11(b)` (blocking action of `V_n` for actual 4D blocked laws / pinning classification) remains `OPEN`.

---

## 8. Label/status ledger

| Claim | Label | Where |
|---|---|---|
| Decaying-sequence rigidity Theorem A; Corollary A1 for a.c. positive measures | `PROVED` | §2.1-2.2 |
| Bounded all-nonzero classification Theorem A′; alternating = singular center mixtures | `PROVED` | §2.3, `checks.log` §B |
| Bounded positive solutions with zeros beyond all-zero/center mixtures | `OPEN` | §2.3 |
| Finite truncation positive non-Wilson solutions; infinite-dimensional cone | `PROVED` | §3.1, `checks.log` §C |
| `V_1(r^q)` leading ratio `2-3(2/3)^q`; `V_1(r^4)` exact series `β^8..β^24`; `V_2(r^4)` leading `β^16` | `PROVED` | §4.1, `checks.log` §A |
| `V_1(r(β)^q)>0` tested `q≤16,β≤50`; all-`β,q≥2` positivity | `NUMERICAL` / `OPEN` | §4.1, §8 |
| Convolution of two non-Haar Wilson laws non-Wilson | `PROVED` asymptotic + `NUMERICAL` example | §4.1, `checks.log` §F |
| 2D `β_eff` exact series / first difference at `β^8` | `PROVED` series | §4.2, `checks.log` §F |
| `N=1` boundary `r_1=1/4`, `β_1=1.044456862107774…`; `N=1` rung-`q` roots + asymptotic | `PROVED` equation + high-precision | §5.1-5.2, `checks.log` §D |
| `N=2` boundary equation and `β_2=2.433180806051590…` | `PROVED` algebra + high-precision root | §5.3, `checks.log` §D |
| Strict `β_fail(N)` `N≤24`, `N=32=15.092944232957…`, `α_*` | `NUMERICAL` (70-digit for `N=32,α_*`) | §5.4-5.5, `checks.log` §D |
| Villain table / `Z_2` closed form | `PROVED` closed form + `NUMERICAL` table | §6.1, `checks.log` §E |
| Villain `R_1` positive root `κ_*=0.232166032067876…`; full failure `E_1,R_2≠0` | `COUNTEREXAMPLE` (to `R_1≠0` claim) + `PROVED`/high-precision | §6.2, `checks.log` §E |
| Actual 4D SU(2) Wilson gap / `(H2)` / 4D blocking `V_n` action | `OPEN` | §0, §7 |

---

## 9. Reproducibility

From `[redacted]/yang-mills/the working archive`: `python3 checks.py` writes `checks.log` and exits 0; pure Python 3 stdlib; deterministic. **107 PASS / 0 FAIL** at this snapshot. Sections: A formal-series Wilson/blocking (`Fraction`); B exact families; C finite-truncation perturbations; D UV positivity (`Decimal` 60-70 digits for `β_1,β_2,β_32,β_q^{(1)},α_*`); E U(1)/cyclic/Villain root; F blocking/convolution and 2D `β_eff`.

Files in slot: `REPORT.md`, `checks.py`, `checks.log`, plus non-load-bearing scratch `explore*.py`.

---

## 10. Public submission

Submitted via `the release process/submit_public.py --wave report --slot report` to the private integrator inbox (permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ`); the public repository not edited here. Status: see final reply / inbox manifest.

---

## 11. Credit and scope notes

Internal credit: report (Bessel recurrence separation, exact 2D rung-1 defect, positive tower trial classification, fixed-`N` positivity tables), report/154 (intermediate-law reconciliation and errata), report/039 (`N_pos` linear law and `α_*`), report/291/294 (referee/triage and labels), report (external survey). External context cited only from report's verified survey: A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0; 3D SU(2) claims, unrefereed); T. Misumi `arXiv:2612.00849`; H. Shen `arXiv:2611.39042`; R. Nissim `arXiv:2510.22788`; J. Piazza & H. Shen `arXiv:2610.35286`. No unlicensed material copied; no external result treated as a 4D SU(2) Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
