# report - Certified adaptive character truncation and tail-majorant engine

## 0. Scope and one-line deliverables

This is a reusable exact-rational / directed-Decimal engine and certificate package for SU(2) class-function character truncation, additive tail majorants, polynomial exactness and adaptive schedules, with multi-plaquette and non-Wilson stress tests. It proves:

1. **Exact additive truncation theorem (sharp dual norm) and polynomial exactness** for any normalized L² class-function density on SU(2), with Wilson specialization `η_N = (Σ_{n>N}(n+1)² r_n²)^{1/2}`.
2. **Multi-plaquette telescoping theorem**: for a product of `P` independent plaquettes and any bounded observable depending on `k` plaquette coordinates, error under per-plaquette truncation is `≤ M Σ_{p∈S} ||q^{(p)}−q^{(p)}_{N_p}||_1 ≤ M Σ η_{N_p}`, **volume-uniform in P**; the L¹ constant is sharp, and full-volume observables have the sharp `O(P)` growth. An exact shared-link `2×1` ladder identity shows `η_N²` is the exact partition-function truncation error.
3. **Complete machine-checkable strict positivity certificates** for `N_pos(β)` at `β=5,10,20,30,40,50,60,80,100` via Bernstein subdivision of interval polynomials plus exact negative witnesses for every `m<N_pos` (870 witnesses), including first global positivity certificates at `β=30,40,60,80`.
4. **Certified tail-majorant and adaptive-schedule tables** showing additive `η_N` reaches `N_pos` while multiplicative `δ_N<1` fails at `N_pos` for `β=5,20,30,40,60,80`; certified non-Wilson mixture counterexample to a naive single-component schedule.

All computations are pure Python 3 stdlib; `char_engine.py` uses only `decimal` with outward rounding (`ROUND_FLOOR/CEILING`), `fractions.Fraction`, and integer arithmetic. No floating point enters a certificate decision.

---

## 1. Theorem A - additive truncation and polynomial exactness (exact)

Let `dg` be normalized Haar class measure on `SU(2)`, `χ_n(θ)=sin((n+1)θ)/sinθ=U_n(cosθ)`, so `∫χ_mχ_n dg=δ_mn`. Let a real class-function density `q∈L²(SU(2),dg)` have expansion `q=Σ_{n≥0} c_n χ_n`, `c_0=∫q=1`, and set `q_N=Σ_{n≤N}c_nχ_n` (integral 1; not assumed pointwise positive), `η_N(q)=(Σ_{n>N}c_n²)^{1/2}`.

**Theorem A.**
(a) For every class function `f=Σ f_nχ_n ∈ L²`,
\[
\bigl|E_q[f]-E_{q_N}[f]\bigr|=\Bigl|\sum_{n>N}c_n f_n\Bigr|\le \eta_N(q)\,\|f\|_2.
\]
The constant is the **exact dual operator norm**; it is attained in the limit by `g_N=η_N(q)^{-1}Σ_{n>N}c_nχ_n` (or its finite-degree partial sums). Moreover `||q-q_N||_1≤η_N(q)` since `dg` is a probability measure, and equality in `L¹` is attained by `f=sign(q-q_N)`.
(b) If `f` is a character polynomial of degree `≤N`, then `E_{q_N}[f]=E_q[f]` **exactly**; in particular `E_{q_N}[χ_m]=(m+1)r_m` for `m≤N` and `=0` for `m>N` in the Wilson case.
(c) For the single-plaquette SU(2) Wilson density
\[
q(\theta)=e^{\beta\cos\theta}/c_0=\sum_{n\ge0}(n+1)r_n\chi_n,\quad
r_n=\frac{I_{n+1}(\beta)}{I_1(\beta)},\ c_n=\frac{2I_{n+1}(\beta)}{\beta}=c_0r_n,
\]
one has `c_n=(n+1)r_n`, `η_N=(Σ_{n>N}(n+1)²r_n²)^{1/2}`, and the multiplicative tail is `δ_N=e^\beta Σ_{n>N}(n+1)²c_n`; both satisfy the certified geometric majorants derived from `r_{n+1}/r_n≤β/[2(n+2)]`:
\[
\eta_N^2\le r_{M}^2\Bigl[\frac{(M+1)^2}{1-q^2}+\frac{2(M+1)q^2}{(1-q^2)^2}+\frac{q^2(1+q^2)}{(1-q^2)^3}\Bigr],
\quad M\ge N+1,\ q=\frac{\beta}{2(M+1)}<1,
\]
and the analogous first-moment formula for `δ_N`.

