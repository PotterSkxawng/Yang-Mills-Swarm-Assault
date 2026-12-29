# Exact rational transfer-operator certificates for 4D finite-group Wilson models: atom-count growth on 2x1x1 and uniform Z_q 1^3 thresholds

## Integrator card

- **Campaign / role:** Principal-box limit campaign: trace/spectral limit, no-escape and RG-limit; Computation/Certification 2 (E2).
- **Exact claims and labels:**
  1. **`PROVED`** (exact rational matrix/PSD/Hankel certificate, 4D finite-group `Z_2` Wilson toy, `2 x 1 x 1` spatial torus at `u = tanh(beta) = 1/2`): the gauge-invariant one-step transfer operator has dimension `32`; its rational similar form `M = K_red D` scales to an integer matrix `W = 32768 M` with all entries positive; `T = D^{1/2} K_red D^{1/2}` is symmetric positive definite (all 32 exact rational `LDL^T` pivots of `K_red` are positive and all 32 `D` values are positive). Exact rational trace moments `Tr(W^t)`, `t = 0..64`, are certified; the `33 x 33` Hankel matrix of these moments has exact rank `14` (explicit nonzero `14 x 14` minor; leading `15 x 15` determinant zero). Therefore the transfer operator has exactly **14 distinct positive energies** (the vacuum plus 13 distinct excited energies) and **31 excited levels counted with multiplicity** (32 levels in total). The Perron root satisfies the exact rational Collatz-Wielandt bracket `lambda_0(W) in [56851.787595374324541307513069064..., 56851.787595374324541307513540440...]` (width `4.714e-22`, so `lambda_0(M) in [1.734978869487741837808456819734..., 1.734978869487741837808456834119...]`). The finite-box trace threshold is certified exactly: `X(20) > c` and `X(21) <= c`, so **`T_cert = 21`** for `X(T) <= c = 1/8192`, decided from rational inequalities alone without `(CTL)` or `(P)`.
  2. **`PROVED`** (exact rational spectral/Hankel certificate, uniform 4D finite-group `Z_q` `1^3` family, `q = 2..7`): with single-link transition `A_q = (1/2) I + (1/(2q)) J` (diagonal `(q+1)/(2q)`, off-diagonal `1/(2q)`), `A_q` has spectrum `{1, (1/2)^(q-1)}` with exact nullities `dim ker(A_q - I) = 1` and `dim ker(A_q - I/2) = q-1`. The tensor-cube transfer `T_q = A_q^{tensor 3}` has eigenvalues `2^{-k}` with multiplicities `C(3,k)(q-1)^k` (`k = 0,1,2,3`), hence **4 distinct energies** and exactly **`q^3 - 1` excited ordered levels** (`7, 26, 63, 124, 215, 342` for `q = 2..7`). Exact rational trace identities `Tr(A_q^t) = 1 + (q-1)2^{-t}`, `Tr(T_q^t) = (1 + (q-1)2^{-t})^3` hold; the exact Hankel rank is `4` for every `q`; exact rational threshold comparisons certify `T_cert = 15, 16, 17, 17, 17, 18` for `q = 2..7` respectively. The `q=2` and `q=3` rows recover the earlier `Z_2`/`Z_3` `1^3` couplings and thresholds; the `q=4..7` rows are new members of this uniform rational family (the `q=4` coupling differs from the earlier selected `Z_4` coupling, so its `T_cert = 17` is not in conflict with the earlier `T_cert = 16` for that different matrix).
  3. **`PROVED`** (finite-dimensional scope statement): every model above is a finite-atom branch. Because the Hilbert space is finite-dimensional, `(CTL)` holds trivially at every `t > 0`; because there are only finitely many ordered levels (`31` on `2 x 1 x 1`; `q^3 - 1` on `1^3`), `(P)` fails. Comparing the same coupling `u = 1/2` on `1^3` (`8` total levels, `4` distinct energies, `7` excited levels, `T_cert = 15`) with `2 x 1 x 1` (`32` total levels, `14` distinct energies, `31` excited levels, `T_cert = 21`) gives a certified **atom-count growth with spatial volume** in the finite-group finite-atom branch. The single-time trace threshold `X(T) <= c` is likewise decided exactly on these finite groups without any `(CTL)` or `(P)` input.
  4. **`OPEN`:** actual 4D SU(2) Wilson `(CTL)_s`, `(P)_s`, single-time `X_cont(s) <= c`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, the mass gap and Clay remain `OPEN`. No finite-group or toy result below is promoted to actual 4D SU(2) Wilson.
