# Certified adaptive SU(2) character truncation: volume-uniform tail majorants, interval certificates, and multi-plaquette obstructions

**Campaign C06, P1 proof/breach deliverable.** Pure-stdlib fixed-point integer interval engine (`engine.py`, `bern.py`), certificates (`certify.py`, `certify.log`), tail/schedule tables (`tables.py`, `tables.log`), and multi-plaquette testbed (`multiplaquette.py`, `multiplaquette.log`).

**Scope labels.** All new `PROVED` statements below are single-plaquette harmonic-analysis identities, general finite-volume Gibbs measure-comparison inequalities, and interval-certified finite computations. The exact 2D 1xL torus formula and the counterexamples are model/adjacent statements. **Actual 4D SU(2) Wilson mass gap, H2, ULBL and continuum existence remain `OPEN`.**

## 0. Bottom line

1. **Exact additive Lemma A (`PROVED`).** For every central density `q = sum_{n>=0} d_n a_n chi_n` on SU(2) (d_n=n+1, arbitrary real/complex coefficients a_n), its degree-N character truncation q_N, and every class function f in L^2(SU(2),dg),
   `|E_q[f]-E_{q_N}[f]| = |sum_{n>N} d_n a_n f_n| <= eta_N ||f||_2`, `eta_N^2 = sum_{n>N} d_n^2 |a_n|^2`.
   `eta_N` is the exact dual norm (attained by the normalized tail vector). Also `||q-q_N||_1 <= eta_N`.
2. **Volume-uniform additive-to-relative lemma (`PROVED`).** For the 4D SU(2) Wilson law q_beta, let q_N be its character truncation and `C_{beta,N}= e^beta c_0( beta) S_1(q)/(N+2)` with `q=beta/[2(N+2)]<1` and `S_1(q)=sum_{j>=0}(N+2+j)^2 q^j` (explicit rational). Then pointwise
   `(1-delta_N) q_beta <= q_N <= (1+delta_N) q_beta`, with `delta_N <= C_{beta,N} eta_N`.
   Thus `C_{beta,N} eta_N<1` gives positivity and a relative `(1 +- C eta_N)` sandwich **with a constant independent of the 4D torus volume**.
3. **Finite-volume propagation theorem (`PROVED`).** On any finite 4D lattice with P plaquettes and n links, if q,q_N are normalized central densities with `q>=0` and `(1-delta)q <= q_N <= (1+delta)q`, then
   `(1-delta)^P <= Z_4D(q_N)/Z_4D(q) <= (1+delta)^P`,
   `|(1/P) log Z_4D(q_N) - (1/P) log Z_4D(q)| <= log((1+delta)/(1-delta)) <= 2 delta/(1-delta)`,
   and for `||F||_inf <= 1`, `|E_{q_N}[F]-E_q[F]| <= ((1+delta)/(1-delta))^P - 1`.
   If q is truncated only on R with P_R plaquettes, all three bounds hold with P replaced by P_R (no hidden total-volume factor).