*Proof.* (a) `E_q[f]=∫fq dg=Σ c_nf_n` by Parseval; subtract the finite sum and apply Cauchy-Schwarz. The dual norm on `L²` is `‖q−q_N‖_2=η_N`; evaluate on the normalized tail. `L¹` bound follows from Cauchy-Schwarz and `∫1²dg=1`. (b) Orthonormality leaves only `n≤N`. (c) Standard SU(2) character expansion and Bessel recurrence `I_{n+2}/I_{n+1}≤β/[2(n+2)]`; geometric sum formulas. ∎

---

## 2. Theorem B - multi-plaquette additive truncation (volume-uniform in P)

Let `P` plaquettes carry independent densities `q^{(p)}` (`p=1..P`, possibly distinct non-Wilson laws) with character truncations `q^{(p)}_{N_p}`. Suppose `N_p≥N_pos(β_p)` for Wilson laws (or `q_N≥0` generally), so all `q_N` are probability densities.

**Theorem B (telescoping local bound).** For any bounded observable `F` depending only on plaquette coordinates in a set `S⊂{1,…,P}` with `‖F‖∞≤M`,
\[
\Bigl|E_{\prod_p q^{(p)}}[F]-E_{\prod_p q^{(p)}_{N_p}}[F]\Bigr|
\le M\sum_{p\in S}\bigl\|q^{(p)}-q^{(p)}_{N_p}\bigr\|_1
\le M\sum_{p\in S}\eta_{N_p}(q^{(p)}).
\]
For a translation-invariant box with `N_p=N≥N_pos(β)` and `k=|S|`, the error is `≤kMη_N`, **independent of the volume P**. The constant is sharp in `L¹`: for `F(x_p)=sign(q^{(p)}-q^{(p)}_{N_p})(x_p)`, equality is attained. For full-volume observables (`S` all `P` coordinates), the bound is `O(P)` and is sharp: if `q(A)>q_N(A)` for a set `A` and `F=1_{\{\exists p: x_p\in A\}}` (`M=1`), then `|E F-E_N F|=|(1-a)^P-(1-a_N)^P|=P|a-a_N|+O(P²|a-a_N|²)`.

*Proof.* Write `Q=⊗_p q^{(p)}`, `Q_N=⊗_p q^{(p)}_{N_p}` and telescope `Q-Q_N=Σ_{p} (⊗_{i<p}q^{(i)})⊗(q^{(p)}-q^{(p)}_{N_p})⊗(⊗_{i>p}q^{(i)}_{N_i})`. Terms with `p∉S` vanish because `F` is independent of `x_p` and `∫(q^{(p)}-q^{(p)}_{N_p})=0`. For `p∈S`, factor the integral in `x_p`: the conditional expectation of `F` under the mixed product of the remaining density factors is bounded in absolute value by `M` because every factor is a probability (`q^{(i)}` and positive `q^{(i)}_{N_i}`). Thus each term `≤M‖q^{(p)}-q^{(p)}_{N_p}‖_1`. The sharpness examples evaluate directly. ∎

