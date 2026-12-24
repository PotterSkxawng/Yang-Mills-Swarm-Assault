# Exact symmetry-reduced character truncation for the 4D SU(2) Wilson (1,1,1) slice, sectorwise sharp bounds at beta = 1, and the certified-entry obstruction

**Scope.** Finite 4D SU(2) Wilson lattice on the spatial `(1,1,1)` torus (one site, three spatial links), link-character cutoff `n_i <= N`, truncated transfer operator `P_N T P_N`. No continuum limit, no moving principal box, no mass-gap claim. All numerical endpoints at beta = 1 are exact rational outward-rounded intervals. Labels: `PROVED`, `OPEN`; the kinematic/symmetry and tail-certificate half of the programme is proved, the certified truncated-matrix-entry half remains open with an explicit minimal missing lemma.

**Files (relative package):** `symtrunc.py` (pure Python 3 stdlib, deterministic), `symmetry_blocks_N1_6.csv`, `beta1_sector_sharp.csv`; reproduction log included with the package.

---

## 0. Bottom line

1. **Exact symmetry reduction (`PROVED`).** The gauge-invariant spin-network basis on the `(1,1,1)` slice is
   \[
   \mathcal B_N=\{(n_1,n_2,n_3;j_1,j_2,j_3):\ 0\le n_i\le N,\ 0\le j_i\le n_i,\ |j_1-j_2|\le j_3\le\min(n_3,j_1+j_2)\},
   \]
   with total dimensions `15, 99, 421, 1359, 3633, 8470` for `N=1..6`. The truncated transfer operator splits exactly into the 8 centre sectors `e=(n_1 mod 2,n_2 mod 2,n_3 mod 2) in Z_2^3`; within the neutral and triple sectors it commutes with S_3 axis permutations, and within flux-sector representatives with the S_2 stabiliser. Exact isotypic multiplicities are given for `N=1..6` (including the singlet exchange sign `(-1)^{j_c}` under a transposition fixing axis `c`). At `N=4` the `1359 x 1359` real-symmetric problem (`924,120` parameters) reduces to distinct blocks `[64,37,92, 21,15,30, 100,92, 76,58]` with max block `100` and `21,842` distinct parameters (42.31x reduction); the three single-flux sectors are isospectral copies, likewise the three double-flux sectors.
2. **Sectorwise sharp two-block compression theorem (`PROVED`).** With `a_e^2 = prod_i c_{e_i}` (`c_{e_i}=c_0` if `e_i=0`, `c_1` if `e_i=1`) and `b_e^2 = max_i c_{q_i(e_i)} prod_{j!=i} c_{e_j}`, where `q_i(e_i)` is the least integer `>N` of parity `e_i`, and `s_e=b_e/a_e`:
   \[
   \|T_e - P_{N,e}T_e P_{N,e}\|\le \delta_e^\sharp(N,\beta)=e^{3\beta}\frac{a_e^2 s_e}{2-s_e}.
   \]
   The constant is sharp inside the symmetry-respecting class of bounds using only block `D`-maxima and `0 <= K <= e^{3 beta} I`: an explicit symmetry-invariant two-state rank-one `K_ext` attains equality. At beta = 1, `N=4` the sectorwise maximum is `0.045127`, versus the global sharp value `0.091774` (a 2.03x certified improvement from parity/resolved blocks); at beta = 2, `N=4` the single-flux value is `17.3639`, reproducing the known sector value `17.36`, and the global value `26.1631` reproduces `26.16`.