4. **Adaptive schedule (`PROVED` + certified).** For total log-Z error `eps` on P plaquettes take `delta <= tanh(eps/(2P))`; for density error `eps` take `delta <= tanh(eps/2)`. Certified least N for beta=10,20,50,100 at density error 1e-3 is `(27,50,117,229)`; on L^4 tori (L=8,16,32; P=6L^4) with eps=1e-2 it is `N_pos + (9..13)` (table below). Along the tuning, `N=N_pos(beta)+O(log P)`; the additive route `C_{beta,N} eta_N` gives exactly the same certified degrees as the direct multiplicative majorant in all tested cells.
5. **New certified strict threshold (`PROVED` by interval certificate).** `N_pos(20)=44`: q_44>0 globally by an adaptive Bernstein certificate on [-1,1] (11 subintervals), and all m=1..43 are certified strictly negative at explicit dyadic rational points; beta=10 N_pos=22 independently replicated. Tail values eta_N and delta_N at beta=10,20,50,100 independently reproduce the inherited constants of report with no erratum found.
6. **Counterexamples/obstructions (`COUNTEREXAMPLE`).**
   - Non-Wilson positive central law `q_z = (1+cos theta)e^{gamma cos theta}` (gamma=1/10, normalized) has q_z(pi)=0 and an infinite positive character expansion; q_{z,1}(pi)<0, and for every N a finite multiplicative delta cannot exist (q(pi)=0 while q_N(pi)!=0). Additive Lemma A still applies.
   - Positive intermediate law `q_eps = 1 + sum_{n>=1} d_n a_n chi_n`, `a_n=eps/[(n+1)^2 n^2]` (eps=1/4, q>=0.589), has `|q_eps(e)-q_{eps,N}(e)| ~ eps/N` while `eta_N ~ eps N^(-5/2)`; hence no bound of `q_N(e)` truncation error by `eta_N` alone (ratio grows like N^(3/2)). On the exact 2D 1xL torus, E_2(N)=eta_N^2 exactly, while E_1(N)~N eta_N (`E_1/eta_N = 29.7, 57.1, 141.3, 280.4` at the four beta points).
   - P-replica amplification: for any q,q_N with q_N/q unbounded on a set of small positive q-mass, the P-fold product measure has an event whose expectation difference stays O(1) as P grows; additive eta_N alone cannot be volume-uniform without a relative lower bound or decay class.

## 1. Setup and exact identities (`PROVED`)

For a central class function on SU(2), write theta in [0,pi] as half-angle, Haar class measure `dg=(2/pi) sin^2 theta d theta`, `chi_n(theta)=sin((n+1)theta)/sin theta`, `d_n=n+1`. Then `int chi_m chi_n dg = delta_mn`, `|chi_n|<=d_n`, `f=sum f_n chi_n`, `||f||_2^2=sum |f_n|^2`, and `E_q[f]=int f q dg = sum d_n a_n f_n` for `q=sum d_n a_n chi_n`.

Wilson single-plaquette weight: `w_beta(theta)=e^{beta cos theta}=sum d_n c_n(beta) chi_n`, `c_n=2 I_{n+1}(beta)/beta >0`, `r_n=c_n/c_0=I_{n+1}(beta)/I_1(beta)`, `c_0=2 I_1/beta`, normalized density `q_beta=w_beta/c_0=sum d_n r_n chi_n`, `q_beta(theta)>=e^{-beta}/c_0`, `int q_beta=1`, `q_N=sum_{n<=N} d_n r_n chi_n`.
Ratio bound (`PROVED`): `c_{n+1}/c_n <= beta/[2(n+2)]`, `r_{n+1}/r_n <= beta/[2(n+2)]`.

## 2. Lemma A: sharp additive truncation (`PROVED`)

Let a_n arbitrary with `eta_N^2=sum_{n>N} d_n^2 |a_n|^2<inf`. For every f in L^2:
`E_q[f]-E_{q_N}[f]=sum_{n>N} d_n a_n f_n`, so Cauchy-Schwarz gives `<= eta_N ||f||_2`. Taking `g_{N,K}=sum_{N<n<=K} d_n conj(a_n) chi_n / eta_{N,K}` gives `E_{q-q_N}[g_{N,K}]=eta_{N,K}->eta_N`, so the constant is the exact operator norm. Since Haar is a probability measure, `||f||_2<=||f||_inf`, hence `|E_{q-q_N}[f]|<=eta_N ||f||_inf` and `||q-q_N||_1<=eta_N`. For `f=chi_m` with `N>=m` the error is exactly zero. No positivity of q_N is used.

## 3. Lemma B: Wilson relative/positivity bound (`PROVED`)

