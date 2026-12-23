# report - Certified adaptive truncation and tail-majorant engine: tensor-volume geometry, exact Poisson testbed, and obstructions

**Slot:** report (Campaign C06, Proof/Breach 2) · **Wave:** report · **Snapshot:** 2026-12-23
**Artifacts:** `engine.py` (pure-stdlib interval/CF/Sturm engine), `certified_run.py`, `certified_run.log`, `test_engine.py`, `REPORT.md`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`. All positivity/truncation theorems below concern SU(2) single-plaquette central class densities or their finite tensor products; **actual 4D SU(2) Wilson / mass gap remain `OPEN`**.

---

## 0. Verdict at a glance

1. **`PROVED` - Tensor-volume amplification theorem (exact, all central L² densities).** For `P` independent central densities `q^{(j)}` on SU(2) and per-factor truncation at degree `N_j`, the exact additive dual norm squared on class functions is
   `eta_P(N)^2 = prod_j S_j - prod_j S_{j,N_j}`, where `S_j=||q^{(j)}||_2^2`, `S_{j,N}=sum_{n<=N}|qhat^{(j)}_n|^2`. For identical factors, `u=eta_N^2/S`, the relative L² truncation error is exactly `rho_P(N) = sqrt(1-(1-u)^P)`.
2. **`PROVED` - Sharp volume obstruction (`COUNTEREXAMPLE` to fixed-degree volume-uniformity).** For every nonzero single-factor tail `u>0`, `rho_P(N) -> 1` as `P -> infinity` (selected mass fraction `(1-u)^P -> 0`). No fixed-degree constant can be uniform in `P` for tensor products; the exact rational criterion for `rho_P(N)<=eps` is `(1-u)^P >= 1-eps^2`, requiring `u = O(eps^2/P)`, equivalently `eta_N <= eps*sqrt(S/P)` to leading order. Certified Wilson schedules show the required extra degree grows logarithmically with `P`, with local rate `1/(2 asinh(N/beta))` (tables §2).
3. **`PROVED` - Exact polynomial-exactness and signed-truncation theorem.** For every finite product character `chi_{n_1}⊗...⊗chi_{n_P}` with `n_j<=N_j`, `E_{Q_{P,N}}[prod chi_{n_j}] = prod (n_j+1) r_{n_j}` exactly, even when every `q^{(j)}_{N_j}` is sign-changing; mixed product observables factorize exactly.
4. **`PROVED` - Exact Poisson-kernel intermediate-law testbed (non-Wilson).** `P_r(theta)=(1-r^2)/(1-2r cos theta+r^2)^2 = sum_{n>=0}(n+1)r^n chi_n(theta)` (`0<r<1`), `S(r)=(1+r^2)/(1-r^2)^3`, and `eta_N(r)^2 = r^{2(N+1)}[(N+2)^2-(2N^2+6N+3)r^2+(N+1)^2 r^4]/(1-r^2)^3` exactly. Exact rational Sturm certificates give `N_pos(1/2)=4`, `N_pos(2/3)=14`, `N_pos(3/4)=26`, `N_pos(4/5)=38`; for `r=9/10`, certified bracket `108 <= N_pos <= 159`. The crude coefficient L¹ certificate is strictly looser (`N_cert = 11,25,42,59,159`).
5. **`COUNTEREXAMPLE` - Singular central laws break additive L² truncation.** The conjugacy-class Dirac law `mu = delta_{conjugacy class theta0=pi/2}` has `hat mu_n = chi_n(pi/2)` and `||q_N||_2^2 = floor(N/2)+1 -> infinity`; it is a valid central probability law with all moments finite but has no finite additive L² truncation constant. Hypothesis (absolute continuity / L² coefficient summability) is therefore essential for “intermediate non-Wilson laws”.
6. **Independent backend validations.** Our continued-fraction + fixed-point engine reproduces report's certified Wilson tails/thresholds (`eta_22(10)^2≈5.52988e-18`, `eta_112(50)^2≈5.53860e-87`, `eta_224(100)^2≈1.10942e-173`) and report's corrected `e^beta`-weighted `delta_N` conclusions (`delta_22(10)≈0.820572<1`, `delta_112(50)≈0.633203<1`, `delta_224(100)≈0.536408<1`; note `delta_44(20)≈1.90068>1` while `q_44(20)>0` remains true - the coefficient certificate is sufficient, not necessary, and `N_tail(20)=45`).

---

## 1. Structural theorems and proofs

### 1.1 Setup

For a central (possibly signed) density `q∈L²(SU(2),dg)`, class expansion `q = sum_{n>=0} qhat_n chi_n`, with `chi_n(theta)=sin((n+1)theta)/sin theta=U_n(cos theta)` orthonormal in class-`L²`: `∫ chi_m chi_n dg = delta_mn`. For a probability law `q>=0`, `qhat_0=1`, and write `qhat_n=(n+1)r_n`. Truncation `q_N=sum_{n<=N} qhat_n chi_n`; signed truncations are allowed unless positivity is explicitly required. `E_q[f]=∫ f q dg=sum qhat_n fhat_n` for `f=sum fhat_n chi_n`.

### 1.2 Theorem 1 (exact additive norm; `PROVED`)

For every `q∈L²` and class function `f∈L²`,
`|E_q[f]-E_{q_N}[f]| <= eta_N(q) ||f||_2`, `eta_N(q):=(sum_{n>N}|qhat_n|^2)^{1/2}`.
The constant is exact: for `eta_N>0`, `f=(q-q_N)/eta_N` attains equality (`|E_q[f]-E_{q_N}[f]|=eta_N`, `||f||_2=1`). If `q-q_N∈L¹`, also `|E_q[f]-E_{q_N}[f]| <= ||q-q_N||_1 ||f||_inf`; the crude coefficient bound `||q-q_N||_1 <= sum_{n>N}|qhat_n|(n+1)` is generally strictly larger. **Proof:** orthonormal Parseval and Cauchy-Schwarz; extremizer attained in the closed subspace span`{chi_n:n>N}`.

### 1.3 Theorem 2 (exact tensor-product geometry; `PROVED`)

Let `q^{(1)},...,q^{(P)}∈L²(SU(2))` be normalized central densities, `Q_P=⊗_{j=1}^P q^{(j)}` on `SU(2)^P`, `Q_{P,N}=⊗ q^{(j)}_{N_j}`, `S_j=||q^{(j)}||_2^2`, `S_{j,N}=sum_{n<=N_j}|qhat^{(j)}_n|^2`, `eta_j^2=S_j-S_{j,N}`. Then
`||Q_P-Q_{P,N}||_2^2 = ∏_{j=1}^P S_j - ∏_{j=1}^P S_{j,N_j} = sum_{∅≠A⊆[P]} ∏_{j∈A} eta_j^2 ∏_{j∉A} S_{j,N_j}`.
For identical factors (`S_j=S`, `N_j=N`, `u=eta_N^2/S`),
`rho_P(N)^2 := ||Q_P-Q_{P,N}||_2^2/||Q_P||_2^2 = 1-(1-u)^P`, and
`P u (1-u)^{P-1} <= 1-(1-u)^P <= P u` (so `rho_P` is between `sqrt(Pu(1-u)^{P-1})` and `sqrt(Pu)`).
**Proof:** product characters `chi_{n_1}⊗...⊗chi_{n_P}` are orthonormal; coefficient tensor product gives the product identity; telescoping/Bernoulli gives the sandwich.

**Corollaries (`PROVED`).**
- (a) *No fixed-degree volume-uniform weak-convergence:* if `u=eta_N^2/S>0`, `rho_P(N)->1`; the retained L² mass fraction `∏ S_{j,N}/S_j=(1-u)^P ->0`. Fixed-degree truncation is asymptotically orthogonal to `Q_P`.
- (b) *Exact rational adaptive criterion:* with certified `u∈[u_-,u_+]`, `rho_P(N)<=eps` is **certified** iff `(1-u_+)^P >= 1-eps^2` (all rational arithmetic); failure is certified by `(1-u_-)^P < 1-eps^2`.
- (c) *Sharp schedule scaling:* requiring `u=O(eps^2/P)` means the degree must grow at least like `(1/(2 asinh alpha_local)) log P` beyond the `P=1` degree, where `alpha_local=N/beta` (near positivity `N≈alpha_* beta`, `alpha_*=2.233423...`, `1/(2 asinh alpha_*)=0.323959...`; away from threshold the local rate is slower). This is visible in the certified Wilson tables below.

### 1.4 Theorem 3 (polynomial exactness; `PROVED`)

For any multi-indices `n_j<=N_j` and any `Q_{P,N}=⊗ q^{(j)}_{N_j}` (signed allowed),
`E_{Q_{P,N}}[chi_{n_1}⊗...⊗chi_{n_P}] = ∏_{j} qhat^{(j)}_{n_j} = E_{Q_P}[chi_{n_1}⊗...⊗chi_{n_P}]`.
For `f=prod_j f_j` with `f_j` of degree `<=N_j`, `E_{Q_{P,N}}[f]=E_{Q_P}[f]` exactly. If `n_j>N_j` for some `j`, the error is the corresponding product of tails. Verified in exact rational arithmetic for Poisson `r=1/2,N=4,m=0..7` (`certified_run.log` §5): moments vanish for `m>4` and reproduce `(m+1)r^m` for `m<=4`; at `m=5` exact moment `3/16` vs truncated `0`.

### 1.5 Theorem 4 (Poisson intermediate law and exact positivity; `PROVED`)

For `0<r<1`, set `P_r(theta)=(1-r^2)/(1-2r cos theta+r^2)^2` (strictly positive; denominator `(1-r)^2+2r(1-cos theta)>0`). The generating identity `sum_{n>=0}(n+1)r^n U_n(x)=(1-r^2)/(1-2rx+r^2)^2` gives `q=P_r`, `qhat_n=(n+1)r^n`. Exact closed forms:
- `S(r)=||P_r||_2^2=(1+r^2)/(1-r^2)^3`;
- `eta_N(r)^2 = r^{2N+2}[(N+2)^2-(2N^2+6N+3)r^2+(N+1)^2 r^4]/(1-r^2)^3`;
- truncated density (with `D=1-2rx+r^2`, `x=cos theta`):
  `q_N(x) = [(1-r^2)+r^{N+1}((1-r^2)(rU_N-U_{N+1})+D((N+2)rU_N-(N+1)U_{N+1}))]/D^2`;
- coefficient L¹ majorant `K_N(r)=sum_{n>N}(n+1)^2r^n = r^{N+1}[(N+2)^2-(2N^2+6N+3)r+(N+1)^2r^2]/(1-r)^3`.

Since `|U_n(x)|<=n+1` on `[-1,1]` and `min P_r=P_r(pi)=(1-r)/(1+r)^3`, `K_N(r)<P_r(pi)` implies `q_N>0` globally (`PROVED`). Exact Sturm sequences on the rational polynomial `P_N(x)=q_N(x)D^2` certify global positivity at `N=N_pos`; exact evaluation at `x=-1` certifies `q_{N_pos-1}(-1)<0`. Results in §2.1. (No numerical sampling is used in these certificates.)

---

## 2. Certified computations (`certified_run.log`)

### 2.1 Poisson exact testbed

`N_pos` exact for `r=1/2,2/3,3/4,4/5` (Sturm + endpoint witness); `r=9/10` bracket certified (lower from exact `q_107(-1)<0`, upper from `K_159<P_r(pi)`). `N_cert` is the minimal `N` with the coefficient bound `K_N(r)<P_r(pi)`.

| `r` | `N_pos` | evidence | `S(r)` | `eta_{N_pos}(r)^2` | `N_cert(L1)` |
|---|---:|---|---:|---:|---:|
| `1/2` | 4 | Sturm + `q_3(-1)=-0.75<0` | `80/27` | `5.280671e-2` | 11 |
| `2/3` | 14 | Sturm + `q_13(-1)<0` | `1053/125` | `2.662953e-3` | 25 |
| `3/4` | 26 | Sturm + `q_25(-1)<0` | `6400/343` | `3.524742e-4` | 42 |
| `4/5` | 38 | Sturm + `q_37(-1)<0` | `25625/729` | `1.342252e-4` | 59 |
| `9/10` | `[108,159]` | `q_107(-1)=-5.62965e-2<0`; `K_159<P(pi)` | `1810000/6859` | `7.289062e-6` (at 108) | 159 |

**Poisson `r=3/4` product amplification (`u=eta_N^2/S`, exact rational):**

| `N` | `u` | rel err `P=1` | `P=4` | `P=16` | `P=64` | `P=256` | `P=1024` |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 15 | `4.1507e-3` | `6.443e-2` | `1.284e-1` | `2.537e-1` | `4.834e-1` | `8.094e-1` | `9.929e-1` |
| 20 | `3.7778e-4` | `1.944e-2` | `3.886e-2` | `7.764e-2` | `1.546e-1` | `3.036e-1` | `5.664e-1` |
| 26 (`N_pos`) | `1.8890e-5` | `4.346e-3` | `8.693e-3` | `1.738e-2` | `3.476e-2` | `6.946e-2` | `1.384e-1` |
| 30 | `2.4412e-6` | `1.562e-3` | `3.125e-3` | `6.250e-3` | `1.250e-2` | `2.500e-2` | `4.997e-2` |

Exact-rational minimal additive degree `N_add(P,eps)` for Poisson `r=3/4`:
- `eps=1/16`: `{P=1:16, 2:17, 4:19, 16:21, 64:24, 256:27, 1024:30}`.
- `eps=1/4096`: `{P=1:38, 2:39, 4:40, 16:43, 64:45, 256:48, 1024:51}`.

### 2.2 Wilson certified tails and product schedules

All Wilson values are outward-rounded intervals (scale `2^1200`), computed from exact rational continued-fraction brackets `t_m=I_{m+1}/I_m = 1/(a_m+t_{m+1})`, `a_m=2(m+1)/beta`, with the geometric tail majorant from `M=N+50`. Endpoints coincide to the shown digits.

| `beta` | `N_pos` | `eta_N^2` (interval) | `S=||q||_2^2` | `delta_N=e^beta sum(n+1)^2 c_n` |
|---:|---:|---:|---:|---:|
| 10 | 22 | `[5.529881e-18, 5.529881e-18]` | `[1.487732e1,1.487732e1]` | `[8.205719e-1,8.205719e-1]` |
| 20 | 44 | `[2.612699e-34, 2.612699e-34]` | `[4.079892e1,4.079892e1]` | `[1.900684e0,1.900684e0]` |
| 50 | 112 | `[5.538602e-87, 5.538602e-87]` | `[1.584579e2,1.584579e2]` | `[6.332027e-1,6.332027e-1]` |
| 100 | 224 | `[1.109415e-173, 1.109415e-173]` | `[4.456278e2,4.456278e2]` | `[5.364077e-1,5.364077e-1]` |

For reference, at `(beta,N)=(10,22),(50,112),(100,224)` the relative L² errors for `P=1,4,16,64,256,1024` are respectively `6.097e-10..1.951e-8`, `5.912e-45..1.892e-43`, `1.578e-88..5.049e-87` (small because `N_pos` is already far past the additive target). Minimal certified additive degrees for fixed target errors:

| `beta` | `eps` | `P=1` | `P=2` | `P=4` | `P=16` | `P=64` | `P=256` | `P=1024` |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | `1/16` | 7 | 8 | 8 | 9 | 10 | 10 | 11 |
| 10 | `1/4096` | 13 | 13 | 14 | 14 | 15 | 15 | 16 |
| 50 | `1/16` | 17 | 18 | 19 | 21 | 23 | 24 | 26 |
| 50 | `1/4096` | 30 | 30 | 31 | 32 | 33 | 34 | 35 |
| 100 | `1/16` | 25 | 26 | 28 | 30 | 32 | 34 | 36 |
| 100 | `1/4096` | 42 | 43 | 44 | 45 | 47 | 48 | 50 |

Every threshold test is exact rational: `u_+=(eta_N^2)_+/S_-` is compared via `(1-u_+)^P >= 1-eps^2`; entries in the table are the least `N` where this holds. The growth in `P` at fixed `beta` is the exact discrete shadow of `u=O(eps^2/P)`; e.g. at `beta=50,eps=1/16`, `N` rises `17->26` over `P=1..1024`, while at `beta=10` near the additive floor it rises `7->11`.

---

## 3. Counterexamples / failure points

1. **`COUNTEREXAMPLE` (volume-uniform fixed-degree truncation).** Take any `beta` with `eta_N(beta)>0` and the `P`-fold tensor power of the single-plaquette Wilson density. Theorem 2 gives relative error `sqrt(1-(1-u)^P)->1` as `P->infinity`; the fixed-degree product truncation retains L² mass `(1-u)^P->0`. Thus a literal “fixed `N`, volume-uniform additive truncation” statement is false even for the simplest independent multi-plaquette product. The correct replacement is the `P`-dependent rational criterion `(1-u)^P>=1-eps^2` (Theorem 2b), with `N` growing logarithmically in `P`.
2. **`COUNTEREXAMPLE` (unrestricted central law).** Let `mu_{theta0}` be Haar on the conjugacy class at angle `theta0=pi/2` (central probability measure). Then `hat mu_n=∫chi_n d mu=chi_n(pi/2)` equals `±1` for even `n` and `0` for odd `n`; its degree-`N` partial sum satisfies `||q_N||_2^2=floor(N/2)+1 -> infinity`, so `mu` is not in `L²` and no finite `eta_N` exists. Any “intermediate non-Wilson” truncation lemma must assume an absolutely continuous `L²` density or explicitly summable character coefficients (or use a positive-test-function/L¹ formulation).
3. **`COUNTEREXAMPLE` (loose coefficient majorant).** The elementary coefficient bound `K_N(r)<P_r(pi)` certifies positivity only at `N_cert=11,25,42,59,159` for `r=1/2,2/3,3/4,4/5,9/10`, whereas exact `N_pos=4,14,26,38` (and `108<=N_pos<=159` at `9/10`). Thus coefficient L¹ positivity certificates can overpay by ~50%; the exact tail identity / Sturm method removes this loss for rational testbeds. For Wilson, `delta_N` is likewise sufficient not necessary: at `beta=20,N=44`, `delta_44=1.900684>1` yet `N_pos(20)=44` (earlier working reports; our `delta_45` would cross 1).
4. **Failure point for actual 4D.** The tensor theorem assumes probability densities factorize over plaquettes. The actual 4D SU(2) Wilson measure has coupled shared links and no such factorization; a genuine 4D volume-uniform additive lemma must control the coupled block law/Gibbs measure on the whole graph. The product theorem is a sharp model-class obstruction and supplies the mandatory `P`-dependence of any valid general schedule, not an actual 4D Wilson proof.

---

## 4. Independent-method checks / inherited constants

- **Method independence.** P1/report use direct Bessel series and `beta/[2(n+2)]` geometric bounds; report uses the 3-term continued fraction `U_m^(3)`. Here `engine.py` uses exact rational continued-fraction brackets `t_m=1/(a_m+t_{m+1})` with antitone tail initialization `t_{m0}∈[0,1/a_{m0}]` at depth 45, converted to outward-rounded fixed-point intervals (1200 bits), plus exact rational Sturm sequences for Poisson positivity. Cross-checks:
  - `eta_22(10)^2=5.529881e-18` (`eta=2.3516e-9`), `eta_44(20)^2=2.612699e-34` (`eta=1.6164e-17`), `eta_112(50)^2=5.538602e-87` (`eta=7.4422e-44`), `eta_224(100)^2=1.109415e-173` (`eta=3.3308e-87`), agreeing with report's reported `<=2.36e-9,1.62e-17,7.44e-44,3.33e-87`.
  - `delta_22(10)=0.820572<=0.840381`, `delta_112(50)=0.633203<=0.642891`, `delta_224(100)=0.536408<=0.544020`, matching report's upper bounds; using the corrected `e^beta`-weighted `delta` (report erratum) we confirm the qualitative `delta<1` conclusions, while flagging that `beta=20,N=44` has `delta=1.900684` (so no contradiction with positivity).
  - Poisson `q_N` closed form checked exactly against the monomial polynomial `q_N=sum(n+1)r^nU_n`; exact orthonormality `∫U_mU_n dg=delta_mn` verified for `m,n<=5`; exact polynomial moments verified for `r=1/2,N=4`.
- **Inherited baseline:** report (`dp_core.py`, `run_certify_*`), report (`REPORT.md`), report (`REPORT.md`), report synthesis; no sibling code imported or executed by `engine.py`; no external unlicensed material copied. External context remains as in earlier working reports (cite-only; no new external input needed).

---

## 5. Consumer bridge (C02/C05/C09) and reusable API

`engine.py` exposes pure-stdlib functions:
- `cf_t_intervals(beta,M)`, `cf_r_intervals(beta,M)`: exact rational/fixed-point brackets for Bessel ratios `r_n=I_{n+1}/I_1`.
- `eta2_interval(beta,N,M)`, `m1_interval(beta,N,M)`, `s2_interval(beta,M)`: rigorous `eta_N^2`, `sum(n+1)^2r_n`, and `||q_beta||_2^2` enclosures.
- `e_beta_c0_interval(beta)`, `delta_interval(beta,N,M)`: rigorous `e^beta c0` and `delta_N`.
- `poisson_S`, `poisson_eta2`, `poisson_K_tail`, `poisson_qN_frac`, `poisson_qN_direct_poly`, `certify_poisson_positive`: exact rational Poisson testbed and Sturm positivity.
- `poly_integral`, `Upoly`, `sturm_roots_open`: exact SU(2) polynomial integration and positivity checks.
- `prod_ok_exact(u,P,eps)`, and the tensor formula documented above: plug any certified `u=[eta_N^2]/S` from C02/C05/C09 coarse block laws to obtain certified volume/product error bounds; for a non-factorized 4D block law one must replace `S` and `eta_N` by the corresponding whole-block Hilbert-Schmidt quantities and separately justify the block factorization.

**Exact constants (new, rational/algebraic):** Poisson `S(r)` and `eta_N(r)^2` formulas; exact `N_pos` table `(4,14,26,38)`; Wilson certified `eta^2` table and minimal additive `N_add(P,eps)` table; exact rational product criterion `(1-u)^P>=1-eps^2`; exact obstruction constants `P u(1-u)^{P-1}<=rho_P^2<=Pu`.

---

## 6. Reproduction

From `[redacted]/yang-mills/the working archive`:
```sh
python3 -u certified_run.py > certified_run.log 2>&1
python3 -u test_engine.py
```
`certified_run.py` completed in ~65 s pure stdlib; `certified_run.log` is the recorded output used above. Public submission via `the release process/submit_public.py --wave report --slot report` only; no edits to `the public repository`.

---

## 7. Labels (exact summary)

- `PROVED`: Theorem 1 exact additive dual norm/extremizer; Theorem 2 tensor-product exact norm, sandwich, no fixed-degree volume-uniformity, exact rational `(1-u)^P` criterion and schedule scaling; Theorem 3 polynomial exactness/product factorization; Theorem 4 Poisson closed forms and coefficient-bound positivity criterion; exact rational Sturm `N_pos` certificates `(4,14,26,38)`; exact rational Poisson product table and `N_add` table; exact polynomial-exactness check; Wilson certified interval enclosures and exact-product schedule tables (assuming the stated CF/tail bounds, all checked by exact integer arithmetic).
- `COUNTEREXAMPLE`: fixed-degree product volume amplification `rho_P->1`; singular conjugacy-class central law with `||q_N||_2^2->infinity`; loose L¹ coefficient certificate vs exact `N_pos`.
- `OPEN`: actual 4D SU(2) Wilson volume-uniform additive truncation lemma for the coupled Gibbs measure, actual 4D positivity/ULBL/`(H2)`/mass gap, and exact `N_pos(9/10)` beyond bracket `[108,159]`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