**Exact shared-link multi-plaquette identity (2×1 ladder).** On a 2D `2×1` torus, two plaquettes share one link and have holonomies `U,U^{-1}`. With normalized densities `q_{β_1},q_{β_2}`,
\[
Z_{2\times1}^{\rm norm}(\beta_1,\beta_2)=\int q_{\beta_1}(U)q_{\beta_2}(U^{-1})\,dg
=\sum_{n\ge0}(n+1)^2r_n(\beta_1)r_n(\beta_2),
\]
\[
Z^{\rm norm}-Z_N^{\rm norm}=\sum_{n>N}(n+1)^2r_n(\beta_1)r_n(\beta_2)
\le \eta_N(\beta_1)\eta_N(\beta_2),
\]
with equality for `β_1=β_2` where the error is exactly `η_N(β)^2`. This is a genuine multi-plaquette lattice observable (not a product measure) whose truncation error saturates the single-plaquette `L²` tail. For actual 4D Wilson, plaquettes share links in a coupled way and `∫∏_p q_N(θ_p)` is not normalized to 1; Theorem B applies to independent-plaquette product laws / product-form intermediate laws, not as a proof for actual 4D Wilson.

---

## 3. Theorem C - non-Wilson mixture and schedule failure (counterexample)

For `0<α<1`, `β_1≠β_2`, the positive normalized class density `q_mix=(1-α)q_{β_1}+αq_{β_2}` is non-Wilson and has coefficients `c_n(mix)=(1-α)d_nr_n(β_1)+αd_nr_n(β_2)` (`d_n=n+1`). Its `L²` tail satisfies the certified two-sided bounds
\[
\alpha\eta_N(\beta_2)-(1-\alpha)\eta_N(\beta_1)\le\eta_N(q_{\rm mix})
\le(1-\alpha)\eta_N(\beta_1)+\alpha\eta_N(\beta_2).
\]
For `α=1/10`, `β_1=5`, `β_2=30`, a naive schedule `N=13` chosen to make the `β_1` component satisfy `η_N(5)≤1/256` has certified `η_{13}(q_mix)∈[4.70282e−2, 4.70296e−2] ≫ 1/256`, while the true certified uniform schedule needs `N=18`. Thus adaptive truncation for an intermediate non-Wilson law cannot be scheduled from a single dominant Wilson component; the engine schedules from the actual coefficient tail.

---

## 4. Certified computations

### 4.1 Strict `N_pos(β)` certificates

For each `(β,N)`, `q_N(x)>0` globally on `x∈[-1,1]` is certified by outward-rounded power-to-Bernstein conversion (`x=2t−1`) and exact interval de Casteljau subdivision until every Bernstein lower endpoint is positive; every `m=1,…,N−1` has an explicit rational `x_m` with interval-enclosed `q_m(x_m)<0`.

| β | N_pos | positivity nodes | max depth | certified positive margin | negative witnesses |
|---:|---:|---:|---:|---:|---:|
| 5 | 10 | 7 | 3 | 4.4825e−4 | 9/9 |
| 10 | 22 | 7 | 3 | 4.2318e−8 | 21/21 |
| 20 | 44 | 11 | 5 | 2.6788e−16 | 43/43 |
| 30 | 66 | 13 | 6 | 2.7072e−25 | 65/65 |
| 40 | 88 | 23 | 11 | 2.1473e−35 | 87/87 |
| 50 | 112 | 11 | 5 | 7.4242e−42 | 111/111 |
| 60 | 134 | 13 | 6 | 2.4994e−50 | 133/133 |
| 80 | 178 | 17 | 8 | 8.2498e−68 | 177/177 |
| 100 | 224 | 13 | 6 | 9.3315e−85 | 223/223 |

This independently reproduces the earlier working reports/report strict table and upgrades the previously non-Bernstein entries `β=30,40,60,80` to global interval positivity certificates (for `β=40` the negative witnesses cover `m=1,…,87`; the known `m=89` non-monotonicity is not part of this witness set).

### 4.2 Certified tail majorants at `N=N_pos`