Using `|chi_n|<=d_n` and `q_beta>=e^{-beta}/c_0`,
`|q_beta(theta)-q_N(theta)| <= (1/c_0) sum_{n>N} d_n^2 c_n = q_beta(theta) * [e^beta sum_{n>N} d_n^2 c_n]` up to the q_min factor, i.e.
`|q_beta(theta)-q_N(theta)| / q_beta(theta) <= delta_N(beta) := e^beta sum_{n>N} d_n^2 c_n`.
Thus `(1-delta_N)q_beta <= q_N <= (1+delta_N)q_beta`; `delta_N<1 => q_N>0`.
Geometric majorant (`PROVED`): for `q=beta/[2(N+2)]<1`, `c_{N+1+j}<=c_{N+1} q^j`, so
`delta_N <= e^beta c_{N+1} [ (N+2)^2/(1-q) + 2(N+2)q/(1-q)^2 + q(1+q)/(1-q)^3 ]`.
(Also `eta_N^2 <= r_{N+1}^2` times the same polynomial with q^2.)

## 4. Theorem C: volume-uniform additive-to-relative bound (`PROVED`)

With `q=beta/[2(N+2)]<1`, the ratio bound gives for all j>=0 `r_{N+1+j}<=r_{N+1} q^j`, hence
`sum_{n>N} d_n^2 r_n <= r_{N+1} S_1(q)`, while `eta_N >= (N+2) r_{N+1}`. Therefore
`delta_N = e^beta c_0 sum_{n>N} d_n^2 r_n <= e^beta c_0 S_1(q)/(N+2) * eta_N =: C_{beta,N} eta_N`.
All factors are explicit and independent of lattice volume. (The inequality is pointwise; `C_{beta,N}` depends only on beta and N.)

**General intermediate laws.** Let q be any nonnegative central density with q>=lambda>0 and (possibly signed) character coefficients a_n. Put `D_N = lambda^{-1} sum_{n>N} d_n^2 |a_n|`. Then `sup_theta |q-q_N|/q <= D_N`. If the tail has a geometric majorant `|a_{N+1+j}|<=|a_{N+1}| q^j`, then `D_N <= lambda^{-1} |a_{N+1}| S_1(q) <= C eta_N` because `eta_N >= (N+2)|a_{N+1}|`, giving the same volume-uniform propagation. Without a lower bound lambda or decay class, only Lemma A survives; see counterexamples in Sec. 7.

## 5. Theorem D: finite-volume Gibbs comparison (`PROVED`)

Let Lambda be any finite 4D lattice (torus or box) with P plaquettes and link Haar product dU. Set `Z(q)=int prod_p q(U_p) dU` (understood relative to a fixed normalized background weight) and `mu_q= prod_p q(U_p) dU / Z(q)`. If `(1-delta)q <= q_N <= (1+delta)q` pointwise with 0<=delta<1:
- **Partition function:** `(1-delta)^P <= Z(q_N)/Z(q) <= (1+delta)^P`.
- **Free energy density:** `|(1/P) log Z(q_N) - (1/P) log Z(q)| <= log((1+delta)/(1-delta)) = 2 artanh(delta) <= 2 delta/(1-delta)`, independent of volume.
- **Bounded observables:** the ratio `rho=prod_p (q_N/q) * Z(q)/Z(q_N)` satisfies `r^{-P}<=rho<=r^P` with `r=(1+delta)/(1-delta)`. Since `int rho dmu_q=1`, `mu_{q_N}` is dominated by `mu_q` with positive-part mass `<= r^P-1`; hence for every measurable `|F|<=1`, `|E_{q_N}[F]-E_q[F]| <= r^P-1`.
- **Local version:** if q_N=q outside a region R of P_R plaquettes, every inequality above holds with P replaced by P_R; no total-volume factor enters. This is the exact finite-region volume-uniform statement needed for block-local forms.