- **Scope:** exact rational linear algebra, LDL^T/PSD, Hankel-rank, Collatz-Wielandt Perron-bracket and trace-threshold certificates for finite-group 4D `Z_2`/`Z_q` transfer operators on the `2 x 1 x 1` and `1^3` spatial tori. No continuum theorem, no actual SU(2) Wilson theorem, no Clay claim.
- **Constants:** `c = 1/8192 = 0.0001220703125`; exact rational bounds `e_low = 1 + c + c^2/2 + c^3/6 < exp(c) < e_high = e_low + c^4/(24(1-c))` with `e_high - e_low < 1e-16`; `u = 1/2`; `S = 32768`; `Tr(W) = 324000`; `lambda_0(W)` bracket width `4.714e-22`; `Z(20) >= 1.000201008295796066... > exp(c)` and `Z(21) <= 1.000121549627292597... < exp(c)`; `1^3` `Z_q` `S_Tcert` and `S_Tprev` exact rationals stored in certificate (decimal displays: `q=2,3: 1.0000915555283711 / 1.0001831166448483`; `q=4,7: 1.0000686661224001 / 1.0001373353880858`; `q=5: 1.0000915555283711 / 1.0001831166448483`; `q=6: 1.0001144452835988 / 1.0002288992986799`).
- **Files:** `REPORT.md`; `CLAIM.md`; `certify_all.py`; `verify_certificates.py`; `corruption_tests.py`; `checks.py`; `checks.log` (`PASS=60 FAIL=0`, including embedded verifier acceptance and corruption suite `67 PASS / 0 FAIL`); `certificates/z2_2x1x1.json`; `certificates/zq_1x1x1.json`.
- **One-line public summary:** Exact rational PSD, Hankel-rank, Perron-bracket and trace-threshold certificates show finite-atom finite-group 4D Wilson toy transfer operators on `2 x 1 x 1` (14 distinct energies, 31 excited levels, threshold 21) and uniform `Z_q` `1^3` (`q^3 - 1` excited levels, thresholds 15-18), with atom count growing with group order and spatial volume.
- **Opening exploited -> result -> ledger status change:** exploited the finite-group finite-atom branch and exact rational transfer-matrix method of the principal-box campaign, the atom-dichotomy / no-escape framework (`(P)_s` iff infinitely many atoms; finite atom counts force failure of `(P)_s`) and the Hankel determinant criterion for atom counts -> produced new exact rational certificates for the `2 x 1 x 1` `Z_2` transfer operator (32-dimensional gauge-invariant sector, 14 distinct energies, 31 excited levels, Perron bracket, `T_cert = 21`), extended the uniform `1^3` `Z_q` family through `q = 7` with exact spectra, Hankel ranks and thresholds, and verified all by an independent verifier with 67 corruption checks -> moves the `(P)_s` / no-escape / infinite-atom-alternatives ledger item from generic finite-atom toy evidence to certified finite-group atom counts that grow with spatial volume and group order, and moves the single-time `X_cont(s) <= c` ledger item with an exact finite-group box threshold; actual 4D SU(2) Wilson inputs remain `OPEN`.

---

## 1. Exact definitions of the certified models

### 1.1 Uniform `Z_q` on the `1^3` spatial torus

Let `q >= 2` and let `A_q` be the `q x q` symmetric circulant matrix with entries

