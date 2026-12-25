# Exact link-matching entropy constants and the F=20 one-doubled embedded cap shell

## Summary card

- **Claims and labels.**
  1. **Theorem A (analytic asymptotics, proved; exact finite checks).** For degree r >= 2 and equal sheet number k, the coloured-corner matching count nadm(k^r) and link weight L(k^r) = 2^(rk/2)/(rk/2+1)! nadm(k^r) have the exponential generating function nadm(k^r) = (k!)^r [x_1^k ... x_r^k] exp(sum_{i<j} x_i x_j). For r >= 3, nadm(k^r) ~ C_r (k(r-1)/e)^(rk/2) and L(k^r) ~ [C_r / ((rk/2+1) sqrt(pi r k))] alpha_r^k, with alpha_r = (4(r-1)/r)^(r/2) and C_r = sqrt(2) ((r-1)/(r-2))^((r-1)/2). Hence lim_k L(k^r)^(1/k) = alpha_r, with alpha_2 = 2, alpha_3 = (8/3)^(3/2), alpha_4 = 9, alpha_6 = (10/3)^3 = 1000/27. Exact rational constants include alpha_3^2 = 512/27, alpha_4^2 = 81, alpha_6^2 = 10^6/729, C_3^2 = 8, C_4^2 = 27/4, C_6^2 = 2(5/4)^5. The normalized ratio R(t) = L(2t,2t,2t)/L(2t,2t)^(3/2) satisfies R(t)^2 = (2t)!^6 (2t+1)^3 / ((t!)^6 (3t+1)!^2) and R(t) ~ [8/(3 sqrt(6 pi))] (64/27)^t, with exact base alpha_3^2/2^3 = 64/27 per unit sheet and R(1)^2 = 3.
  2. **Theorem B (exact finite enumeration, proved; conditional on the published boundary-class cache for n <= 18).** The F=20 one-doubled embedded-base cap shell has 6,476 all-degree-2 base classes of size 18: 6,380 connected spheres (chi0=2) and 96 disconnected unions of a size-6 and a size-12 sphere (chi=4). There are 19,428 caps = 19,140 sphere caps (exactly 3 per base, k0-sum 172,260, weight (260/27, 12), 32 states, normal embedded table) + 288 bridge caps (3 per disconnected base, k0-sum 2,592). Every bridge cap links the two components through one q-link covered twice by the size-6 cube component and three q-links covered twice by the size-12 component; its support is connected with exact connected weight = total weight = 16/3, 32 states, all connected, per-monodromy sums 8/3 + 8/3. Exact aggregate term: R_caps20^(1d,emb) = a1 u^18 q_eff^19 Psi^36 (1658800 + 13824) = 1,672,624 a1 u^18 q_eff^19 Psi^36. Total-weight aggregate 2,080,944.
  3. **Control (proved).** The same code on the n=16 cache replays 768 sphere caps (k0-sum 6,144, weight 260/27, tot 12) and 24 torus anomalous caps (k0-sum 192, weight 3, tots 3) over 828 sphere plus 3 torus bases.
  4. **New profile-degenerate pair (counterexample to profile-only weights).** A connected-sphere F=20 cap and a 6+12 bridge F=20 cap have identical n=19, F=20, base profile {2:36}, support link-degree profile {2:32, 3:4}, q-profile (3,3,3,3), full link-vector multiset 32*(1,1) + 4*(1,1,2), local link product (4/3)^4 = 256/81 and 32 states, yet weights (260/27, 12) vs (16/3, 16/3): connected ratio 65/36, gap 116/27, total ratio 9/4.
  5. **Open.** F=20 seam-base sectors (bases with degree-4 or degree-6 links), multi-doubled F=20 sectors, F=22 shells, all-order weighted multi-sheet tails, crossover, and all actual 4D SU(2) Wilson targets remain open.
- **Scope.** Fixed-coupling 4D SU(2) strong-coupling polymer/sheet combinatorics on the lattice. Theorem A is exact algebra and asymptotics of matching counts. Theorem B is exact finite enumeration over the published n=16,18 boundary-class cache (cube fillings of at most 4 cubes) and inherits its support-census completeness caveat; weights are exact rational state sums. No actual-Wilson mass gap, crossover, continuum or Clay claim is made.
- **One-line summary.** Exact coloured-corner link-matching asymptotics give sharp multi-sheet entropy constants alpha_r = (4(r-1)/r)^(r/2), and a new F=20 one-doubled cap census finds 19,428 embedded-base caps including a previously unseen 288-cap 6+12 bridge class of weight 16/3 that breaks profile-only weight rules.