**Adaptive schedule corollary.** Given epsilon in (0,1): (i) density/free-energy density error <=epsilon requires `delta <= tanh(epsilon/2)`; (ii) total log-Z error <=epsilon_total on P plaquettes requires `delta <= tanh(epsilon_total/(2P))`; (iii) bounded observable error <=epsilon requires `delta <= ((1+epsilon)^{1/P}-1)/((1+epsilon)^{1/P}+1)`. Since `G_N(beta)` decreases geometrically once `q<1` and `G_N = O((beta/2)^N/(N+2)!)`, the least N with `G_N<=target` is finite and satisfies `N=N_pos(beta)+O(log P)`; exact least degrees are computed and certified by the interval engine. Substituting `delta=C_{beta,N}eta_N` gives the same theorem purely in terms of the additive tail eta_N.

## 6. Certified interval computations (`PROVED`)

Engine: 880-bit fixed-point outward-rounded integer intervals (no floating point in certificates); positive-series Bessel intervals with rigorous geometric tails; interval ratios r_n; Tail sums use explicit terms plus ratio-bound geometric remainder. All logs reproducible by `python3 certify.py`, `python3 tables.py`, `python3 multiplaquette.py`.

### 6.1 Tail and schedule table (from `tables.log`)

| beta | N_pos | eta_N upper | delta_N upper | C_betaN | C_betaN*eta_N upper |
|---:|---:|---:|---:|---:|---:|
| 10 | 22 | 2.35156982e-9 | 8.205719e-1 | 3.64781667e+8 | 8.57809561e-1 |
| 20 | 44 | 1.61638468e-17 | 1.900684e+0 | 1.22555463e+17 | 1.98096772e+0 |
| 50 | 112 | 7.44217813e-44 | 6.332027e-1 | 8.83511349e+42 | 6.57524884e-1 |
| 100 | 224 | 3.33078865e-87 | 5.364078e-1 | 1.67108327e+86 | 5.56602520e-1 |

At beta=10,50,100 the `C*eta` upper bound is <1, certifying positivity and the volume-uniform additive bound directly at N_pos; at beta=20 it is 1.98 (direct delta=1.90), requiring extra modes.

Minimal degrees for density error 1e-3 (`delta<=tanh(5e-4)`): beta=10: 27; 20: 50; 50: 117; 100: 229 (both multiplicative and additive C*eta routes give identical N).

4D torus total log error 1e-2, `P=6L^4` plaquettes:

| L | P | target delta | N_mult (beta=10,20,50,100) | excess over N_pos |
|---:|---:|---:|---|---|
| 8 | 24576 | 2.0345e-7 | 31, 54, 122, 234 | 9, 10, 10, 10 |
| 16 | 393216 | 1.2716e-8 | 33, 56, 124, 236 | 11, 12, 12, 12 |
| 32 | 6291456 | 7.9473e-10 | 34, 57, 125, 237 | 12, 13, 13, 13 |

Additive `C*eta` gives the same four degrees at every L (31/54/122/234; 33/56/124/236; 34/57/125/237).

### 6.2 Strict N_pos(20)=44 certificate (`certify.log`)

- All m=1..43: certified q_m(x_m)<0 at explicit dyadic rationals (e.g. m=41 x=-0.98316503, q_m upper -6.24e-15; m=42 x=-0.9935, q_m upper -1.82e-15; m=43 x=-1, q_m upper -2.26e-15; m=1..3 negative by O(1)).
- q_44(x)>0 on [-1,1]: adaptive Bernstein certificate, 11 intervals tested, all Bernstein coefficients outward-positive. (q_44(-1) interval [1.007e-15,1.162e-15].)
- beta=10 replication: 21/21 negative witnesses m=1..21 and q_22>0 by 7 Bernstein intervals. Independent eta/delta values at beta=50,112 and beta=100,224 match the inherited report numbers; no inherited erratum found.

## 7. Multi-plaquette testbed and exact obstructions (`PROVED`/`COUNTEREXAMPLE`)

