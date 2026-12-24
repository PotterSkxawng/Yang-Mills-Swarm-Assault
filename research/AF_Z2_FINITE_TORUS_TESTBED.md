# Exact finite-group testbeds for stochastic and optimization formulations: Z_2 gauge theory on small 2D and 3D tori

## Integrator card

- **One-line public summary:** Exact enumeration of the Z_2 Wilson-action landscape and exact/certified local single-link heat-bath spectral gaps on small 2D and 3D tori give a reproducible finite-group benchmark, a small genuine barrier excess in 3D, a sharp non-uniformity warning against single-plaquette-to-volume inference, and one exact erratum in the trace-bootstrap dimension count.
- **Claims and labels:**
  1. `PROVED` (finite Z_2 model class, d=2): the single-link minimax barrier equals the initial unsatisfied-plaquette count for every state; non-ground local minima are exactly flat, non-strict plateaus and have no activation barrier above their own energy.
  2. `NUMERICAL` exact integer enumeration (finite Z_2 model class, d=2,3): exact counts of gauge orbits, ground states, local minima, strict local minima, energy histograms and minimax barriers on 2D tori L=2,3,4 and the 3D torus L=2; in 3D L=2 exactly 48 states (48 local minima) have barrier excess 2 (energy 4, barrier 6), and no state has larger excess.
  3. `PROVED` plus certified rational bracket (finite Z_2 local dynamics, d=2,L=2): at tanh(beta)=1/2 (r=e^(2 beta)=3, beta=log(3)/2), the exact rational local single-link heat-bath chain on 32 gauge orbits is stochastic and reversible, and its spectral gap lies in the exact rational bracket (0.07278, 0.07279981378169509), width below 2e-5; the single-plaquette local heat-bath gap is exactly 1/2.
  4. `NUMERICAL` (finite Z_2 local dynamics, d=2,L=3): at the same coupling the 1024-orbit local heat-bath gap is 0.058068395185 with Ritz residual 1.3e-12, strictly below the L=2 gap; the single-plaquette benchmark is not a volume-uniform lower bound even in this toy model class.
  5. `ERRATUM` (trace-bootstrap bookkeeping): the Thue-Morse Prouhet transfer-matrix counterexample has dimension 2^K, not 2^(K+1) or 2^m; for K=2 the explicit strictly positive rational pair is 4x4 (not 8x8), and the K=3 diagonal PSD 8x8 pair has traces (60, 620, 7200, 89924) versus (60, 620, 7200, 88388), first difference 1536 at fourth power. The strictly positive K=3 realization remains open here.
- **Scope:** all explicit computations are finite Z_2 lattice gauge theory on small periodic boxes at one rational coupling. They are model-class / finite-group testbeds. **Actual 4D SU(2) Wilson existence, mass gap, continuum limit, Osterwalder-Schrader/Wightman reconstruction and the Clay problem remain OPEN; nothing below is an actual 4D Wilson theorem.**
- **Exact constants:** 2D/3D Z_2 torus sizes as in the tables; t=tanh(beta)=1/2; r=3; beta=log(3)/2=0.549306144334055; L=2 gap bracket (0.07278, 0.07279981378169509), exact upper spectral eigenvalue bound 46361/50000; single-plaquette local gap 1/2; K=3 trace difference 1536 = 4! * 2^6.
- **Files:** `testbed.py` (pure-stdlib exact landscape enumeration), `spectral.py` (exact rational chain plus pure-stdlib Lanczos and exact LDL gap certificate), `audit_c25.py` (Thue-Morse power-sum and dimension audit), `verify.py` (independent 98-assertion constant/hygiene checker), `landscape_results.json`, `spectral_results.json`, `audit_c25_results.json`.
- **Opening exploited:** the prior moonshot package gave an exact single-plaquette central heat-bath gap, a trace-only transfer-matrix counterexample, and a 2D exact-RG non-closure; its next-step list asked for local single-link dynamics on small lattices and strictly positive higher-K realizations, while the global ledger asked for exact stochastic/optimization finite-group testbeds tied to the alternate-formulation item.
- **Ledger item moved:** alternate-formulation item C20-L3 receives an exact, reproducible finite-group benchmark and a decisive finite-scope obstruction list (landscape plateau structure, 3D barrier excess 2, local heat-bath gap drop 0.07280 to 0.05807 versus single-plaquette 0.5) plus an inherited-constant/dimension erratum; the actual 4D target is unchanged and stays OPEN.