\[
(A_q)_{ij} = \begin{cases} (q+1)/(2q), & i=j,\\ 1/(2q), & i\ne j,\end{cases}
\qquad\text{i.e.}\qquad A_q = \tfrac12 I_q + \tfrac1{2q}\mathbf 1\mathbf 1^T .
\]

Rows sum to `1` and all entries are positive rationals. Its exact eigenvalues are `1` (on the constant vector, multiplicity `1`) and `1/2` (on the `(q-1)`-dimensional sum-zero subspace, multiplicity `q-1`); equivalently `dim ker(A_q - I) = 1` and `dim ker(A_q - I/2) = q-1` over `Q`. The `1^3` one-site-torus transfer operator factorizes as `T_q = A_q^{tensor 3}` on the `q^3`-dimensional space; its spectrum is

\[
\operatorname{spec}(T_q) = \{2^{-k}\text{ with multiplicity }\binom{3}{k}(q-1)^k : k=0,1,2,3\},
\]

with total multiplicity `(1+(q-1))^3 = q^3`, exactly `4` distinct energies (`1, 1/2, 1/4, 1/8`) and `q^3 - 1` excited ordered levels. The exact trace sequence is

\[
\operatorname{Tr}(T_q^t) = \operatorname{Tr}(A_q^t)^3 = \bigl(1 + (q-1)2^{-t}\bigr)^3 \qquad (t \ge 0),
\]

and the box trace is `X_q(T) = log Tr(T_q^T) = 3 log(1 + (q-1)2^{-T})`. Since the vacuum eigenvalue `1` is simple and every other eigenvalue is in `(0,1)`, `X_q(T)` is strictly decreasing in `T` and the threshold `T_cert(q) = min{T >= 1 : X_q(T) <= c}` is exactly characterized by the strict inequalities `(1 + (q-1)2^{-T_cert})^3 < exp(c) < (1 + (q-1)2^{-(T_cert-1)})^3` (both sides certified with the rational bounds `e_low < exp(c) < e_high`).

### 1.2 `Z_2` on the `2 x 1 x 1` spatial torus

The spatial lattice has two vertices along the `x` direction, two parallel `x`-links `e_0, e_1` joining them, and four loop links `y_0, y_1, z_0, z_1` (one `y`-loop and one `z`-loop at each vertex), for `6` links total. A `Z_2` gauge transformation flips `e_0` and `e_1` simultaneously and leaves the loop links invariant. The gauge orbits of link configurations are therefore indexed by the gauge-invariant `x`-cycle holonomy `h = e_0 e_1 in {+1,-1}` together with `(y_0,y_1,z_0,z_1) in {+1,-1}^4`: exactly `2^5 = 32` gauge-invariant basis states. (Each orbit has size `2`; the orbit-normalized invariant states give symmetric matrix elements.)

Let `u = tanh(beta) = 1/2`. The single-link temporal kernel is `K(s,s') = (1 + u s s')/2` (`3/4` if `s=s'`, `1/4` otherwise), obtained from `exp(beta s s')/(2 cosh beta)` after dropping the positive link constant. Summing the two `x`-link kernels over an `x`-gauge orbit gives the effective holonomy kernel

\[
K_h(h,h') = \frac{1 + u^2 h h'}2 = \begin{cases}5/8,& h=h',\\ 3/8,& h\ne h',\end{cases}
\]

with eigenvalues `1` and `u^2 = 1/4` (both positive). The restricted temporal kernel is

\[
K_{\rm red} = K_h \otimes K^{\otimes 4},
\]

a `32 x 32` symmetric positive-definite matrix (tensor product of positive-definite `2 x 2` factors, with eigenvalues `1` and `u^2` for `K_h`, and `1` and `u` for each `K`).

The spatial plaquettes on `2 x 1 x 1` are: two `xy` plaquettes, both with `Z_2` holonomy `h y_0 y_1`; two `xz` plaquettes, both with holonomy `h z_0 z_1`; and two `yz` plaquettes, which are commutators and have trivial holonomy. Keeping the nonconstant spatial potential (and dropping a positive overall constant) gives

