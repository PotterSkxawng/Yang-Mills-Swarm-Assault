# 4D Z2 Wilson transfer spectrum on the spatial `2x1x1` torus: exact 32-dimensional reduction, 31 excited atoms, and certified single-time thresholds

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (exact finite-group transfer-matrix identity).** On the 4D spatial torus `2x1x1`, the Z2 Wilson transfer operator in temporal gauge reduces exactly to a 32-dimensional rational matrix `B=K_red diag(V_rep)` on gauge orbits; the reduced electric kernel `K_red` is exactly symmetric and positive definite (exact rational `LDL^T`, 32 positive pivots), and `B` has strictly positive entries. Hence all 32 eigenvalues are real and positive: one simple Perron vacuum eigenvalue and **31 excited atoms** (finite-atom branch; `(P)` fails; `(CTL)` holds trivially for the finite-dimensional fixed-torus family).
  2. **`PROVED` (exact rational threshold certificate).** At `tanh(beta)=1/2` (`w=e^{-2beta}=1/3`), the integer-scaled matrix `N=59049 B` has exact Perron bracket `lam_0(N) in [563861.916153..., 563861.916153...]` (relative width `6.15e-15`) and exact rational trace powers certify `T_cert(2x1x1)=37`: `Tr(N^36) > hi^36 e^c_hi` (fails) and `Tr(N^37) <= lo^37 e^c_lo` (passes), equivalently `X_{2x1x1}(u=1/2,T)<=1/8192` iff `T>=37`.
  3. **`PROVED` (second coupling cross-check).** At `tanh(beta)=1/3` (`w=1/2`), the same 32-dimensional construction gives 31 positive excited eigenvalues and exact threshold `T_cert(2x1x1)=15` (`T=14` fails, `T=15` passes), with exact Perron bracket on `N=256 B`.
  4. **`PROVED` (exact reduction check to accepted `1x1x1` result).** On the `1x1x1` spatial torus at `tanh(beta)=1/2`, the same generic construction gives the exact tensor product `2 [[1,w],[w,1]]^{\otimes 3}` with spectrum `{2(1+w)^3 r^k, mult C(3,k)}` (`r=(1-w)/(1+w)=1/2`), exact characteristic polynomial, 8 positive eigenvalues and 7 excited atoms, and exact threshold `T_cert(1^3)=15`, reproducing the accepted `1^3` certificate.
  5. **`COUNTEREXAMPLE` / separator (finite-group 4D testbed only).** Increasing spatial volume from `1x1x1` to `2x1x1` at the same coupling (`tanh beta=1/2`) raises the exact excited-atom count from `7` to `31` and the certified box-time threshold from `15` to `37`. This is an exact finite-group 4D volume-growth separator: finite group + fixed finite torus has finite atoms and trivial `(CTL)`, whereas continuous-group infinite-dimensional UV tails admit infinite atoms (`t_U=0`, 2D SU(2)/U(1) benchmarks) or UV-tail `(CTL)` failure (`t_U=c>0`, Poisson-tail actions). It is not an actual-Wilson statement.
  6. **`OPEN`:** actual 4D SU(2) Wilson principal-tuned `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and the mass gap. No toy/finite-group result below is promoted to actual 4D SU(2) Wilson.
- **Scope:** exact finite-group Z2 lattice-gauge transfer matrices on two finite 4D spatial tori, exact rational arithmetic certificates and numerical eigenvalue display only. Not a 4D SU(2) Wilson theorem, not a continuum construction, not a Clay claim.
- **Constants:** `c=1/8192=2^{-13}=1.220703125e-4`; exact rational `e^c` bracket width `2.146e-61`; `1x1x1` at `tanh beta=1/2`: dimension `8`, 8 positive eigenvalues (`1` vacuum + `7` excited atoms), `T_cert=15`; `2x1x1` at `tanh beta=1/2`: dimension `32`, `1` vacuum + `31` excited atoms, `T_cert=37`, `lam_0(N)=563861.916153...` for `N=59049 B` (`lam_0(B)≈9.54905106188`), exact trace certificates at `T=36,37`; `2x1x1` at `tanh beta=1/3`: dimension `32`, `1` vacuum + `31` excited atoms, `T_cert=15`, `lam_0(N)=4955.81762244...` for `N=256 B` (`lam_0(B)≈19.3586625877`). Exact integer trace values are printed in `checks.log`.
- **Files:** `REPORT.md`; `checks.py`; `checks.log` (`SUMMARY PASS=30 FAIL=0`, pure Python 3 stdlib, deterministic, no external inputs).
- **One-line public summary:** Exact 32-dimensional reduction and rational certificates for the 4D Z2 Wilson transfer operator on the spatial `2x1x1` torus give 31 positive excited atoms, certified thresholds `T_cert=37` at `tanh beta=1/2` and `T_cert=15` at `tanh beta=1/3`, and a finite-group volume-growth separator, with actual 4D SU(2) Wilson targets left open.
- **Opening exploited -> result -> ledger change:** the accepted exact 4D Z2 `1x1x1` transfer matrix (8x8 tensor power, 7 excited atoms, `T_cert=15`) and the finite-group/continuous-group UV separator -> generic temporal-gauge layer construction reduced to gauge orbits on the next 4D torus `2x1x1` with a nontrivial spatial plaquette, certified exact positive-definiteness/Perron/trace-power thresholds and the `7 -> 31` atom-count volume-growth comparison -> sharpens the finite-group branch of the exact-limit / separator ledger item and adds certified finite-atom data; actual 4D SU(2) Wilson `(CTL)_s`, `(P)`, `(FV-LIM)`, `(RG-LIM)` remain `OPEN`.

---

## 1. Exact finite-volume Z2 Wilson transfer construction

Let `Lambda = Z_{Lx} x Z_{Ly} x Z_{Lz}` with `(Lx,Ly,Lz) in {(1,1,1),(2,1,1)}`, sites `x in Lambda`, spatial directions `i in {0,1,2}`, and spatial link variables `U_i(x) in Z2 = {0,1}` (additive notation; `0=+1`, `1=-1`). Put `w := e^{-2 beta} > 0`; in the temporal gauge the 4D Z2 Wilson transfer operator on spatial-link configurations is similar to `K V`, where:

- the electric/temporal-layer kernel is
  `K[a,b] = sum_{t in {0,1}^{|Lambda|}} w^{N_neg(a,b,t)}`,
  where `N_neg(a,b,t)` counts temporal plaquettes `(x,i)` with product
  `t(x) + b_i(x) + t(x+e_i) + a_i(x) mod 2`;
- the diagonal spatial-plaquette potential is `V[U] = w^{N_sp(U)}`, where `N_sp(U)` counts spatial plaquettes `(x,i<j)` with product
  `U_i(x) + U_j(x+e_i) + U_i(x+e_j) + U_j(x) mod 2`.

This is the standard symmetric transfer matrix `V^{1/2} K V^{1/2}` written in the similar form `K V`; its eigenvalues are the exact finite-lattice Z2 Wilson transfer eigenvalues. For `(1,1,1)` the three spatial plaquettes are identically `0 mod 2`, so `V=1` and `K[a,b]=2 w^{#diff(a,b)} = 2 [[1,w],[w,1]]^{tensor 3}`; the normalized ratio is `r=(1-w)/(1+w)=tanh(beta)`, matching the accepted formula `X(u,T)=log sum_{k=0}^3 C(3,k) u^{kT}` with `u=tanh(beta)`.

Gauge transformations `eta(x) in Z2` act by `U_i(x) -> U_i(x) + eta(x) + eta(x+e_i)`. For `(2,1,1)` there are `64` spatial configurations and gauge orbits of size `2` (the global flip acts trivially), hence `32` gauge orbits. In the normalized orbit-sum basis the restricted operator is represented by `B[alpha,beta] = V_rep(beta) * K_red[alpha,beta]` with `K_red[alpha,beta] = sum_{b in orbit(beta)} K[rep(alpha),b]`; the symmetric representative is `S = diag(sqrt(V_rep)) K_red diag(sqrt(V_rep))`, and `B` is similar to `S`. Thus `K_red` positive definite (which implies `S` positive definite) implies every eigenvalue of `B` is real and positive; strict positivity of `B` gives Perron-Frobenius simplicity of the top eigenvalue `lam_0` and strict domination of all other eigenvalues.

## 2. Exact certificates (`checks.py` -> `checks.log`)

All certificates are deterministic pure Python 3 standard-library exact `Fraction`/integer arithmetic; numerical Jacobi eigenvalues are displayed only for orientation.

### 2.1 `1x1x1` reduction check at `tanh(beta)=1/2` (`w=1/3`)

- `B111` is exactly `2 [[1,w],[w,1]]^{tensor 3}` entrywise.
- Exact trace `Tr B111 = 16`; exact Faddeev-LeVerrier characteristic polynomial equals the product over the 8 eigenvalues
  `2(1+w)^3 r^k` with `r=1/2` and multiplicities `C(3,k)` (`k=0..3`), i.e. `2(1+w)^3=128/27` times `{1, 1/2 (x3), 1/4 (x3), 1/8 (x1)}`.
- All 8 eigenvalues are positive: 1 vacuum + **7 excited atoms**.
- Exact integer-scaled Perron bounds and exact rational `e^c` bracket (width `2.146e-61`) certify `T=14` fails and `T=15` passes `Tr(R^T)<=e^c` (equivalently `X<=c`), so `T_cert(1^3)=15`, reproducing the accepted `1^3` certificate.

### 2.2 `2x1x1` at `tanh(beta)=1/2` (`w=1/3`)

- 64 spatial configurations, 32 gauge orbits of size 2 (gauge-invariant dimension 32).
- `K_red` is exactly symmetric and exact rational `LDL^T` has all 32 pivots strictly positive (minimum pivot `1.77577...`), certifying `K_red > 0` and hence 32 positive real transfer eigenvalues.
- `B` has strictly positive rational entries; integer scaling `N = 59049 B` is a positive integer matrix.
- Exact Collatz-Wielandt/Perron bounds (13 integer power iterations) give
  `lam_0(N) in [563861.916153..., 563861.916153...]` with relative width `6.153e-15`.
- Exact integer trace powers certify:
  - `T=36` fails: `Tr(N^36) > hi^36 e^c_hi` (so `Tr(R^36)>e^c`);
  - `T=37` passes: `Tr(N^37) <= lo^37 e^c_lo` (so `Tr(R^37)<=e^c`).
  Hence `T_cert(2x1x1)=37` and exactly **31 excited atoms** (plus one vacuum eigenvalue).
- Numerical eigenvalue ratios `lam_i/lam_0` (symmetric representative, `NUMERICAL`): top entries
  `1, 0.767071950 (x2), 0.588399377, 0.250000000, 0.191767988 (x2), 0.147099844, 0.085230217 (x2), ...`;
  the full 32-entry list is in `checks.log`.

### 2.3 `2x1x1` at `tanh(beta)=1/3` (`w=1/2`)

- Same 32-dimensional construction; `K_red` exactly symmetric with 32 positive exact `LDL^T` pivots (minimum `0.569531...`).
- Integer scaling `N = 256 B`; exact Perron bounds give `lam_0(N)=4955.81762244...` (relative width `1.715e-15`).
- Exact trace-power certificate: `T=14` fails (`Tr(N^14) > hi^14 e^c_hi`), `T=15` passes (`Tr(N^15) <= lo^15 e^c_lo`), so `T_cert(2x1x1, tanh beta=1/3)=15`; again 31 excited atoms.
- Numerical ratios (display): `1, 0.511381300 (x2), 0.261510834, 0.127845325 (x2), 0.111111111 (x1), 0.065377709 (x4), ...`.

## 3. Separator interpretation and scope

| 4D Z2 spatial torus | coupling | gauge-invariant dim | positive eigenvalues | excited atoms | certified `T_cert` (`X<=1/8192`) |
|---|---|---:|---:|---:|---:|
| `1x1x1` | `tanh beta=1/2` | 8 | 8 | 7 | 15 |
| `2x1x1` | `tanh beta=1/2` | 32 | 32 | 31 | 37 |
| `2x1x1` | `tanh beta=1/3` | 32 | 32 | 31 | 15 |

**Interpretation.** (i) At fixed finite group Z2 and fixed finite spatial torus, the transfer operator is finite-dimensional: the canonical fixed-action limit has finitely many atoms, `(P)` fails, and `(CTL)` holds trivially; this is the exact finite-group branch (contrast 2D continuous-group U(1)/SU(2) infinite-atom benchmarks and earlier report Poisson-tail `t_U=c>0` UV-tail counterexamples). (ii) Enlarging the 4D spatial torus from `1x1x1` to `2x1x1` at the same coupling increases the certified atom count `7 -> 31` and the single-time threshold `15 -> 37`, showing that finite-group "no-escape" and `(B_tun)`-type box-time thresholds are strongly volume-dependent already in 4D; no extrapolation to 4D SU(2) Wilson is valid. (iii) The actual 4D SU(2) Wilson principal-box targets `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E` and the mass gap remain **`OPEN`**; this report supplies exact finite-group testbed data and a separator, not an actual-Wilson theorem or counterexample.

## 4. Reproducibility

From this report's directory:

```sh
python3 checks.py > checks.log    # SUMMARY PASS=30 FAIL=0
```

The script is deterministic, uses only `sys`, `math`, `fractions`, `itertools`, reads no files, and makes no network calls.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
