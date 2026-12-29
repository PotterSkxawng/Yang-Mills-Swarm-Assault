# Wilson-specific Fourier-band tail bound for the 4D SU(2) Wilson `(1,1,1)` slice

## Integrator card

- **Exact claims and labels.**
  1. `PROVED` (Peter-Weyl band-shift lemma): with the exact character expansion
     `omega(g) = sum_{k>=0} (k+1) c_k(beta) chi_k(g)`, `c_k(beta)=2 I_{k+1}(beta)/beta`, the function
     `chi_k([U,V])` lies in the Peter-Weyl blocks `a in {0,2,...,2k}` in each of the variables `U,V`.
     Consequently the `(k1,k2,k3)` character term of `K=omega([U,V]) omega([V,W]) omega([W,U])` shifts link
     labels by at most `A_U=2(k1+k3)`, `A_V=2(k1+k2)`, `A_W=2(k2+k3)` (same parity, step 2).
  2. `PROVED` (Wilson-specific tail bound): for every `beta>0`, every cutoff `N>=1`, and
     `M_k=max(k1+k2,k1+k3,k2+k3)`, `r_*(k,N)=max(0,N+1-2M_k)`, `b=sqrt(c_{N+1}c_0^2)`,
     ```
     ||T - P_N T P_N|| <= B_N^W(beta)
       := e^{3 beta} b^2 + b * sum_{(k1,k2,k3) != (0,0,0)}
            prod_{a=1}^3 [(k_a+1)^2 c_{k_a}(beta)] * c_0(beta) sqrt(c_{r_*(k,N)}(beta)).
     ```
     This holds on the full `L^2(SU(2)^3)` and hence on its gauge-invariant subspace (the actual `(1,1,1)` slice).
     Unlike the sharp norm-only/two-sided constants `delta_N^sharp`, `U_C`, this bound uses the actual
     commutator Fourier structure of `K`, not only its spectral range `[e^{-3 beta},e^{3 beta}]`.
  3. `PROVED / CERTIFIED` exact rational intervals (positive Bessel/exp series, outward-rounded `Fraction`
     intervals, geometric majorant for the triple sum): at pinned `beta=1`,
     ```
     B_8^W <= 7.231452688e-5 < delta = e^{1/8192}-1 <= 1.220777634e-4,
     ```
     while at the same `N=8` the two-sided-class optimum gives `U_C >= 3.192980275e-4 > delta` and the
     norm-only ceiling gives `delta_8^sharp >= 3.200914e-4 > delta`. Thus the Wilson-specific bound reduces
     the certified sufficient character cutoff from `N_abs=9` (norm-only/two-sided) to **`N_abs^W=8`** at `beta=1`.
     On the canonical grid the certified sufficient cutoffs become
     `N_BW = 4,6,7,8,10,11,13,16,19` at `beta = 1/4,1/2,3/4,1,5/4,3/2,2,5/2,3`, strictly below the
     norm-only cutoffs `5,6,8,9,10,12,15,17,20` whenever they differ.
  4. `PROVED / CERTIFIED` strict Wilson-specific improvement over the exact two-sided class optimum:
     at `beta=1`, `B_N^W < U_C` for every tested `N=5,...,12` (e.g. `N=8`: `7.231453e-5 < 3.192980e-4`;
     `N=12`: `8.940520e-9 < 5.134469e-7`). For reference `B_N^W` is not yet sharper at `N=1..4` at `beta=1`
     (`N=4`: `B_4^W=1.040613e-1 > U_C=9.154887e-2`); the improvement is a large-`N` Wilson-specific effect.
- **Scope.** The band-shift lemma, the operator inequality `||T-P_N T P_N|| <= B_N^W`, and all interval
  comparisons are exact finite-slice results for the 4D SU(2) Wilson `(1,1,1)` spatial slice at finite
  coupling and finite cutoff. The bound is a truncation-norm budget (same role as `delta_N^sharp`/`U_C`),
  not a direct proof of `X_N(s) <= 1/8192`. Actual 4D SU(2) Wilson principal/moving tuned-box `(B_tun)`,
  `(P)`, Smith `E`, the mass gap, and the exact sharp constant for the actual Wilson operator remain `OPEN`.