\[
D(h,y_0,y_1,z_0,z_1) = (1 + u h y_0 y_1)^2 (1 + u h z_0 z_1)^2 \in \{81/16, 9/16, 1/16\} > 0.
\]

The symmetric one-step transfer operator is `T = D^{1/2} K_{\rm red} D^{1/2}`; it is symmetric positive definite because `K_red` is positive definite and `D` is positive diagonal. Its spectrum equals that of the rational matrix `M = K_red D`, since `D^{-1/2} T D^{1/2} = K_red D = M`. All entries of `M` are positive, so by Perron-Frobenius `W = S M` (`S = 32768` clears denominators, `W` integer entries in `[3, 32805]`) has a simple largest positive eigenvalue `lambda_0(W)` with positive eigenvector; all other eigenvalues of `W` are positive real and strictly below `lambda_0(W)`. The normalized box trace is

\[
X(T) = \log \operatorname{Tr}\bigl((W/\lambda_0(W))^T\bigr) = \log \frac{\operatorname{Tr}(W^T)}{\lambda_0(W)^T},
\]

which is strictly decreasing in `T` and tends to `0`.

---

## 2. Certification method (exact rational arithmetic only)

1. **Integer-scaled matrix and positivity.** Build `K_red`, `D`, `M = K_red D` over `Q` from the definitions; scale by the exact common denominator `S = 32768` to obtain integer `W`. The certificate stores `W`, `D` values, and the exact `LDL^T` pivots of `K_red`; the verifier reconstructs all these objects independently and checks each pivot is positive (hence `K_red` positive definite), each `D` value is positive, and every entry of `W` is positive.
2. **Exact trace moments.** Compute `Tr(W^t)` for `t = 0..64` by exact integer matrix powers (`Tr(W^0) = 32`, `Tr(W) = 324000`); the verifier recomputes the full list from `W` and compares.
3. **Exact Hankel rank.** For a diagonalizable operator with positive eigenvalues and positive integer multiplicities `m_j` at distinct eigenvalues `lambda_j`, the trace moments satisfy `Tr(W^t) = sum_j m_j (S lambda_j)^t`. For any `s >= K` (number of distinct eigenvalues, at most `32`), the `s x s` Hankel matrix `H_s = (Tr(W^{i+j}))_{0<=i,j<s}` factors as `V diag(m) V^T` with `V` a full-column-rank Vandermonde matrix, so `rank H_s = K` exactly. Exact rational Gaussian elimination on `H_33` gives rank `14`; the certificate stores an explicit nonzero `14 x 14` minor determinant (689 decimal digits) and the leading `15 x 15` determinant `0`, both rechecked from recomputed moments. Since `33 > 32 >= K`, this proves exactly `14` distinct positive energies (vacuum plus `13` distinct excited energies) and `31` excited levels counted with multiplicity (`32` total levels).
4. **Exact Perron bracket.** Start with positive integer vector `v_0 = (1,...,1)` and iterate `v_{k+1} = W v_k` in exact integer arithmetic for `20` steps. Collatz-Wielandt gives `min_i (W v_k)_i/(v_k)_i <= lambda_0(W) <= max_i (W v_k)_i/(v_k)_i`. The stored rational endpoints have width `4.714e-22` in `W` units and are recomputed by the verifier.
5. **Exact `exp(c)` bounds and threshold.** For `c = 1/8192`, `e_low = 1 + c + c^2/2 + c^3/6 < exp(c) < e_high = e_low + c^4/(24(1-c))`, with `0 < e_high - e_low < 1e-16`. From `lambda_0(W) in [lo, hi]`, `Tr(W^T)/hi^T <= Z(T) <= Tr(W^T)/lo^T`. The certificate verifies, exactly by cross-multiplication of rationals, `Tr(W^20)/hi^20 > e_high` (so `Z(20) > exp(c)` and `X(20) > c`) and `Tr(W^21)/lo^21 < e_low` (so `Z(21) < exp(c)` and `X(21) < c`). Monotonicity of `Z(T)` in `T` then certifies `T_cert = 21` as the exact minimal threshold.
6. **`1^3` `Z_q` certificates.** For `q = 2..7` the certificate stores `A_q`, exact nullities of `A_q - I` and `A_q - I/2`, exact single-link and tensor trace moments through `t = 16`, multiplicities, exact Hankel rank of the `9 x 9` moment matrix, and exact rational `S_Tcert = (1+(q-1)2^{-T_cert})^3 < e_low`, `S_Tprev > e_high` inequalities. All are rechecked by the independent verifier.
7. **Independent verifier and corruption controls.** `verify_certificates.py` reads only the JSON certificates and re-derives every matrix, pivot, moment, rank, determinant, Perron bracket and threshold inequality from the stated definitions in separately written exact code; it accepts both certificates. `corruption_tests.py` starts from valid certificates (positive controls accepted) and applies single-field mutations to every certificate section (matrix entry, scale, basis, `D` value, pivot sign, trace moment, Hankel rank/size/minor, `cw_steps`, Perron endpoint/order, `T_cert`, `T_prev`, `c`, `e_c` bounds, flags, stored trace bounds, counts; for `Z_q`: schema, constants, row count/order/q, `A_q` entry, nullities, trace formula/moment, multiplicities, counts, Hankel size/rank, `T_cert`, `S` values, flags). All `64` mutants are rejected (`67 PASS / 0 FAIL` including 3 positive controls). No floating point enters any certificate inequality.