---

## 1. Setup and exact encoding

Let G=Z_2 and let Lambda be the d-dimensional periodic cubic torus with L sites per direction. Links are bits s_e in {0,1}, plaquettes have holonomy sigma_p = sum of the four boundary link bits mod 2, and tau_p=(-1)^sigma_p is +1 for a satisfied plaquette. The Wilson action is

  S(s) = -beta * sum_p tau_p = -beta*P + 2*beta*|U(s)|,

where U(s) is the set of unsatisfied plaquettes and P is the number of plaquettes. Only |U| matters for energy differences.

A maximal tree of links (V-1 edges) is gauge fixed to 0, leaving n = E - V + 1 independent cycle bits. The gauge-fix map is linear over F_2, so every physical single-link flip is XOR with a fixed n-bit mask on the gauge-fixed state. All 2^n gauge orbits are enumerated exactly. For d=2,L=2: V=4,E=8,P=4,n=5 (32 orbits). For d=2,L=3: V=9,E=18,P=9,n=10 (1024 orbits). For d=2,L=4: V=16,E=32,P=16,n=17 (131072 orbits). For d=3,L=2: V=8,E=24,P=24,n=17 (131072 orbits). The code asserts the incidence identities and that each edge belongs to exactly 2(d-1) plaquettes (2 in 2D, 4 in 3D).

A state is a single-link local minimum iff for every edge e, with k_e=2(d-1) incident plaquettes and u_e unsatisfied incident plaquettes, 2*u_e <= k_e (no flip strictly lowers |U|). Strict local minimum means 2*u_e < k_e for every e. The minimax barrier from state s to the flat ground-state set is the minimum over single-link paths to ground of the maximum |U| along the path; it is computed by an exact bucket flood from the ground states. Physical action barrier is 2*beta times this integer.

---

## 2. Exact Z_2 energy landscape

### 2.1 Enumeration results

All numbers below are exact integers from exhaustive enumeration and are reproduced by `testbed.py`.

| Torus | Gauge orbits | Ground states | Local minima (strict) | Global max barrier | Barrier excess states | Sublevel <=2 connected? |
|---|---:|---:|---:|---:|---:|---|
| d=2, L=2 | 32 | 4 | 12 (4) | 4 | 0 | yes (28 states) |
| d=2, L=3 | 1024 | 4 | 76 (4) | 8 | 0 | yes (148 states) |
| d=2, L=4 | 131072 | 4 | 1500 (4) | 16 | 0 | yes (484 states) |
| d=3, L=2 | 131072 | 8 | 2752 (56) | 24 | 48 | no (8 states) |

Energy histograms (number of states at each unsatisfied-plaquette count):

- d=2,L=2: {0:4, 2:24, 4:4}.
- d=2,L=3: {0:4, 2:144, 4:504, 6:336, 8:36}.
- d=2,L=4: {0:4, 2:480, 4:7280, 6:32032, 8:51480, 10:32032, 12:7280, 14:480, 16:4}.
- d=3,L=2: {0:8, 4:336, 6:1792, 8:12408, 10:26880, 12:48224, 14:26880, 16:12408, 18:1792, 20:336, 24:8}. No energy-2 configurations exist on the 3D torus; the smallest nonzero excitation has 4 unsatisfied plaquettes.

Local minima by energy:

- d=2,L=2: {0:4, 2:8}.
- d=2,L=3: {0:4, 2:72}.
- d=2,L=4: {0:4, 2:352, 4:912, 6:224, 8:8}.
- d=3,L=2: {0:8, 4:144, 6:256, 8:1992, 12:352}.

Barrier histograms:

- d=2,L=2: {0:4, 2:24, 4:4}.
- d=2,L=3: {0:4, 2:144, 4:504, 6:336, 8:36}.
- d=2,L=4: equals the energy histogram exactly (barrier = energy for all 131072 states).
- d=3,L=2: {0:8, 4:288, 6:1840, 8:12408, 10:26880, 12:48224, 14:26880, 16:12408, 18:1792, 20:336, 24:8}. Compared with the energy histogram, exactly 48 states at energy 4 are promoted to barrier 6; all other states have barrier equal to energy. For local minima: 96 at barrier 4, 304 at barrier 6, 1992 at barrier 8, 352 at barrier 12; since 144 local minima start at energy 4 and 256 at energy 6, the 48 promoted states are exactly 48 local minima (energy 4, barrier 6).

### 2.2 Two-dimensional theorem: no activation barrier above the starting energy

**Proposition (finite Z_2 tori, d=2, L>=2).** For every configuration on the 2D torus there is a single-link path to the ground-state set along which |U| never increases. Hence the minimax barrier equals |U(s)| and the action barrier equals the starting excess action 2*beta*|U(s)|.

**Proof.** In 2D each link belongs to exactly two plaquettes, so flipping a link toggles exactly those two adjacent plaquettes. Two unsatisfied plaquettes exist because product over all plaquettes of tau_p is 1, so |U| is even. Let p and q be distinct unsatisfied plaquettes and take a shortest path in the plaquette adjacency graph of the torus (connected for L>=2). If the first step goes to an unsatisfied plaquette, flipping their shared link removes both (|U| decreases by 2). Otherwise the neighbour is satisfied; flipping the shared link moves the unsatisfied plaquette one step along the path (|U| unchanged). Continue moving it until it meets an unsatisfied plaquette; flipping the last shared link then removes both. Repeating reaches |U|=0 without ever increasing |U|. The initial state has value |U(s)| on every such path, so the minimal maximum equals |U(s)|. QED

Consequently the 2D local minima are exactly the configurations whose unsatisfied plaquettes form an independent set in the plaquette torus (no two share a link), with even cardinality; this matches the enumerated counts 12, 76 and 1500. In 2D all non-ground local minima are non-strict plateaus: strict single-link descent can stop at energy 2, but an arbitrarily small plateau move at zero energy cost can continue to ground. This is a sharp negative test for the naive optimization story that a nonconvex Wilson energy necessarily traps greedy descent behind a positive activation barrier. It does not say the plateaus are dynamically harmless: the heat-bath gap in Section 3 still drops rapidly with volume because the zero-energy/entropic paths dominate.

### 2.3 Three-dimensional counterexample to barrier = energy

At d=3,L=2 each link belongs to 4 plaquettes, so a single flip toggles 4 plaquettes and can create two extra unsatisfied plaquettes while removing others. Exhaustive enumeration finds exactly 48 states at energy 4 whose minimax barrier is 6; no state has barrier above energy plus 2. There are also 56 strict local minima (8 ground plus 48 non-ground), whereas in 2D the only strict minima are the 4 ground states. Thus the 3D finite-group landscape already exhibits genuine small activation barriers and strict metastable states absent in 2D. The effect is tiny (excess barrier 2, i.e. action excess 4*beta = 2.1972 at beta=log(3)/2) and occurs in a 2x2x2 box only; it is not evidence for a 4D SU(2) barrier, phase transition or exponential metastability.

---

## 3. Local single-link heat-bath dynamics

At each step choose one of the E links uniformly and resample it from its exact conditional Gibbs distribution given all other links (heat bath). For Z_2, if A_e = sum over the k_e incident plaquettes of tau_p, the probability to keep the current link value is r^A/(1+r^A) with r=e^(2 beta). Choosing tanh(beta)=1/2 gives r=3 and beta=log(3)/2, so all transition probabilities are rational. The chain is reversible with respect to pi(s) proportional to r^{-|U(s)|}. We deflate the constant eigenvector sqrt(pi), so lambda_2 is the largest remaining eigenvalue and the spectral gap is 1-lambda_2. Since each heat-bath projection is PSD, 0 <= lambda_2 < 1.

### 3.1 Single-plaquette benchmark (local single-link update)