3. **Certified beta = 1 tables (`PROVED`, exact rational intervals).** Sectorwise `delta_e^sharp` and trace-tail caps for `N=1..10` are tabulated. `||T||_up = e^3 c_0^3 = 29.005851`, `c/||T||_up = 4.2084e-6` with `c=1/8192`. Minimum cutoff for relative norm tail `<= eps` at beta=1: global `N_min = 4, 5, 7, 10, 13` for `eps=1e-2,1e-3,1e-4,1e-6,1e-8` (blockwise shared-norm `4,5,7,10,12`). The smallest cutoff with sharp tail below `c/||T||_up` is `N=9` (`2.35e-6`); `N=8` fails (`1.10e-5`).
4. **Unconditional trace enclosures at beta = 1, N = 4 (`PROVED`, no matrix entries).** Using `K_{aa} in [e^{-3 beta}, e^{3 beta}]`, `e^{-3}Tr(D_P) <= Tr(P T P) <= e^{3}Tr(D_P)` and `e^{-3}Tr(D_Q) <= Tr(Q T Q) <= e^{3}Tr(D_Q)`. Per sector class (000,100,110,111): `Tr(D_P) = 1.6379, 4.1576e-1, 1.9470e-1, 1.0764e-1`; `e^3Tr(D_Q) <= 3.1399e-4, 1.5723e-3, 1.4263e-3, 1.3214e-3`.
5. **Erratum/refinement.** The published `1e-8` cutoff minima from the sharp-tail table were minimized over a sampled skirt `{1..10,12,14,16,18,20}`, not over all integers. Exact scan: beta=1 true sharp `N_min=13` (not 14), beta=3/2 true `15` (not 16), and the older triangle-radius value at beta=2 true `17` (not 18). Entries for `eps <= 1e-6` are unaffected.
6. **Open obstruction and minimal missing lemma (`OPEN`).** No certified entry of `P_N T P_N` at beta ~ 1 exists; existing truncated matrices are floating quadrature. **CERT-ENTRY**: certify symmetry-block matrix elements of `P_N T P_N` at beta ~ 1, equivalently the 3-link Haar integrals of `omega([U,V])omega([V,W])omega([W,U])` between spin-network polynomials. **WTAIL** (fixed cutoff only): the sharp blockwise ceiling is attained by a symmetry-respecting operator, so any improvement must use Wilson-specific factorisation/Fourier structure. Actual-Wilson principal-box `X_N(s) <= 1/8192` remains `OPEN`.

---

## 1. Exact setting

On the spatial `(1,1,1)` torus the 4D SU(2) Wilson transfer operator in the electric basis is
\[
T = D^{1/2} K D^{1/2},\qquad
D=\mathrm{diag}\Big(\prod_{i=1}^3 c_{n_i}(\beta)\Big),\qquad
c_n(\beta)=\frac{2I_{n+1}(\beta)}{\beta}=\sum_{k\ge0}\frac{(\beta/2)^{n+2k}}{k!(n+1+k)!},
\]
\[
K=\omega([U,V])\omega([V,W])\omega([W,U]),\qquad \omega(g)=e^{\beta\,\mathrm{ReTr}\,g},\qquad 0<e^{-3\beta}\le K\le e^{3\beta}.
\]
Gauge-invariant states are singlets in `End(V_{n1}) (x) End(V_{n2}) (x) End(V_{n3})`. Since `End(V_n)=oplus_{j=0}^n V_j`, states are indexed by `(n_1,n_2,n_3;j_1,j_2,j_3)` with `0<=j_i<=n_i` and the triangle condition `|j_1-j_2|<=j_3<=min(n_3,j_1+j_2)`; `dim3(n_1,n_2,n_3)` counts these triples. `P_N` keeps `n_i<=N`.

---

## 2. Exact symmetry reduction (`PROVED`)

### 2.1 Centre sectors and block diagonalisation

The centre `Z_2={+I,-I}` acts on representation `n` by `(-1)^n`. The 8 centre-flux labels are `e=(n_1 mod 2, n_2 mod 2, n_3 mod 2) in Z_2^3`. Both `D` and `K` preserve `e`, so `T = oplus_e T_e` and `P_N T P_N = oplus_e P_{N,e} T_e P_{N,e}`; retained dimensions are `d_e(N)=sum_{n_i<=N, n_i=e_i (2)} dim3(n_1,n_2,n_3)`. Cubic symmetry makes `d_e` depend only on `|e|`.

Dimensions `d_e` by class (`000`, one `100`-sector, one `110`-sector, `111`) and total:

| N | total | 000 | 100 | 110 | 111 |
|---:|---:|---:|---:|---:|---:|
| 1 | 15 | 1 | 1 | 2 | 5 |
| 2 | 99 | 28 | 14 | 8 | 5 |
| 3 | 421 | 28 | 39 | 60 | 96 |
| 4 | 1359 | 285 | 192 | 134 | 96 |
| 5 | 3633 | 285 | 375 | 508 | 699 |
| 6 | 8470 | 1552 | 1173 | 900 | 699 |

The `N=4` sector vector `[285, 3x192, 3x134, 96]` matches the known enumeration exactly.

### 2.2 S_3 and S_2 stabiliser action

Permuting `(U,V,W)` preserves `D` and `K` because `ReTr(g^{-1})=ReTr(g)` and the three plaquette pairs map to themselves up to inverses/conjugacy. Thus `T_e` commutes with S_3 in sectors `000` and `111`, and with the S_2 spectator swap in each flux representative (`100`: swap axes 1,2; `110`: swap axes 0,1). The action on basis labels is monomial; a fixed label triple under a transposition swapping `j_a=j_b=j` with fixed axis `c` gets the singlet phase `(-1)^{j_a+j_b-j_c}=(-1)^{j_c}`, while a 3-cycle gives `+1` (real orthogonal order-3 operator). Hence the permutation character is the sum of `(-1)^{j_c}` over fixed label triples for transpositions and `+1` for identity/3-cycles. S_3 multiplicities:
\[
m_{\rm triv}=\frac{\chi_{\rm id}+3\chi_t+2\chi_c}{6},\quad
m_{\rm sign}=\frac{\chi_{\rm id}-3\chi_t+2\chi_c}{6},\quad
m_{\rm std}=\frac{\chi_{\rm id}-\chi_c}{3},
\]
and S_2 splits a flux sector into `(d_e +- chi_swap)/2`.

| N | neutral (triv,sign,std) | triple (triv,sign,std) | single/sector (even,odd) | double/sector (even,odd) |
|---:|---|---|---|---|
| 1 | (1,0,0) | (2,1,1) | (1,0) | (2,0) |
| 2 | (10,2,8) | (2,1,1) | (8,6) | (6,2) |
| 3 | (10,2,8) | (21,15,30) | (22,17) | (36,24) |
| 4 | (64,37,92) | (21,15,30) | (100,92) | (76,58) |
| 5 | (64,37,92) | (129,112,229) | (195,180) | (272,236) |
| 6 | (296,232,512) | (129,112,229) | (597,576) | (474,426) |

At `N=4` the distinct block sizes are `[64,37,92, 21,15,30, 100,92, 76,58]`; distinct real-symmetric block parameters `21,842` versus `924,120` full (42.31x), max block `100` versus `1359`. At `N=5`: `6,601,161 -> 148,603` parameters, max block `272`, 44.42x.

---

## 3. Sectorwise sharp truncation theorem (`PROVED`)

For `e in Z_2^3` put `c_{e_i}=c_0` if `e_i=0`, `c_1` if `e_i=1`, and let `q_i(e_i)` be the least integer `>N` of parity `e_i` (`N+2` if `N=e_i mod 2`, else `N+1`). Since `c_n` is strictly decreasing:
\[
a_e^2=\max_{\mathcal B_{N,e}}D=\prod_i c_{e_i},\qquad
b_e^2=\max_{Q_e}D=\max_i\Big(c_{q_i(e_i)}\prod_{j\ne i}c_{e_j}\Big),\qquad
s_e=\frac{b_e}{a_e}\in(0,1),\quad M=e^{3\beta}.
\]