---

## 3. Results

### 3.1 `2 x 1 x 1` `Z_2` transfer operator (`u = 1/2`)

| Quantity | Certified value |
|---|---|
| Gauge-invariant dimension | `32` (`5` invariant bits: `h=e_0e_1`, `y_0,y_1,z_0,z_1`) |
| Integer scaling | `S = 32768`, `W = S K_red D`, entries `3..32805` |
| Symmetric form | `T = D^{1/2} K_red D^{1/2}` symmetric positive definite (`K_red` all 32 `LDL^T` pivots positive; `D in {81/16, 9/16, 1/16}`) |
| Trace moments | exact `Tr(W^t)`, `t = 0..64`; `Tr(W^0)=32`, `Tr(W)=324000` |
| Hankel rank (`33 x 33`) | **`14`** (nonzero `14 x 14` minor, leading `15 x 15` determinant `0`) |
| Distinct positive energies | **`14`** (vacuum + **13** distinct excited energies) |
| Excited ordered levels (with multiplicity) | **`31`** (total levels `32`) |
| Perron root `lambda_0(W)` | `[56851.787595374324541307513069064..., 56851.787595374324541307513540440...]` (width `4.714e-22`) |
| Perron root `lambda_0(M)=lambda_0(W)/32768` | `[1.734978869487741837808456819734..., 1.734978869487741837808456834119...]` |
| `Z(20)` lower bound / `X(20)` | `>= 1.000201008295796066... > exp(c)` (certified `X(20) > c`) |
| `Z(21)` upper bound / `X(21)` | `<= 1.000121549627292597... < exp(c)` (certified `X(21) < c`) |
| Exact box threshold | **`T_cert = 21`** for `X(T) <= c = 1/8192` |

The `W` entries are stored explicitly in `certificates/z2_2x1x1.json` together with the basis order `(h,y_0,y_1,z_0,z_1) in {+1,-1}^5`.

### 3.2 Uniform `1^3` `Z_q` family (`q = 2..7`)