| β | `η_N` upper | `eta_geom/eta` | `δ_N` upper (geometric) | `κ_N` upper |
|---:|---:|---:|---:|---:|
| 5 | 1.005063e−4 | 1.0055 | 2.171551e0 | 1.227833e−4 |
| 10 | 2.351570e−9 | 1.0036 | 8.205719e−1 | 2.876297e−9 |
| 20 | 1.616385e−17 | 1.0031 | 1.900684e0 | 1.994734e−17 |
| 30 | 8.347236e−26 | 1.0029 | 3.862410e0 | 1.033363e−25 |
| 40 | 3.832858e−34 | 1.0028 | 7.425978e0 | 4.752638e−34 |
| 50 | 7.442178e−44 | 1.0026 | 6.332027e−1 | 9.204276e−44 |
| 60 | 3.096251e−52 | 1.0026 | 1.162414e0 | 3.834062e−52 |
| 80 | 4.938446e−69 | 1.0026 | 3.761687e0 | 6.124755e−69 |
| 100 | 3.330789e−87 | 1.0025 | 5.364078e−1 | 4.127369e−87 |

For `β=5,20,30,40,60,80`, `δ_N(N_pos)>1`, so the multiplicative `δ_N<1` positivity certificate fails at the true positivity boundary; the additive `η_N` is already `10^{−4}` to `10^{−69}` and the direct Bernstein certificate closes positivity.

### 4.3 Adaptive schedules (minimal `N≥N_pos` for `η_N≤τ` vs `δ_N≤τ`)

Targets `τ=3/(16n²)` for `n=2,8,32,128,4096`, and `τ=0.00271` (`≈x_*`). Entries `N_add/N_mult`.

| β | n=2 | n=8 | n=32 | n=128 | n=4096 | `x_*=0.00271` |
|---:|---:|---:|---:|---:|---:|---:|
| 5 | 10/13 | 10/14 | 10/16 | 12/17 | 16/21 | 10/15 |
| 10 | 22/24 | 22/26 | 22/28 | 22/29 | 22/33 | 22/26 |
| 20 | 44/47 | 44/49 | 44/50 | 44/52 | 44/56 | 44/49 |
| 50 | 112/114 | 112/116 | 112/118 | 112/119 | 112/124 | 112/116 |

Additive `η_N` reaches `N_pos` for every target at `β=10,20,50` (and most targets at `β=5`), while multiplicative `δ_N` needs additional modes (e.g. `+12` modes at `β=50,n=4096`, `+11` at `β=10,n=4096`; see `certificates.json` for exact per-target records). Note the `x_*` target here uses rational `271/100000=0.00271`, slightly below `x_*=0.0027115718…`.

### 4.4 Challenges and exact checks

- **Exact character multiplication**: `χ_mχ_n=Σ_{k=|m−n|,2}^{m+n}χ_k` verified by exact `Fraction` values at `x=5/11` for `(1,1),(2,2),(2,3),(4,5),(3,7)`; exact rational product-law `Z=1+4r_1²=10/9` for `q=1+(1/3)χ_1`.
- **Shared-link `2×1` ladder**: exact identity `Z=Σ d_n²r_n²=partial_N+η_N²` certified at `β=5,10,20`; e.g. `η_10(5)²=1.01015201e−8`, `η_44(20)²=2.61269943e−34`.
- **Tuned box**: couplings `[5,10,20,50,100]`, total target `10^{-3}` for `k=1,M=1` local observable, with `N≥N_pos` positivity-feasible: per-plaquette `N=[10,22,44,112,224]`, uniform box schedule `N=224` certifies total error `≤10^{-3}`.
- **Non-Wilson mixture counterexample**: `α=1/10`, `β_1=5`, `β_2=30`; naive `N=13` gives `η_13(mix)∈[0.047028,0.047030]`, failing `1/256`; true certified `N=18`.
- **Multiplicative failure boundary**: `δ_N>1` at `N_pos` for six couplings listed in §4.2; `δ_N<1` only at `β=10,50,100` (and other non-listed strong-coupling points).

---

## 5. Engine, reproducibility and corruption tests

Files (all in the slot working directory, no `the public repository` edits):