### 7.1 Exact 2D 1xL torus formula (`PROVED`)
For a central density q=sum d_n a_n chi_n on a 2D torus of size 1xL (L plaquettes), gauge fixing all but the L horizontal links gives plaquette holonomies g_{x+1}g_x^{-1}, and Peter-Weyl yields
`Z_L(q)=sum_{n>=0} d_n^2 a_n^L`, `Z_L(q_N)=sum_{n<=N} d_n^2 a_n^L`; truncation error `E_L(N)=sum_{n>N} d_n^2 a_n^L`. For Wilson `a_n=r_n>0`, E_2(N)=eta_N^2 exactly (sharpness of Lemma A on L=2) and E_L<=E_2 for L>=2 since 0<a_n<=1, while E_1(N)=sum d_n^2 r_n ~ N*eta_N:

| beta | N | eta_N upper | E1 upper | E2=eta_N^2 upper | E3 upper | E1/eta_N |
|---:|---:|---:|---:|---:|---:|---:|
| 10 | 22 | 2.3516e-9 | 6.9738e-8 | 5.5299e-18 | 5.1346e-28 | 29.7 |
| 20 | 44 | 1.6164e-17 | 9.2277e-16 | 2.6127e-34 | 8.6664e-53 | 57.1 |
| 50 | 112 | 7.4422e-44 | 1.0517e-41 | 5.5386e-87 | 3.4109e-132 | 141.3 |
| 100 | 224 | 3.3308e-87 | 9.3389e-85 | 1.1094e-173 | 4.5609e-260 | 280.4 |

So additive eta_N controls L>=2 partition functions uniformly (E_L<=eta_N^2) but not the L=1 lattice evaluation q(e) (ratio ~N). This is an exact multi-plaquette distinction, not an asymptotic guess.

### 7.2 Non-Wilson zero density (`COUNTEREXAMPLE`)
Let gamma=1/10 and `q_raw(theta)=(1+cos theta)e^{gamma cos theta}>=0`, normalized by `q_raw(0)` so a_0=1. Since `1+cos theta=(1+chi_1/2)`, all character coefficients are positive and infinite. With b_n=d_n^2 a_n, interval evaluation gives b_0=1, b_1=1.074, b_2=7.683e-2, b_3=2.519e-3,...; after n=1 the sequence decreases (for n>=20, c_{n+1}/c_n<=0.1/[2(n+2)]<=0.0023 gives domination), so every partial sum S_N(pi)=sum_{n<=N}(-1)^n b_n is nonzero and alternates in sign; indeed q_{z,1}(pi)<0 while q_z>=0. Because q_z(pi)=0 and q_{z,N}(pi)!=0, every finite delta obeys max_{theta}|q_{z,N}-q_z|/q_z = infinity. Thus Lemma B has no non-Wilson extension without a positivity floor; only additive Lemma A applies.

### 7.3 Slow-decay intermediate law: additive eta does not bound point evaluations (`COUNTEREXAMPLE`)
Take eps=1/4 and `q_eps = 1 + sum_{n>=1} d_n a_n chi_n`, `a_n=eps/[(n+1)^2 n^2]` (so d_n^2 a_n=eps/n^2). Then `q_eps >= 1 - eps*pi^2/6 > 0.589`, integral 1, and `q_eps(e)-q_{eps,N}(e)=eps sum_{n>N}1/n^2 in [eps/(N+1),eps/N]`, while `eta_N^2=eps^2 sum_{n>N}1/[(n+1)^2 n^4]<=eps^2/(5N^5)`. At N=10,20,50,100,200 the certified lower bound ratios `err_lo/eta_upper = 64.3, 190.5, 775.1, 2214, 6293` grow like N^{3/2}. Hence no constant C can bound `|q(e)-q_N(e)|<=C eta_N`; relative decay (Lemma B/Theorem C) is essential.