A single Z_2 plaquette has four links and one gauge-fixed bit. Every link flip toggles the sole plaquette; the conditional probability to keep the current sign is (1+t)/2 = 3/4 with t=tanh(beta)=1/2, so the 2-state kernel is [[3/4,1/4],[1/4,3/4]], lambda_2 = 1/2, and the local single-link heat-bath gap is exactly 1/2. This is a local-link benchmark, not the global central heat-bath walk on one SU(2) plaquette from the seed report; the two are different Markov chains and no constant is inherited between them.

### 3.2 Exact rational certificate on the 2D L=2 torus (32 orbits)

For t=1/2, r=3, the 32x32 rational transition matrix P has entries with denominators dividing 80; exact Fraction arithmetic verifies row sums 1, nonnegativity and pi_i P_ij = pi_j P_ji for all i,j. Two independent numerical eigensolvers (Lanczos and dense deflated power iteration) give lambda_2 = 0.9272001873 and gap = 0.0727998127, with Lanczos residual 7.7e-15. Exact certificates bracket lambda_2:

- Lower bound: rationalizing the deflated power eigenvector (denominators <= 10^6) and projecting to exact pi-mean zero gives an exact rational Rayleigh quotient lambda_2 >= 0.9272001862183049, hence gap <= 0.07279981378169509.
- Upper bound: on the 31-dimensional pi-mean-zero subspace with rational basis b_i = e_i - (pi_i/pi_last) e_last, exact rational LDL^T of u*I - P at u = 46361/50000 = 0.92722 has all pivots positive (positive definite). Hence lambda_2 < 0.92722 and gap > 0.07278.

Therefore the gap lies in the exact rational bracket (0.07278, 0.07279981378169509), width below 2.0e-5. The leading Ritz values are [0.9272001873, 0.9000000000, 0.7828427125, 0.7500000000, 0.5000000000] (the values 0.9, 0.75 and 0.5 are exact up to numerical error).

### 3.3 2D L=3 torus (1024 orbits)

Pure-stdlib symmetric Lanczos with full reorthogonalization (50 steps) gives lambda_2 = 0.9419316048153, gap = 0.0580683951847, Ritz residual 1.26e-12; leading Ritz values [0.9419316048, 0.9243179855, 0.9038988814, 0.8971339038, 0.8474264425]. This is a numerical eigenvalue computation on a matrix with exact rational entries, not an interval certificate; the residual is small and the Ritz values are well separated.

### 3.4 Volume comparison and strict scope

| System | Orbits | Coupling | Spectral gap | Evidence |
|---|---:|---|---:|---|
| Single plaquette | 2 | t=1/2 | 0.5 exactly | exact 2-state chain |
| 2D L=2 torus | 32 | t=1/2 | in (0.07278, 0.07279981378) | exact rational Markov checks + exact LDL/Rayleigh bracket |
| 2D L=3 torus | 1024 | t=1/2 | 0.058068395185 | Lanczos, residual 1.3e-12 |

The gap drops from 0.07280 to 0.05807 (a factor 0.798) on going from L=2 to L=3, while the single-plaquette local gap 0.5 is 6.9 and 8.6 times larger. Thus even in finite Z_2 gauge theory the single-plaquette value is not a lower bound for torus dynamics, and any alternate stochastic formulation that replaces a volume-uniform gap by a single-plaquette calculation is refuted already at this toy level. No thermodynamic limit, decay rate, or SU(2) conclusion is claimed: only L=2 and L=3 finite boxes were diagonalized, and Z_2 is a finite abelian group in d=2.

---

## 4. Inherited-constant audit and erratum in the trace-bootstrap counterexample

The seed trace-bootstrap theorem uses parity classes A_m (even popcount subset sums of {1,2,4,...,2^(m-1)}) and B_m (odd popcount), with m=K+1, and states traces agree for n=1..K with first difference (-1)^m m! 2^(m(m-1)/2). Exact enumeration for m=1..8 confirms the power sums and the first-difference formula. However the seed report states dimension 2^(K+1) in its theorem paragraph (and 2^m), while |A_m|=|B_m|=2^(m-1)=2^K because only half of the 2^m subsets have each parity. Its own explicit K=2 strictly positive rational example is 4x4 (spectra {0,3,5,6} and {1,2,4,7}), confirming 2^K=4, not 2^(K+1)=8. The open-item wording listing an 8x8 K=3 target is consistent with 2^K; the theorem sentence needs the correction.