- `char_engine.py`: directed-Decimal interval arithmetic; positive-series Bessel `I_n` enclosures with geometric tail; `r_n`; `q_N(x)` at rational `x` via exact `U_n`; `eta_N`, `delta_N`, `kappa_N` interval/majorant routines; exact shifted-Chebyshev power-to-Bernstein conversion and de Casteljau subdivision certification.
- `run_certify.py` → `certify.log`, `certificates.json`: positivity certificates (leaf intervals and positive lower bounds), tail-majorant table, adaptive schedules, exact product/ladder checks, tuned box and non-Wilson challenge.
- `run_witnesses.py` → `witnesses.log`, `witnesses.json`: 870 rational negative witnesses with exact interval `q_m(x_m)` endpoints.
- `checks.py` → `checks.log`: **107 PASS / 0 FAIL**, including independent reruns of Bernstein certificates for `β≤40`, independent re-evaluation of boundary/worst witnesses for all nine couplings, schedule-order checks, exact character algebra, and corruption tests: sign-flipped Bernstein margin rejected; sign-flipped negative witness rejected; fake shrunk `δ_20=0.0190` rejected against certified lower bound `1.4979`; impossible `N=0` schedule rejected; out-of-domain witness rejected.
- All writes were confined to the slot working directory; no `the public repository` edits. Reproducible via `python3 run_certify.py`, `python3 run_witnesses.py`, `python3 checks.py`.

---

## 6. Consumer bridge (C02 / C05 / C09)

- **C02 fixed-box trace/truncation ceilings**: use Theorem A's exact dual constant `η_N` (do not confuse with the alternate `Σ(n+1)r_n²` normalization; `η_N²=Σ(n+1)²r_n²` is the dual norm for class-function expectations). Theorem B gives volume-independent per-plaquette additive error for bounded local observables on product-form intermediate laws, and the `2×1` ladder gives exact multi-plaquette error `η_N²`.
- **C05 tuned-box / `B°`**: certified strict positivity table and Bernstein leaf intervals give a machine-checkable positivity floor; adaptive schedules `N_add` avoid the `O(log n)` multiplicative overhead; non-Wilson mixture counterexample warns that schedules must use the actual intermediate coefficient tail.
- **C09 exact series/Borel**: exact character algebra (`χ_mχ_n` fusion, orthonormality, rational `U_n`) and interval Bessel/character evaluations can be reused for finite-support series and tail bounds.

---

## 7. Exact boundary / what is NOT claimed

- **Not claimed**: actual 4D SU(2) Wilson volume-uniform additive truncation with shared-link geometry, actual `(H2)`, `E`, mass gap, or any Clay implication. The product telescoping theorem and `2×1` ladder are exact for independent-plaquette product laws and a two-plaquette shared-link benchmark; the coupled 4D partition-function truncation denominator is not covered and remains open.
- **Not claimed**: global positivity certificate for `β=1,2,3,8` in this run (covered elsewhere/not needed); `β=30,40,60,80` are new here; `β=5,20` were already Bernstein-certified in report and are independently reproduced here; `β=10,50,100` confirmed with direct Bernstein (stronger than δ_N<1).
- **Inherited credit**: report (additive Lemma A/B and schedules), report (strict table/errata and Lemma T audit), report (Bernstein positivity up to β=20), report (wave ledger/constants), report/368 (adjudications); external methodological context only: Yi Yu Zenodo 25530047 (cite only, no licence, no files copied), rStation papers (AI-generated, cite only).

**Labels (final):** `PROVED` for Theorems A and B, exact identity `η_N²` on the `2×1` ladder, and all finite algebra; `PROVED` / certified computation for the directed-rounding positivity, negative-witness, tail-majorant and schedule certificates (107 PASS / 0 FAIL); `COUNTEREXAMPLE` for the naive single-component non-Wilson schedule and for `δ_N<1` as a positivity certificate at `N_pos` for `β=5,20,30,40,60,80`; `OPEN` for actual 4D SU(2) Wilson coupled-link volume-uniform truncation, `(H2)`, `E`, and mass gap.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