### 7.4 P-replica amplification (measure-theoretic obstruction)
For normalized q,q_N>=0 with q_N/q unbounded and a set A carrying positive q_N mass but q_N(A)/q(A)>1, the P-fold product measure `mu_q^P` has `mu_{q_N}^P(A^P)/mu_q^P(A^P)=(q_N(A)/q(A))^P -> infinity`; choosing P~1/|log q_N(A)| makes the bounded observable `1_{A^P}` expectation difference bounded away from 0 while `||q-q_N||_1<=eta_N` is arbitrarily small along a sequence N. Thus no volume-uniform multi-plaquette bound follows from additive eta_N without a relative lower bound (Theorem C/D supply the missing hypothesis).

## 8. Red-team audit and inherited constants

- Audited report Lemma A/B definitions, q=beta/[2(N+2)], c_n=2I_{n+1}/beta, delta_N=e^beta sum d_n^2 c_n: all reproduced; eta_N and delta_N values at beta=10,20,50,100 agree to printed precision. No erratum found.
- Coding audit: 520-bit fixed-point underflows when squaring eta terms at beta=100 (eta^2~1e-173); switched to 880 bits in the final engine. Certificates use only integer floor/ceil (`IV.*`) and are independent of floats, which only choose witness locations/schedule table display. All interval bounds are outward; geometric remainders use the exact ratio bound.
- Scope audit: Theorem D is an exact finite-volume Gibbs comparison for any positive central law and any finite 4D lattice, but it is a measure-comparison statement about the single-plaquette density. It does not prove that the actual 4D Wilson single-plaquette law approximates a coarse non-Wilson law, nor any H2/ULBL/mass-gap input. Counterexamples are labeled model statements.

## 9. Consumer bridge

- **C02 fixed-box transfer trace:** use Theorem D with P=6L^4; certified schedule gives N=N_pos+O(log P) for total log-Z error eps; e.g. eps=1e-2 degrees in Sec. 6.1. Any allowed trace error tau translates to log error `eps=log(1+tau/Z_lower)`, or relative error `e^eps-1`.
- **C05 tuned-box zero-free:** intermediate block laws q>=lambda>0 with geometric coefficient tails satisfy Theorem C/D with `D_N<=C eta_N`; local R version removes total volume. If the intermediate law has zeros or slow tails, use only Lemma A and the counterexamples dictate what extra hypothesis (floor/decay) is missing.
- **C09 exact character series:** Lemma A gives exact truncation remainder `sum_{n>N} d_n a_n f_n` (zero on chi_m for N>=m) and `eta_N` is the sharp norm; engine output intervals for r_n, eta_N, delta_N and arbitrary finite character sums.

## 10. Files and reproducibility

`engine.py` (interval arithmetic, Bessel, tail sums, C_fast), `bern.py` (power-to-Bernstein certificate), `certify.py` -> `certify.log` (beta=20 new strict certificate, beta=10 replication), `tables.py` -> `tables.log`, `multiplaquette.py` -> `multiplaquette.log`, `zero_density.py`, `probe.py`, `findwit.py`, `probe42.py`, `testbern*.py`, `certify.log`, `tables.log`, `multiplaquette.log`. Run `python3 certify.py`, `python3 tables.py`, `python3 multiplaquette.py`; pure Python 3 stdlib, deterministic.

## 11. Final labels

`PROVED`: Lemma A (exact additive truncation), Lemma B (Wilson relative bound/geometric majorant), Theorem C (volume-uniform additive-to-relative bound), Theorem D (finite-volume/local Gibbs comparison and schedule corollary), exact 2D 1xL torus formula `Z_L=sum d_n^2 a_n^L`, certified intervals for beta=20 N_pos=44 and beta=10 N_pos=22, and certified tables.
`COUNTEREXAMPLE`: zero-density non-Wilson law with q_{z,N}(pi)!=0 (no finite multiplicative delta), slow-decay intermediate law with error/eta_N ~ N^{3/2}, P-replica amplification, L=1 lattice evaluation not bounded by eta_N.
`NUMERICAL`: high-precision values printed above (all backed by interval certificates).
`OPEN`: actual 4D SU(2) Wilson H2, ULBL, continuum existence, and mass gap; no toy/model/certified finite-volume comparison is an actual 4D Wilson proof.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