The concrete K=3 diagonal PSD pair is:

- A_4 = {0,3,5,6,9,10,12,15}, B_4 = {1,2,4,7,8,11,13,14}, both of size 8 = 2^3.
- Trace powers: both (60, 620, 7200) for n=1,2,3; at n=4, A gives 89924 and B gives 88388, difference 1536 = 4!*2^6.
- Diagonal mass gaps: log(15/12)=log(5/4)=0.2231435513 versus log(14/13)=0.0741079722.

This diagonal K=3 pair is nonnegative PSD (entries include zero), not strictly positive; a strictly positive rational 8x8 realization is not delivered here and remains open. The seed's K=2 strictly positive 4x4 pair is unaffected.

---

## 5. Toy-to-Wilson scope audit and overclaim flags

1. **Finite group vs continuous SU(2):** all computations use Z_2 gauge fields, not SU(2). Z_2 has 2 states per link and abelian curvature; it cannot test continuous Haar measure, nonabelian fusion, toron curvature or SU(2) character chaos.
2. **Dimension and size:** enumerated boxes are 2D L=2,3,4 (up to 4x4) and 3D 2x2x2. There is no 4D lattice in this report. A 3D 2x2x2 barrier excess of 2 does not imply a 4D SU(2) phase transition, exponential metastability, or mass gap.
3. **Finite-box spectral data vs infinite volume:** the gap drop 0.07280 to 0.05807 is a two-point finite-size observation at one coupling. It refutes single-plaquette lower bounds, not the existence of a positive thermodynamic gap, and it supplies no rate law. The L=3 value is numerical with residual, not an exact interval.
4. **Dynamical gap vs physical mass gap:** the heat-bath spectral gap is a discrete-time Markov-chain mixing spectral gap in a finite toy model; it is not the transfer-matrix mass gap of a 4D SU(2) Wilson theory, not an energy gap in a Hilbert space, and not a Clay mass gap.
5. **Optimization landscape:** exact counts show local minima exist at positive density in 2D (e.g. 1500 of 131072 states at L=4) but have no activation barrier above their own energy; strict local minima reduce to ground in 2D. In 3D small excess barriers appear. Neither result proves that optimization/random-geometry methods succeed or fail for 4D SU(2) Wilson; only that naive barrier-based obstruction claims must be checked dimension by dimension.
6. **Trace-bootstrap erratum scope:** correcting 2^(K+1) to 2^K weakens nothing in the counterexample (it makes the required dimension smaller); it does not give a strictly positive K=3 matrix and does not touch the actual 4D target.

Every label in this report applies only to the stated finite Z_2 model class or to the trace-family audit. Actual 4D SU(2) Wilson existence, uniqueness, mass gap and the Clay statement remain OPEN.

---

## 6. Reproduction and checks

Run from this report's companion directory with Python 3 standard library only:

- `python3 testbed.py` -> exact landscape counts and barriers; writes `landscape_results.json`.
- `python3 spectral.py` -> exact L=2 rational checks and gap bracket, L=3 Lanczos; writes `spectral_results.json`.
- `python3 audit_c25.py` -> exact Thue-Morse power sums for m=1..8 and dimension erratum; writes `audit_c25_results.json`.
- `python3 verify.py` -> rechecks 98 assertions over the result files and public report text.

Check summary: `python3 verify.py` reports 98 PASS / 0 FAIL (exact integer identities, rational Markov checks, exact rational L=2 gap bracket, L=3 residual bound, audit identities for m=1..8, and public-text hygiene); L=2 exact rational bracket certified, L=3 numerical Ritz residual below 1e-11. No unlicensed material was copied; no external source is used for the computations. The 4D SU(2) Wilson status remains OPEN.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