| `q` | `A_q` diagonal / off-diagonal | distinct energies | excited ordered levels `q^3 - 1` | Hankel rank | `T_cert` | `S_Tcert` (exact decimal display) | `S_Tprev` (exact decimal display) |
|---:|---|---:|---:|---:|---:|---:|---:|
| 2 | `3/4` / `1/4` | 4 | 7 | 4 | **15** | `1.0000915555283711...` | `1.0001831166448483...` |
| 3 | `2/3` / `1/6` | 4 | 26 | 4 | **16** | `1.0000915555283711...` | `1.0001831166448483...` |
| 4 | `5/8` / `1/8` | 4 | 63 | 4 | **17** | `1.0000686661224001...` | `1.0001373353880858...` |
| 5 | `3/5` / `1/10` | 4 | 124 | 4 | **17** | `1.0000915555283711...` | `1.0001831166448483...` |
| 6 | `7/12` / `1/12` | 4 | 215 | 4 | **17** | `1.0001144452835989...` | `1.0002288992986799...` |
| 7 | `4/7` / `1/14` | 4 | 342 | 4 | **18** | `1.0000686661224001...` | `1.0001373353880858...` |

Every row certifies `S_Tcert < e_low < exp(c) < e_high < S_Tprev` (exact rationals), so `T_cert` is the exact minimal positive integer with `X_q(T) <= c`. The `q=2` and `q=3` rows recover the earlier `Z_2` (`T_cert=15`, `7` excited) and `Z_3` (`26` excited, `T_cert=16`) `1^3` results; `q=4..7` extend the uniform family.

### 3.3 Volume and group-order growth in the finite-atom branch

| Model (`u=1/2` where applicable) | total levels | distinct energies | excited levels (mult.) | excited distinct energies | `T_cert` |
|---|---:|---:|---:|---:|---:|
| `Z_2` `1^3` (same as `q=2`) | 8 | 4 | 7 | 3 | 15 |
| `Z_2` `2 x 1 x 1` | 32 | **14** | **31** | **13** | **21** |
| `Z_q` `1^3`, `q=3..7` | `q^3` | 4 | `q^3-1` (26, 63, 124, 215, 342) | 3 | 16,17,17,17,18 |

On the `1^3` family the atom count counted with multiplicity grows cubically in the group order (`q^3 - 1`) although the number of distinct energies stays `4`. On `Z_2`, enlarging the spatial torus from `1^3` to `2 x 1 x 1` at the same coupling increases the total levels from `8` to `32`, the distinct energies from `4` to `14`, the excited levels from `7` to `31`, and the certified threshold from `15` to `21`. Both are exact finite-atom branches: `(CTL)` is automatic on the finite-dimensional state space and `(P)` fails.

### 3.4 Verifier and corruption outcomes

- `verify_certificates.py`: `VERIFY PASS [z2_2x1x1]`, `VERIFY PASS [zq_1x1x1]`.
- `corruption_tests.py`: `67 PASS, 0 FAIL` (`3` positive controls accepted, `64` single-field mutants rejected).
- `checks.py`: `SUMMARY PASS=60 FAIL=0`, `ALL CHECKS PASSED` written to `checks.log`.

---

## 4. Proof / obstruction logic and scope

- **Finite-group transfer spectra (`PROVED`, defined finite matrices):** for `2 x 1 x 1`, the exact gauge-orbit construction, the similarity `M = K_red D ~ T = D^{1/2} K_red D^{1/2}`, positivity of all `LDL^T` pivots and `D` values prove `M` is similar to a symmetric positive-definite matrix with positive entries. Perron-Frobenius gives a simple largest eigenvalue `lambda_0(W)`, and the exact Hankel rank `14` gives exactly `14` distinct positive eigenvalues of the `32`-dimensional operator, hence `31` excited ordered levels. The Collatz-Wielandt rational bracket and exact `exp(c)` bounds certify `T_cert = 21`.
- **Dimension/volume comparison (`PROVED`, finite-group toy scope):** the `2 x 1 x 1` gauge-invariant dimension is `2^5 = 32` (two `x`-links combine into one holonomy bit, four invariant loop links), and the `1^3` `Z_q` dimension is `q^3`. The certified spectra give the exact atom counts in the table above.
- **`(CTL)` / `(P)` classification (`PROVED` in finite-dimensional finite-group class):** on a finite-dimensional Hilbert space, `L_N(t) = sum_j exp(-t E_j)` has a constant finite limit at every `t > 0`, so `(CTL)` holds trivially. Since the number of ordered levels is finite, `(P)` fails. This realizes the finite-atom branch of the atom dichotomy and shows that in finite-group toy models the atom count can grow with group order and spatial volume while remaining finite.
- **Not claimed / `OPEN`:** actual 4D SU(2) Wilson `(P)_s`, `(CTL)_s`, single-time `X_cont(s) <= c`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, mass gap and Clay. The `2 x 1 x 1` and `1^3` operators are finite-group `Z_2`/`Z_q` lattice gauge toy transfer operators, not SU(2) Wilson transfer operators at principal tuning; no toy-to-Wilson promotion is made.