**Theorem.** For every `N>=1`, `e in Z_2^3`, `beta>0`,
\[
\|T_e-P_{N,e}T_eP_{N,e}\|\le\delta_e^\sharp(N,\beta)=M\,\frac{a_e^2s_e}{2-s_e}=\frac{e^{3\beta}a_e^2b_e}{2a_e-b_e}.
\]
**Proof.** On block `e`, `T_e=D_e^{1/2}K_eD_e^{1/2}` with `D_e` diagonal, `||D_{P,e}^{1/2}||=a_e`, `||D_{Q,e}^{1/2}||=b_e<=a_e`, `0<=K_e<=MI`. The sharp two-block compression theorem (previous sharp-tail work) gives `sup_K ||T-PTP|| = M a^2 b/(2a-b)`. Blockwise application yields the formula. **Sharpness:** take a retained unit vector `v_P` at minimal labels `n_i=e_i` (singlet `j=0`) and an omitted unit vector `v_Q` at minimal exceedance; in the neutral sector use the S_3-symmetrised orbit, in a flux sector the S_2-invariant vector. On `span{v_P,v_Q}` set
\[
K_{\rm ext}=M\begin{pmatrix}1-\varrho&q\\ q&\varrho\end{pmatrix},\quad \varrho=\frac{a_e}{2a_e-b_e},\quad q=\sqrt{\varrho(1-\varrho)},
\]
and zero on the orthogonal complement. Then `0<=K_ext<=MI`, `K_ext` commutes with the symmetry, and `T-D^{1/2}K_extD^{1/2}` has top residual eigenvalue `delta_e^sharp`. So no symmetry-respecting norm/positivity bound using only block `D`-maxima can beat it. QED.

**Corollary.** `||T_N-P_NTP_N|| <= min(delta_N^sharp, max_e delta_e^sharp)`, where the global bound is
\[
\delta_N^\sharp(\beta)=e^{3\beta}c_0^3\,\frac{\sqrt{r_N}}{2-\sqrt{r_N}},\qquad r_N=\frac{c_{N+1}}{c_0}=\frac{I_{N+2}(\beta)}{I_1(\beta)}.
\]
For even `N`, parity improves the neutral sector (`q_0=N+2`), so blockwise `max_e delta_e^sharp < delta_N^sharp`: at beta=1, `N=2: 1.04568 -> 0.53245` (1.96x), `N=4: 0.091774 -> 0.045127` (2.03x), `N=8: 3.2009e-4 -> 1.5688e-4` (2.04x). For odd `N` the neutral sector equals the global value. At beta=2, N=4 the sector values are `9.7049` (000), `17.3639` (100), `7.5208` (110), `3.2574` (111) and global `26.1631`, matching previously reported `17.36` and `26.16`.

---

## 4. Trace-floor and trace-tail enclosures (`PROVED`)

Since `Tr T - Tr B = Tr(QTQ)=sum_{a in Q} D_a K_{aa}` and `e^{-3 beta}<=K_{aa}<=e^{3 beta}` on normalized states:
\[
e^{-3\beta}\mathrm{Tr}(D_{Q,e})\le \mathrm{Tr}(T_e)-\mathrm{Tr}(P_eT_eP_e)\le e^{3\beta}\mathrm{Tr}(D_{Q,e}),\qquad
e^{-3\beta}\mathrm{Tr}(D_{P,e})\le \mathrm{Tr}(P_eT_eP_e)\le e^{3\beta}\mathrm{Tr}(D_{P,e}).
\]
At beta=1, N=4, exact rational enclosures of `Tr(D_P)` and `Tr(D_Q)` (tail truncated at `K=26` with explicit union majorant) give:

| sector (per representative) | Tr(D_P) | Tr(P_e T_e P_e) | e^3 Tr(D_Q) upper | Tr(Q_e T_e Q_e) |
|---|---:|---|---:|---|
| 000 | 1.6379 | [8.1551e-2, 3.2900e1] | 3.1399e-4 | [7.7832e-7, 3.1399e-4] |
| 100 | 4.1576e-1 | [2.0699e-2, 8.3507e0] | 1.5723e-3 | [3.8974e-6, 1.5723e-3] |
| 110 | 1.9470e-1 | [9.6939e-3, 3.9108e0] | 1.4263e-3 | [3.5355e-6, 1.4263e-3] |
| 111 | 1.0764e-1 | [5.3593e-3, 2.1621e0] | 1.3214e-3 | [3.2755e-6, 1.3214e-3] |