## 1. Link matching and Theorem A

At a link incident to r plaquettes with sheet numbers k_1,...,k_r (2m = sum_i k_i), nadm(k_1,...,k_r) counts perfect matchings of the 2m labelled coloured corners with no equal-colour pair, and L(k_1,...,k_r) = 2^m/(m+1)! nadm(k_1,...,k_r). Inclusion-exclusion gives nadm(k_1,...,k_r) = sum_{j_i=0}^{floor(k_i/2)} (-1)^J prod_i k_i!/((k_i-2j_i)! 2^{j_i} j_i!) (2m-2J-1)!! with J = sum_i j_i. For r=3, nadm(a,b,c) = a!b!c!/(x!y!z!) with x=(a+b-c)/2, y=(a+c-b)/2, z=(b+c-a)/2 when these are nonnegative integers. The exponential generating function is exp(sum_{i<j} x_i x_j), because an admissible matching is an unordered set of cross-colour pairs.

For the asymptotics, nadm(k^r) = (k!)^r [x_1^k...x_r^k] exp(e_2(x)); the coefficient integral on x_j = x exp(i theta_j) with x = sqrt(k/(r-1)) has two equal dominant saddle points at theta = 0 and theta = (pi,...,pi) (rk is even), and expanding e_2(x exp(i theta)) - i k sum theta_j = rk/2 - (1/2) theta^T H theta + O(|theta|^3) with H = (k/(r-1)) M, M = (r-2)I + J, det M = (2r-2)(r-2)^(r-1), yields the Gaussian integral. Multiplying by (k!)^r and applying Stirling to (k!)^r and (rk/2+1)! gives Theorem A. This is a standard two-saddle Laplace argument; finite exact checks confirm the constants.

Exact table of L(k^r) (exact fractions; decimals in parentheses):

| r \ k | 2 | 4 | 6 | 8 | alpha_r | C_r |
|---:|---:|---:|---:|---:|---:|---:|
| 2 | 4/3 | 16/5 (3.2) | 64/7 (9.142857) | 256/9 (28.444444) | 2 | L(k,k)=2^k/(k+1) |
| 3 | 8/3 (2.666667) | 768/35 (21.942857) | 5120/21 (243.809524) | 4014080/1287 (3118.943279) | (8/3)^(3/2) = 4.354648 | 2 sqrt(2) = 2.828427 |
| 4 | 8 | 9088/35 (259.657143) | 12004352/1001 (11992.359640) | 462127104/715 (646331.613986) | 9 | 3 sqrt(3)/2 = 2.598076 |
| 6 | 4832/63 (76.698413) | 40638464/1001 (40597.866134) | 636680593817600/20369349 (31256796.366816) | 26775293179205779456/946551177 (2.828721133e10) | (10/3)^3 = 37.037037 | sqrt(6250/1024) = 2.470534 |

The finite diagnostic ratio L(k^r)(rk/2+1) sqrt(pi r k)/alpha_r^k approaches C_r (for r=3 at k=8 it is 2.7227; for r=4 at k=8 it is 2.5593; for r=6 at k=8 it is 2.4527). The degree-r link-matching entropy per sheet is the explicit constant alpha_r; relative to degree-2 matching L(k,k)^(r/2) ~ (2^(r/2))^k, the normalized ratio grows like [2(r-1)/r]^(rk/2), so no degree-2-normalized factorization can hold. This is a finite/algebraic input to the weighted-tail problem, not a tail proof.

## 2. The F=20 one-doubled embedded-base cap shell

A one-doubled cap has a mod-2 closed base S0 (k_p=1 on S0) and one exterior plaquette q with k_q=2. The embedded-base sector requires s0 all-degree-2 (each base link meets exactly two base plaquettes) and each of the four q-links covered by exactly two base plaquettes. Then F = |S0| + 2 and support size n = |S0| + 1. For F=20, |S0|=18: screening all 15,348 size-18 boundary classes leaves 6,476 all-degree-2 bases; the remaining 8,872 have degree-4 or degree-6 links and belong to seam-base sectors not counted here.