---

## 5. Ledger changes and consumer notes

| Ledger target | Previous state | This package | Actual 4D SU(2) Wilson scope |
|---|---|---|---|
| `(P)_s` / no-escape / infinite-atom alternatives | OPEN; finite-group `1^3` `Z_2/Z_3/Z_4` toy spectra and abstract/2D no-partial-escape results | Exact rational `2 x 1 x 1` `Z_2` Hankel/PSD/Perron certificate: `14` distinct energies, `31` excited levels, `T_cert=21`; uniform `1^3` `Z_q` `q=2..7` exact spectra/atom counts `q^3-1` and thresholds; certified atom-count growth with group order and spatial volume in the finite-atom branch | remains `OPEN` |
| Single-time `X_cont(s) <= c` decision without full `(CTL)/(P)` | OPEN; exact 2D benchmarks and finite-group `1^3` threshold seeds | New exact rational finite-group box thresholds `T_cert=21` (`2 x 1 x 1`) and `T_cert=15,16,17,17,17,18` (`1^3`, `q=2..7`) certified without any `(CTL)`/`(P)` hypothesis | remains `OPEN` |

**Consumer notes:** (i) every inequality is rechecked from definitions by the independent verifier; (ii) all 64 tampering mutations are rejected; (iii) the exact certificates can be consumed as finite-group testbeds for atom-dichotomy / Hankel-rank / no-escape discussions and as rational threshold checks, while actual-Wilson inputs remain separate `OPEN` hypotheses; (iv) no finite-group or toy result substitutes for actual 4D SU(2) Wilson dynamics.

---

## 6. Reproducibility

From the package directory, pure Python 3 standard library, no network or external data:

```sh
python3 certify_all.py             # writes certificates/z2_2x1x1.json and certificates/zq_1x1x1.json
python3 verify_certificates.py     # independent verifier: VERIFY PASS on both certificates
python3 corruption_tests.py        # 67 PASS / 0 FAIL
python3 checks.py                  # regenerates, verifies, corruption-tests, checks constants/tables: 60 PASS / 0 FAIL; writes checks.log
```

Deterministic parameters: `u = 1/2`; `c = 1/8192`; `S = 32768`; trace moments through `t = 64` (`2 x 1 x 1`) and `t = 16` (`1^3`); Collatz-Wielandt steps `20`; exact `Fraction`/integer arithmetic throughout; no floating point in any certificate inequality.

---

## 7. Credits and guardrails

- **Internal lineage (quoted definitions/results):** the principal-box campaign's finite-group finite-atom branch (`Z_2` `1^3` Sturm/PSD toy and `Z_3`/`Z_4` rational transfer spectra/thresholds), the atom-dichotomy and no-partial-escape results for `(P)_s`, the counting-function/Hankel determinant criterion for atom counts, the finite-group transfer-matrix conventions, and the single-time threshold `c = 1/8192`. No external data or unlicensed material were used.
- **Toy-to-Wilson guard:** every result is an exact rational theorem about finite-dimensional `Z_2`/`Z_q` finite-group transfer matrices on `2 x 1 x 1` and `1^3` spatial tori. None is a theorem or counterexample for principal-tuned 4D SU(2) Wilson Yang-Mills. Actual 4D Wilson `(CTL)_s`, `(P)_s`, `(FV-LIM)`, `(RG-LIM)`, `(B_tun)`, Smith `E`, and the mass gap remain `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