At beta=2, N=4 the same computation reproduces the published sector caps `1.5831, 4.5878, 6.2108, 7.8159` (quoted `1.58314, 4.58780, 6.21087, 7.81594`).

---

## 5. Certified beta = 1 tables

### 5.1 Sectorwise sharp tails at beta = 1 (`N=1..10`)

| N | global delta_N^sharp | 000 | 100 | 110 | 111 |
|---:|---:|---:|---:|---:|---:|
| 1 | 3.18805 | 3.18805 | 7.6575e-1 | 1.8393e-1 | 3.0719e-2 |
| 2 | 1.04568 | 3.2137e-1 | 5.3245e-1 | 1.2789e-1 | 3.0719e-2 |
| 3 | 3.2137e-1 | 3.2137e-1 | 7.7192e-2 | 1.8541e-2 | 2.6035e-3 |
| 4 | 9.1775e-2 | 2.4417e-2 | 4.5127e-2 | 1.0839e-2 | 2.6035e-3 |
| 5 | 2.4417e-2 | 2.4417e-2 | 5.8648e-3 | 1.4087e-3 | 1.7223e-4 |
| 6 | 6.0898e-3 | 1.4332e-3 | 2.9852e-3 | 7.1704e-4 | 1.7223e-4 |
| 7 | 1.4332e-3 | 1.4332e-3 | 3.4424e-4 | 8.2684e-5 | 9.0507e-6 |
| 8 | 3.2009e-4 | 6.8179e-5 | 1.5688e-4 | 3.7681e-5 | 9.0507e-6 |
| 9 | 6.8179e-5 | 6.8179e-5 | 1.6376e-5 | 3.9334e-6 | 3.9319e-7 |
| 10 | 1.3906e-5 | 2.7253e-6 | 6.8152e-6 | 1.6370e-6 | 3.9319e-7 |

Each endpoint is a rational interval of relative width `< 1e-30`. At beta=1, N=4: `c_0=1.13031820798`, `a_000^2=c_0^3=1.4441163026`, `a_100^2=c_1c_0^2=3.4686767242e-1`, `a_110^2=c_1^2c_0=8.3315437930e-2`, `a_111^2=c_1^3=2.0011845292e-2`. The beta=1, N=4 global sharp values `delta=9.17749e-2` and `rho=3.1639e-3` match the published sharp-tail table (`9.177e-2`, `3.164e-3`).

### 5.2 Cutoff minima at beta = 1

`||T||_up=e^3c_0^3=29.005851`, `c/||T||_up=4.2084e-6`.

| relative target eps | global N_min | blockwise shared-norm N_min |
|---:|---:|---:|
| 1e-2 | 4 | 4 |
| 1e-3 | 5 | 5 |
| 1e-4 | 7 | 7 |
| 1e-6 | 10 | 10 |
| 1e-8 | 13 | 12 |

The previous cutoff is certified to fail by lower interval bounds in every row. At the `c` scale, `N=8` fails (`1.10e-5 > 4.2084e-6`) and `N=9` passes (`2.35e-6`); `N=10` gives `2.35e-7` shared-opnorm blockwise. **Erratum/refinement:** the earlier sharp-tail table computed `N_min` over the sampled skirt `{1..10,12,14,16,18,20}`, so its `1e-8` entries are not true minima when an odd `N>10` is first passing: true values are beta=1 `13` (not 14), beta=3/2 `15` (not 16), and the older triangle-radius value at beta=2 `17` (not 18). Entries `<=1e-6` and beta=2 sharp `16` agree.

### 5.3 Beta dependence at N = 4

| beta | global delta_N^sharp | max sector delta_e^sharp | ||T|| upper |
|---:|---:|---:|---:|
| 0.9 | 4.9135e-2 | 2.2994e-2 | 20.0613 |
| 1.0 | 9.1775e-2 | 4.5127e-2 | 29.0059 |
| 1.1 | 1.6817e-1 | 8.6423e-2 | 42.2184 |