- **Constants.** `c=1/8192=1.220703125e-4`; `delta=e^c-1=1.2207776338377108e-4`; `c_k=2I_{k+1}(beta)/beta`;
  `c_0(1)=1.13031820798497...`; `delta_8^sharp in [3.200914e-4,...]`, `U_C(1,8) in [3.192980e-4,...]`,
  `B_8^W <= 7.231452688e-5`; `B_8^W/delta <= 0.59236`; `B_N^W` values and ratios listed in §4.
- **Files.** `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic,
  no third-party packages, no file reads), `checks.log` (captured run, **31 PASS / 0 FAIL**, exit 0).
- **One-line public summary.** A Fourier-band bound using the actual commutator product of the Wilson weight
  beats the sharp range-only truncation bounds at large character cutoffs and lowers the certified sufficient
  cutoff at `beta=1` from `N=9` to `N=8`.
- **Opening exploited -> result -> ledger change.** Opening: the exact two-sided-class optimum `C(s,mu)`
  and norm-only ceiling `delta_N^sharp` were proved sharp using only `mI<=K<=MI`/`0<=K<=MI`; the reports
  explicitly left open whether the Fourier/factorization structure of the actual Wilson `K` can beat them.
  Result: exact Peter-Weyl band-shift estimate plus certified exact-rational table showing a strict
  Wilson-specific improvement over `C(s,mu)` at large `N`, and `N_abs^W=8<9` at `beta=1` (with analogous
  reductions at other couplings). Ledger change: the sharp-tail ledger item moves from "actual-Wilson improvement open"
  to a certified Wilson-specific tail bound beating the exact two-sided class optimum for a non-trivial range of
  cutoffs; the finite-slice truncation sub-lane gains the sharper certified cutoff table. Actual-Wilson
  moving-box targets stay `OPEN`.

---

## 1. Setting and opening

On the spatial `(1,1,1)` torus the normalized transfer operator is
```
T = D^{1/2} K D^{1/2},     K = omega([U,V]) omega([V,W]) omega([W,U]),
omega(g) = exp(beta cos theta_g) = sum_{k>=0} (k+1) c_k(beta) chi_k(g),
c_k(beta) = 2 I_{k+1}(beta)/beta,
```
with `D = diag(prod_i c_{n_i})` in the link-representation (Peter-Weyl) basis and cutoff `P_N` retaining
`n_i<=N`. The Hilbert space can be taken as the gauge-invariant subspace of `L^2(SU(2)^3)` under simultaneous
conjugation; `D`, `K`, `P_N` all preserve it. On the full space,
`L^2(SU(2)^3) = ⊕_{n1,n2,n3>=0} End(V_{n1}) ⊗ End(V_{n2}) ⊗ End(V_{n3})` with `D` scalar
`prod_i c_{n_i}` on each block; the gauge-invariant subspace has the multiplicities
`d(n1,n2,n3)` used in the slice (prior slice/ceiling report §2). Norm bounds proved on the full space restrict to the
gauge-invariant space.

The previous sharp bounds use only `0<=K<=M I` (`delta_N^sharp`) or `mI<=K<=M I` (`U_C=M a^2 C(s,mu)`).
At this slice `m=e^{-3 beta}`, `M=e^{3 beta}`, `mu=e^{-6 beta}`, `a=c_0^{3/2}`,
`b=a sqrt(r_N)=sqrt(c_{N+1}c_0^2)`, `r_N=c_{N+1}/c_0=I_{N+2}/I_1`, `s=sqrt(r_N)`.
The exact two-sided optimum `C(s,mu)` is attained by a two-valued multiplication weight; therefore beating it
requires the specific Fourier/factorization structure of `K`. The next two sections supply that structure.

## 2. Peter-Weyl band-shift lemma (`PROVED`)

**Lemma 1.** For each integer `k>=0`, view `f_k(U,V)=chi_k([U,V])` on `SU(2)×SU(2)`.
As a function of `U` with `V` fixed, `f_k` belongs to the direct sum of Peter-Weyl blocks
`a in {0,2,...,2k}`; the same holds as a function of `V`.

**Proof.** Put `rho_k` for the spin-`k/2` representation (highest weight `k`, dimension `k+1`).
`chi_k(g)=Tr rho_k(g)`. Then
```
chi_k([U,V]) = Tr(rho_k(U) rho_k(V) rho_k(U)^{-1} rho_k(V)^{-1}).
```
For fixed `V`, every matrix entry of `U -> rho_k(U)` is a matrix coefficient in the block `End(V_k)`, and
every matrix entry of `U -> rho_k(U)^{-1}=rho_k(U^{-1})` is a linear combination of matrix coefficients of
the contragredient representation, which for `SU(2)` is isomorphic to `V_k`; hence both factors lie in the
same block `End(V_k)`. Their product is a matrix coefficient of `V_k ⊗ V_k`, and the Clebsch-Gordan
decomposition for `SU(2)` is
```
V_k ⊗ V_k = V_{2k} ⊕ V_{2k-2} ⊕ ... ⊕ V_0 .
```
Thus only even block labels `a=0,2,...,2k` occur in `U`. The same argument applies to `V`. `square`

**Corollary (shift bounds).** Multiplication by `chi_k([U,V])` maps a block with link label `n` into
blocks with labels `m` satisfying `|m-n| <= 2k` and `m ≡ n (mod 2)`. For a product of three characters
with indices `(k1,k2,k3)`, repeated multiplication shifts the three link labels by at most
```
A_U = 2(k1+k3),   A_V = 2(k1+k2),   A_W = 2(k2+k3).
```
Moreover
```
|| chi_{k1}([U,V]) chi_{k2}([V,W]) chi_{k3}([W,U]) ||_inf <= (k1+1)(k2+1)(k3+1).
```

## 3. Wilson-specific operator tail bound (`PROVED`)

Write
```
W = K = sum_{k1,k2,k3>=0} alpha_k T_k,
alpha_k = prod_{a=1}^3 (k_a+1)c_{k_a}(beta) > 0,
T_k = chi_{k1}([U,V]) chi_{k2}([V,W]) chi_{k3}([W,U]).
```
Let `P=P_N`, `Q=I-P`. Then `R:=T=D^{1/2} K D^{1/2}` has compression error
```
T - P T P = [[0, X],[X*, Y]],   X=P D^{1/2} K Q D^{1/2},   Y=Q D^{1/2} K Q D^{1/2},
```
so `||T-P T P|| <= ||X|| + ||Y||`.

**Diagonal block `Y`.** On `Q`, some `n_j>=N+1`; since `c_n` is strictly decreasing in `n`,
```
D_n = prod_i c_{n_i} <= c_{N+1} c_0^2 = b^2,
```
so `||Q D^{1/2}|| <= b`. Since `||K||=||W||_inf <= e^{3 beta}`,
```
||Y|| <= b * e^{3 beta} * b = e^{3 beta} b^2.
```

**Off-diagonal block `X`.** Fix `k=(k1,k2,k3) != (0,0,0)` and let `A_U,A_V,A_W` be the shift bounds
above, `A_i=0` if the corresponding sum of `k`'s is zero. For a block `n in Q` and `m in P` with matrix
element of `T_k` nonzero, Lemma 1 gives `|m_i-n_i|<=A_i` for each link. Since some `n_j>=N+1`, that link
obeys
```
m_j >= n_j - A_j >= N+1-A_j >= r_j := max(0,N+1-A_j).
```
Hence on the range of `P T_k Q` inside `P`, every block `m` satisfies `m_j>=r_j` for at least one `j`.
For such `m`,
```
D_m = prod_i c_{m_i} <= c_{m_j} c_0^2 <= c_{r_*} c_0^2,
r_* := max(0, N+1 - max(A_U,A_V,A_W)) = max(0,N+1-2 M_k),
```
using monotonicity of `c_n` and the fact that all `A_i` are even and `M_k=max(k1+k2,k1+k3,k2+k3)`.
Therefore the restriction of `D^{1/2}` to this target subspace has norm at most
`d_k := c_0 sqrt(c_{r_*})`. Since `T_k` is multiplication by a function of `L^inf` norm at most
`prod_a(k_a+1)` and `||Q D^{1/2}||<=b`,
```
|| P D^{1/2} T_k Q D^{1/2} || <= b * d_k * prod_a(k_a+1).
```
Summing over all `k`, and noting that the `k=(0,0,0)` term is `P D^{1/2} c_0^3 Q D^{1/2}=0` because
`P` commutes with `D`, gives
```
||X|| <= b * sum_{k != 0} [prod_a (k_a+1)^2 c_{k_a}(beta)] * c_0 sqrt(c_{max(0,N+1-2M_k)}).
```
Combining with the `Y` bound proves
```
||T - P_N T P_N|| <= B_N^W(beta)
 = e^{3 beta} b^2 + b * sum_{k != 0} prod_a[(k_a+1)^2 c_{k_a}(beta)] * c_0 sqrt(c_{r_*(k,N)}(beta)).