**Theorem B (exact finite enumeration).**
1. The 6,476 all-degree-2 size-18 bases split into 6,380 connected spheres (chi0=2) and 96 disconnected unions of two spheres of sizes 6+12 (chi=4).
2. Every base carries exactly 3 admissible embedded q-plaquettes: 19,140 sphere caps plus 288 bridge caps, 19,428 total.
3. Sphere caps: 32 states; connected weight 260/27, total weight 12; state statistics (components, chi) = (1,0):10, (1,2):20, (2,4):2; k0-sum 172,260; aggregate connected coefficient 172,260 * 260/27 = 1,658,800; aggregate total weight 172,260 * 12 = 2,067,120.
4. Bridge caps: all 288 lie on the 96 disconnected bases, with one q-link covered twice by the size-6 cube component and three q-links covered twice by the size-12 component (signature ((6,6),(12,12),(12,12),(12,12))). Every one of the 288 was evaluated by exact surface traversal: connected weight = total weight = 16/3, 32 states, all connected, statistics (1,-1):4, (1,0):12, (1,1):12, (1,2):4; per-monodromy sums mu=id 8/3 and mu=swap 8/3; k0-sum 2,592; aggregate connected coefficient 2,592 * 16/3 = 13,824.
5. All caps have support links L=36 and support size n=19; the mean k0 per base is 9 (sphere k0-sum 3*6380*9 = 172,260; bridge 3*96*9 = 2,592; total 174,852). The exact new shell term is R_caps20^(1d,emb) = 1,672,624 a1 u^18 q_eff^19 Psi^36, with total-weight aggregate 2,080,944.

**Bridge weight derivation.** Every base link has a unique k=1 pairing; each q-link with vector (1,1,2) has two matchings and local factor 2^2/3! = 2/3; the doubled plaquette contributes 3/8 (identity monodromy, 2 cycles) or 3/4 (swap, 1 cycle); each k=1 base plaquette contributes 1. Hence w = U(mu) 2^chi with U(identity) = 2/27 and U(swap) = 4/27 for every pairing. For the bridge representative: identity monodromy has 16 states with (components, chi) = (1,1):8, (1,2):4, (1,0):4, sum (2/27)(8*2 + 4*4 + 4*1) = 72/27 = 8/3; swap has 16 states with (1,0):8, (1,1):4, (1,-1):4, sum (4/27)(8*1 + 4*2 + 4/2) = 72/27 = 8/3; total 16/3, all connected. Exact traversal of all 288 bridge caps verifies the table without exception; a 297-cap sample over distinct size-18 sphere bases verifies the sphere table (the full sphere table is the embedded state-table class of the earlier census).

## 3. Anomaly spectrum and profile-degenerate pair

The embedded one-doubled state table depends on base topology: connected sphere chi0=2 gives (connected, total) = (260/27, 12); torus chi0=0 gives (3, 3); the new 6+12 two-sphere bridge gives (16/3, 16/3). At F=18 the torus anomaly appears (24 caps on 3 size-16 bases). At F=20 all 6,380 connected all-degree-2 bases are spheres, so no torus anomaly occurs, but the disconnected-base bridge class appears for the first time: 288 caps on 96 bases of size 18.

Any connected-sphere F=20 cap and any bridge F=20 cap both have connected support, n=19, F=20, base profile {2:36}, support link-degree profile {2:32, 3:4}, q-link incidence profile (3,3,3,3), full link-vector multiset 32*(1,1) + 4*(1,1,2), local link factor (4/3)^4 = 256/81, and 32 states, yet connected weights 260/27 versus 16/3 (ratio 65/36, gap 116/27) and total weights 12 versus 16/3 (ratio 9/4). This is a new same-profile connected pair at F=20, distinct from the F=18 torus-sphere pair; it shows that weight rules reading local link data fail again, now to a base-disconnected bridge topology in which all 32 states are connected (the normal sphere class has two disconnected states).

## 4. Reproduction and scope

The checks are pure Python 3 standard-library, deterministic, using exact integers and fractions. Part A (about 0.3 s): inclusion-exclusion versus brute force versus EGF; degree-3 closed form on 512 triples; seam values; exact r=2 and r=3 formulas; exact alpha_r^2 and C_r^2; exact R(t)^2 formula; R(t+1)^2 > 4 R(t)^2 for t<=7; exact base 64/27. Part B (about 3.4 min): F=16 control; F=20 census counts and k0-sums; exact surface-traversal weights for normal, torus and bridge representatives; all 288 bridge caps evaluated; 297-cap sphere sample; exact aggregate coefficients. Log ends with 20 PASS and 0 FAIL.

Labels: the analytic asymptotics and exact constants of Theorem A are proved; the finite F=20 census, weights and aggregates of Theorem B are proved conditional on the published size-18 boundary-class cache; the F=20 profile-degenerate weight pair is a counterexample to profile-only rules; F=20 seam-base and multi-doubled sectors, F=22 shells, all-order weighted multi-sheet tails, crossover, and actual 4D SU(2) Wilson targets are open. No Bessel margin certificate for the new F=20 shell coefficient is claimed here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