---

## 6. Obstruction and minimal missing lemma

**What is proved.** Exact symmetry reduction and block decomposition, blockwise sharp compression tails with symmetry-respecting extremiser, trace-floor/trace-tail enclosures, and certified beta=1 tables.

**What is open.** No certified entry of `P_N T P_N` at beta ~ 1 exists; stored truncated matrices are floating quadrature with documented grid shifts (about 0.57% in `X_1` from one quadrature grid to a finer one at beta=2, and 0.043% from the finer grid to a finer still grid at beta=1). The naive exact character-closure route fails: on this slice `P_1 T P_1` is not a polynomial in `c_0,c_1,c_2` (nor is `k<=2N` closure valid), because `chi_k([U,V])` contains adjoint sectors `V_{2j}`, `j=0..k`; restricted pair-operator composition differs from converged quadrature by `2.019e-3` (`0.186%`) at beta=0.1. An exact `N=1` orthonormal basis and exact pair matrices exist, but the triple plaquette integral with rigorous Bessel tail is unbuilt.

**Minimal missing lemma (CERT-ENTRY).** For the `(1,1,1)` slice at a fixed rational beta near 1 and cutoff `N`, produce exact rational or outward-rounded interval enclosures of the symmetry-reduced blocks of `P_N T P_N`, equivalently certified 3-link Haar integrals
\[
\int_{SU(2)^3}\omega([U,V])\omega([V,W])\omega([W,U])\,\Psi_a\,\overline{\Psi_b}\,dU\,dV\,dW
\]
between spin-network polynomials, tight enough that the sharp block tails convert them into certified `lambda_e^P`, flux gaps `Delta_flux`, trace powers `theta_k`, and `X_T` brackets. Without it only the `e^{6 beta}`-wide trace boxes and the sharp tail limits are certified.

**Secondary missing lemma (WTAIL, fixed-cutoff only).** The sharp extremiser is symmetry invariant; any improvement over `delta_e^sharp` at fixed `N` must use the Wilson multiplication/factorisation structure of `K` (Fourier decay, representation-shift bounds, exact high-label trace bounds). At beta=1, N=4 the best sector tail is `4.5127e-2` absolute (`1.555e-3` relative to `||T||_up`); reaching the `c/||T||_up=4.2084e-6` scale by norm tails alone needs `N=9`. Fixed-`N` closure therefore needs CERT-ENTRY plus WTAIL (or `N>=9`).

**Guards.** A bare truncated trace is not a certificate: there is an exact rational false-pass (`X_2<c<X_3` with `K=I_3`), and truncation is non-monotone in cutoff. Symmetry reduction reduces block sizes and sharpens sector tails but does not repair these logical gaps. The fixed `(1,1,1)` slice is a finite-volume calibration; moving principal-box `X_N(s)<=1/8192` remains `OPEN`.

---

## 7. Reproduction and checks

Pure Python 3 standard library, deterministic, exact outward-rounded `Fraction` interval arithmetic. Running `python3 symtrunc.py` writes the full log and both CSV tables and exits 0. Built-in exact checks: state dims and N=4 sector vector match the known enumeration; S_3/S_2 multiplicity sum identities for all `N=1..6`; monotone `c_n` enclosures; beta=2, N=4 sector `delta_{100}^sharp` in `(17.35,17.37)` and trace tail in `(4.587,4.589)`, global in `(26.15,26.17)`; beta=1, N=4 global `9.17749e-2` and `rho=3.1639e-3`; N_min previous-cutoff lower bounds strictly exceed eps in every row.

**Labels:** Theorems, character formulas, sharpness extremiser, exact interval tables, trace enclosures, N_min refinement: `PROVED`. Certified block entries at beta ~ 1, Wilson-specific tail improvement, moving-box/principal-box control, and actual-Wilson `X_N(s)<=1/8192`: `OPEN`. No external unlicensed material copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