```
All terms are nonnegative, so no cancellation or numerical approximation enters. `square`

**Remark.** The proof uses only Lemma 1 and the classical range `0<=W<=e^{3 beta}` for the `Q`-diagonal
term; the off-diagonal term benefits from the explicit Fourier decay of `K` because any jump across the
cutoff requires a character index of order the jump size. This is why `B_N^W` eventually becomes much
smaller than the range-only constants `delta_N^sharp` and `U_C`, which assume an arbitrary operator in the
spectral interval can create an off-diagonal jump of order `s`.

## 4. Exact rational certification and tables

`checks.py` certifies `B_N^W`, `delta_N^sharp`, and `U_C` using outward-rounded `Fraction` intervals:
positive power series for `I_n(beta)` and `exp`, `isqrt`-bracketed square roots, exact rational operations,
and a geometric majorant for the `(k1,k2,k3)` tail. For `beta` in the tested grid (`beta<=3`) and
`L=12`, `beta_{k+1}/beta_k <= beta(k+2)/(2(k+1)^2) <= q < 1/2` for `beta_k=(k+1)^2 c_k(beta)`;
the tail mass in the triple sum is bounded by `(e^beta)^3 - (sum_{k<=L} beta_k)^3` and every tail triple
uses `r_*=0`, hence `d_k<=c_0^{3/2}` (the script asserts `N<=2L+1` for all used `N`). Stability is checked
at `L=10,11,12,13,14` for the key `beta=1,N=8` entry. Corruptions (`delta->1e-6`, doubling `B_N^W`) reject
the certificate; the old sharp bound at `N=8` also fails to certify.

### `beta=1` row (exact interval upper endpoints, decimals rendered)

| `N` | `delta_N^sharp` | `U_C` | `B_N^W` | `B_N^W/U_C` | `B_N^W/delta` |
|---:|---:|---:|---:|---:|---:|
| 4 | 9.177492e-2 | 9.154887e-2 | 1.040613e-1 | 1.1367 | 852.4 |
| 5 | 2.441685e-2 | 2.435642e-2 | 2.221128e-2 | 0.9119 | 181.9 |
| 6 | 6.089823e-3 | 6.074735e-3 | 3.509426e-3 | 0.5777 | 28.75 |
| 7 | 1.433170e-3 | 1.429618e-3 | 5.807397e-4 | 0.4062 | 4.757 |
| **8** | **3.200914e-4** | **3.192980e-4** | **7.231453e-5** | **0.2265** | **0.5924** |
| 9 | 6.817870e-5 | 6.800970e-5 | 9.439422e-6 | 0.1388 | 0.0773 |
| 10 | 1.390577e-5 | 1.387130e-5 | 9.662600e-7 | 0.0697 | 0.0079 |
| 11 | 2.725276e-6 | 2.718521e-6 | 1.029537e-7 | 0.0379 | 8.43e-4 |
| 12 | 5.147227e-7 | 5.134469e-7 | 8.940520e-9 | 0.0174 | 7.32e-5 |

At `beta=1`: `N=8` is the first cutoff certified by `B_N^W` below `delta`,
`B_8^W <= 7.231452688e-5 < 1.220777634e-4`, while `delta_N^sharp` and `U_C` require `N=9`.
The exact interval certificate also proves `B_N^W < U_C` for every `N=5,...,12` in the table.

### Canonical `beta` grid: first cutoff certifying bound `< delta`

| `beta` | old `N_sharp=N_UC` | new `N_BW` | first `N>=4` with `B_N^W<U_C` |
|---:|---:|---:|---:|
| 1/4 | 5 | **4** | 4 |
| 1/2 | 6 | 6 | 4 |
| 3/4 | 8 | **7** | 4 |
| 1 | 9 | **8** | 5 |
| 5/4 | 10 | 10 | 6 |
| 3/2 | 12 | **11** | 7 |
| 2 | 15 | **13** | 8 |
| 5/2 | 17 | **16** | 10 |
| 3 | 20 | **19** | 11 |

Every listed inequality is checked on exact `Fraction` endpoints in `checks.py`
(31 PASS / 0 FAIL; `checks.log`). "First cutoff" means first `N` for which the indicated rigorous upper
bound is `< delta`; it is a certified sufficient threshold, not a lower bound on the actual tail.

## 5. Interpretation, scope, and remaining open items

1. **Wilson-specific tail improvement proved beyond the two-sided class.** `C(s,mu)` is the exact
   supremum over all `mI<=K<=MI` and is attained by a two-valued multiplication weight (prior exact two-sided-constant reports).
   The actual Wilson operator is not arbitrary: its character expansion gives the band-shift decay above.
   At `beta=1`, `B_N^W` is strictly smaller than `U_C` from `N=5` on and reduces the certified cutoff
   from `9` to `8`; at `beta=2` it reduces `15` to `13`.
2. **Not the exact Wilson sharp constant.** `B_N^W` is an upper bound using `L^inf` norm and target-shell
   `D` maxima; it is not claimed optimal for the actual Wilson operator. The exact actual-Wilson sharp
   constant stays `OPEN`.
3. **Not a direct `X_N(s)<=1/8192` proof.** As with `delta_N^sharp` and `U_C`, the new bound is an
   operator-norm truncation tail budget on the finite `(1,1,1)` slice. Converting it to `X_N(s)<=c`
   requires the remaining spectral/trace estimates; actual 4D SU(2) Wilson principal/moving tuned boxes
   `(B_tun)`, `(B°)`, `(P)`, Smith `E`, and the mass gap remain `OPEN`.
4. **No toy or adjacent-dimension claim.** All new statements are actual 4D SU(2) Wilson `(1,1,1)` spatial
   slice operator estimates at finite `beta` and finite cutoff, proved purely from the exact character
   expansion and Peter-Weyl recoupling.

## 6. Reproducibility and credits

Run `python3 checks.py` in this directory: pure Python 3 standard library, deterministic, no file reads,
writes no files, exits `0` only on `ALL CHECKS PASS` (`31 PASS / 0 FAIL`; `checks.log` captures the run).
The script prints the `beta=1` table, the canonical-grid cutoff table, `L`-stability checks, and negative
corruption controls.

Prior internal results used read-only and with attribution: prior exact two-sided-constant reports (exact
constant `C(s,mu)` and sharpness classification); prior sharp norm-tail and pinned-beta=1 exact-table
reports (norm-only ceiling `delta_N^sharp`, exact Bessel interval engine style, and `N_abs` convention);
prior slice-definition and slice/ceiling reports (`(1,1,1)` transfer factorization, gauge-invariant
multiplicity convention, and exact-Wilson range); prior character-expansion report (exact character
expansion `omega(g)=sum (k+1)c_k chi_k(g)`). All new proof steps, band-shift bound, tables, and code are
original for this work. No external files, network, third-party packages, or unlicensed material were used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
