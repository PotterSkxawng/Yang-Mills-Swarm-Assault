# Fixed-box trace bridge: purity-defect dictionary and exact Z2 certificates

`tables/z2_2p1d_extended.csv`, `tables/z2_2p1d_crossings.csv`, `logs/z2_ext.log`; `lib_interval.py`;
`checks.py` → `logs/checks.log` (**70 PASS / 0 FAIL**, pure Python stdlib).

**Labels:** `PROVED` (complete algebra/inequality proof here), `EXACT/CERTIFIED` (exact rational
finite-matrix arithmetic with outward-rounded rational interval log/exp; no floating point enters
a certificate), `PROVED-CONDITIONAL` (named hypothesis), `NUMERICAL` (display/double only),
`CLAIMED` (external unrefereed assertion, checked as text not re-proved), `OPEN` (actual 4D target).

---

## 0. Verdict at a glance

1. **Actual 4D SU(2) Wilson fixed-box trace at crossover remains `OPEN`.** Nothing in this report
   proves or disproves the actual-Wilson target `X_{(2T)^3}(T;β_N)≤c=1/8192` at a principal box
   per cutoff along the asymptotic-freedom tuning, Smith `E`, `(B_tun)`, FVC, or the mass gap.
   No top-tier/a breakthrough is claimed. All new results below are exact algebra, exact
   rational 2+1D/4D Z2 testbed certificates, threshold/budget conversions, or no-go packaging.
2. **Transferable bridge #1 - Trace-Purity-Defect dictionary (`PROVED`).** For any positive
   self-adjoint transfer operator with normalized eigenvalues `1=r_0≥r_1≥…≥0`, put
   `Z(t)=Tr R^t`, `X(t)=log Z(t)`, `A_t=Z(t)−1`, `b(t)=2X(t)−X(2t)`,
   `Q(t)=Z(2t)/Z(t)^2=e^{−b(t)}`. Then
   \[
   X(t)\;\le\; b(t)\;\le\;2X(t),\qquad
   1-e^{-X(t)}\;\le\;1-Q(t)\;\le\;1-e^{-2X(t)}.
   \]
   At `X≤c=1/8192`, `b≤2c=1/4096=2.44140625e-4` and
   `1−Q≤1−e^{−2c}=1−e^{−1/4096}=2.4411082510e-4`. This **automatically passes every external
   purity threshold**: Grover D=4 `1/450` (slack `9.10×`), rStation #4 `1/69` (`59.37×`),
   rStation #2 `1/512` (`8.00×`), George (`D≤1/4096`, `59.8×` stronger than Smith; equivalent
   purity exactly `1−e^{−2c}`). Conversely `1−Q≤ε` implies only `X≤−log(1−ε)`, **sharp**
   (approached by `~A` near-degenerate excited states `r_j→1`): threshold factors are
   `1/450 ↔ X≤18.225c`, `1/69 ↔ 119.593c`, `1/512 ↔ 16.016c`, `1/548 ↔ 14.963c`,
   `D≤1/4096 ↔ X≤2c`. **Purity bootstraps cannot replace fixed-box trace control.**
3. **Transferable bridge #2 - Exact consumer-threshold dictionary (`PROVED` arithmetic).**
   - **Grover/rStation/George purity criteria are exact monotone transforms of Smith's bulk
     defect `D`.** With `β` Grover's inverse temperature (Euclidean time extent) and all `D=4`
     sides equal, `Q=Z(2L,…,2L,2β)/Z(L,…,L,β)^{16}=e^{−D}` with
     `D=16log Z(L^4)−log Z((2L)^4)` = Smith `D_N(h;ℓ0)` per box at fixed gauge coupling.
     Grover D=4 `1−Q≤1/450 ⇔ D≤log(450/449)=0.0022246950` - **strictly stronger than Smith
     `D≤2/137=0.014598540` by 6.56×**.
     rStation #4 `1−Q≤1/69 ⇔ D≤log(69/68)=0.0145987994=2/137+2.59275e-7` - **slightly weaker**
     than Smith's exact `2/137` by relative `1.776e-5`; Smith `E` implies per-box
     `1−Q≤1−e^{−2/137}=0.0144924981<1/69`.
     George `D≤1/4096=0.0002441406` - **59.80× stronger** than Smith, **9.11× stronger** than
     Grover D=4; equivalent purity `1−Q≤1−e^{−1/4096}`.
   - **da Silva Jr. seed = temporal purity defect.** `D_ret(L)=2log Z(L×(2L)^3)−log Z((2L)^4)`
     equals `b(L)=2X(L)−X(2L)` on the fixed spatial torus `(2L)^3` exactly (`λ_0` cancels).
     `X(L)≤c ⇒ b(L)≤2c`, **237.57× stronger** than `D_ret≤0.058`; `b≤0.058 ⇒ X≤0.058` only.
   - **Smith torus budget:** `b_3≤2c` consumes `1.6724%` (`137/8192`) of `D*=2/137`; a uniform
     `X_i≤c` on all four transverse tori gives `D≤15·2c=30c=2055/8192·D*=25.085%` of `D*`
     (slack `3.9864×`). `X≤c ⇒ D(2T)≤Φ(c)=2.30149e-4=1.577%` of `D*` (MAC(2)).
     `x_crit=9.544279e-4` is `7.8187×` weaker than `c`.
4. **New exact rational 2+1D Z2 certificates (`EXACT/CERTIFIED`, testbed only).** Independent
   integer-scaled exact transfer matrices on spatial 2×2 (dim 32) and 2×3 (dim 128), 15 rational
   `t=tanh(β/2)` values, exact `Tr T,Tr T^2,Tr T^4`, exact rational `Q(t)=Tr T^{2t}/Tr T^t^2`,
   exact Collatz-Wielandt top brackets, certified intervals for `X(1),X(2),X(4),b(1),b(2)`,
   independently reproducing report at `t=1/10,4/11` to `≤5e-7`. Threshold crossing ordering
   matches the constant table exactly: `X≤c`/`b≤2c` cross at `β=0.005524` (2×2) and `0.006365`
   (2×3); then `1/548 < 1/512 < 1/450 < 1/69 < 2/137 < 0.058` cross at `β=0.01510,0.01562,
   0.01666,0.04247,0.04263,0.08449` (2×2) and `0.01733,0.01793,0.01912,0.04823,0.04840,0.09423`
   (2×3). On the critical/deconfined side `β≈0.76` all fail by `10^4-10^5`.
5. **Exact 4D Z2 temporal purity (`EXACT/CERTIFIED`, testbed only).** From report's quoted exact
   rational traces on spatial `2×1×1` at `t=tanh(β/2)=1/10` (`β=0.20067`):
   `Q=Tr T^2/(Tr T)^2=0.2657627045`, `1−Q=0.7342372955`, `b=−log Q=1.3251514567` - far above
   every consumer threshold, consistent with report's `N=1` trace failure (`X≈0.129`).
6. **Finite-box truncation ceiling (`PROVED` packaging + `QUOTE`).** Tail-to-threshold decision
   lemma below converts any certified truncation `(δ_N,[l_B,u_B],a_t,τ_t)` into certified
   PASS/FAIL for `X(t)≤c`; the `(1,1,1)` slice data certify failure at `β=0.05-0.5` (`X=0.04-0.49`,
   300-4000× above `c`, conditional on exact truncated entries; 4D quadrature interval OPEN).
   Fixed-box no-go (`QUOTE` v4 Thm 10 / FIXEDBOX_ASYMPTOTICS Thm 2.2) kills **every** fixed-box
   sequence with `16T^4ε(β/2)≤3/32` (`X≥0.659>2/137>c`); the ceiling is dynamical, not truncation
   precision; moving physical box `T_N=Ns` (principal trajectory) is essential and OPEN.

---

## 1. Verified inputs (read-only; exact locators)

- **report** `the working archive` & `src/z2_2p1d_certified.py`, `src/interval_rat.py`:
  rigorous character-truncation tail theorem on the 4D SU(2) `(1,1,1)` slice
  (`T=D^{1/2}KD^{1/2}`, `c_n=2I_{n+1}(β)/β`, `‖K‖≤e^{3β}`, `η_N=√(c_{N+1}c_0²)`,
  `δ_N=e^{3β}(2c_0^{3/2}η_N+η_N²)`, trace excess `τ_t=t‖T‖^{t-1}e^{3β}Tr(DQ_N)`), 2+1D Z2
  `2×2/2×3` certified spectra, combined combined `(1,1,1)` intervals; read for cross-check.
- **report** `the working archive`: exact 4D Z2 `2×2×2` transfer (dim 131072), exact
  rational `Tr T`, `Tr T^2` on spatial `2×1×1` at `t=1/10,1/2`, free-gluon
  `X_free=2.9541078014681419…`, toron rotor threshold `β_c=0.0247291026277…`, no-extrapolation.
- **ONEBOX_TRACE_ATTACK.md** (report): exact `(B_tun)` trace-norm equivalence
  `X≤c ⇔ ‖R^T−P‖_1≤e^c−1`; pinned aspect-2 sequence; `x_crit=9.5442790266e-4`,
  `Φ(c)=2.3014909717e-4`, factor `7.81867338`.
- **FIXEDBOX_ASYMPTOTICS.md** (report): v4 Thm 10 fixed-box no-go, `16T^4ε≤3/32 ⇒ X≥0.659`.
- **FULL_SPECTRUM.md** (report): `(1,1,1)` full spectra through `nmax=4`, `b_1=1/548` crossing
  `β=0.00121556`, exact strong-coupling `D_2` series crossing `2/137` at `β*=0.31528190`.
- **report** `the working archive` + raw `grover.txt`, `rstation_p2.html`,
  `rstation_p4.html`: Grover Eq. (13)-(14) `Q(L,β)=Z(2L,…,2L,2β)/Z(L,…,L,β)^{2^D}`,
  `1−Q≤[2(2^D−1)²]^{-1}` (`1/450` for D=4), gap `log 2/β_0`; rStation #4 `1−Q≤1/69` D=4,
  gap `≥1.658/β_0` at `1/450`, threshold `2^{-9}`; rStation #2 `β_W<1/8` and
  `Q(N^4)≥1−2^{-9}` at `N=79, β_W=1/16`; George Zenodo 23227070 threshold
  `16logZ(n^4)−logZ((2n)^4)≤1/4096`; da Silva Zenodo 25508176 MIT seed `D_ret(L)≤0.058`.
  All external claims remain `CLAIMED` (unrefereed / AI-generated / not replayed here); only the
  algebra and threshold conversion are proved here.

---

## 2. Trace-Purity-Defect Bridge Lemma (`PROVED`)

Let `R` be positive self-adjoint trace-class with simple top eigenvalue normalized to `1` and
remaining eigenvalues `r_j∈[0,1]`. For integer `t≥1`:
\[
A_t=\sum_{j\ge1}r_j^t,\quad B_t=\sum_{j\ge1}r_j^{2t},\quad Z(t)=1+A_t,\quad
X(t)=\log Z(t),
\]
\[
b(t):=2X(t)-X(2t)=\psi(t),\quad
Q(t):=\frac{Z(2t)}{Z(t)^2}=\frac{1+B_t}{(1+A_t)^2}=e^{-b(t)}.
\]

**Lemma 1 (sandwich; `PROVED`).** `0≤B_t≤A_t` for `t≥1, r_j∈[0,1]`, hence
\[
X(t)\le b(t)\le2X(t),\qquad e^{-2X(t)}\le Q(t)\le e^{-X(t)},\qquad
1-e^{-X(t)}\le1-Q(t)\le1-e^{-2X(t)}.
\]
*Proof.* `b−X=log(1+A_t)−log(1+B_t)≥0`; `2X−b=log(1+B_t)≥0`. `Q=e^{-b}` gives the second chain.
Bounds are sharp: `B_t→A_t` (`A_t=1` gives `b=X=log2`) and `B_t/A_t→0` with many tiny weights
gives `b→2X`. `∎` Exact dyadic identity (from `X(t)=½b(t)+½X(2t)`):
\[
X(t)=\sum_{j\ge0}2^{-(j+1)}b(2^jt).
\]

**Lemma 2 (threshold conversion; `PROVED`).** For `ε∈(0,1)`:
(a) `1−Q(t)≤ε ⇒ X(t)≤−log(1−ε)`, sharp: take `M≈ε/(1−ε)` excited eigenvalues with `r_j^t→1`
so `B_t→A_t`, `1−Q→A_t/(1+A_t)`. (b) `X(t)≤c ⇒ 1−Q(t)≤1−e^{-2c}` and `b(t)≤2c`.
(c) `b(t)≤δ ⇒ X(t)≤δ` (since `X≤b`); `X(t)≤c ⇒ b(t)≤2c`; `b(t)≥X(t)`.

**Exact constants** (`bridge.py` → `logs/bridge_constants.log`, outward-rounded rational intervals,
also cross-checked against 80-digit `Decimal` in `checks.py`):

| quantity | exact / interval value |
|---|---:|
| `c` | `1/8192 = 0.0001220703125` |
| `δ=e^c−1` | `0.000122077763383771…` |
| `log(1/δ)` | `9.010852311502157…` |
| `2c=1/4096` | `0.000244140625` |
| `e^{-c}`, `e^{-2c}` | `0.999877937137777…`, `0.999755889174897…` |
| `1−e^{-c}`, `1−e^{-2c}` | `0.000122062862222559…`, `0.000244110825102783…` |
| `1/450` | `0.0022222222…` = `9.102×` larger than `1−e^{-2c}` |
| `1/69` | `0.0144927536…` = `59.37×` larger than `1−e^{-2c}` |
| `1/512` | `0.001953125` = `8.001×` larger than `1−e^{-2c}` |
| `1−e^{-2/137}` | `0.0144924981…`; `1/69` exceeds it by `+2.555e-7` |
| `D*=2/137` | `0.014598540145985…` |
| `log(69/68)` | `0.014598799421152…`; `D*` plus `+2.59275e-7` (relative `+1.776e-5`) |
| `D_Grover=log(450/449)` | `0.002224695022…` = `18.225c`; `D*/D_Grover=6.562` |
| `D_George=1/4096` | `0.000244140625`; `D*/D_George=59.796`, `D_Grover/D_George=9.112` |
| `0.058/(2c)` | `237.568`; `0.058/D*=3.973` |
| `x_crit` | `9.5442790266e-4 = 7.8187c` |
| `Φ(c)` | `2.3014909717e-4 = 1.577% D*` |

**Sharp converse table** (`1−Q≤ε ⇒ X≤−log(1−ε)`; exact intervals):

| purity criterion | `ε` | `X_max=−log(1−ε)` | `X_max/c` |
|---|---:|---:|---:|
| Grover D=4 | `1/450` | `0.002224695` | `18.225` |
| rStation #4 | `1/69` | `0.014598799` | `119.593` |
| rStation #2 | `1/512` | `0.001955035` | `16.016` |
| FVC `q*` | `1/548` | `0.001826485` | `14.963` |
| George equiv. purity | `1−e^{-1/4096}` | `1/4096=2c` | `2.000` |

*(Relevant Smith/FVC `q*` satisfies `Q_2−1≤q*=9.132425e-4` and `b=1/548` is the finite-slice
threshold in report/FULL_SPECTRUM; `1−Q≤1/548` is the corresponding purity .)*

---

## 3. Consumer-chain map: what moves what (`PROVED`)

**Opening 3 → Smith `E` / MAC(2) / FVC (`constant budget`).**
Smith/FVC transverse-torus decomposition `D_N(h;ℓ0)=Σ_{i=0}^3 w_i b_i`, `w=(8,4,2,1)`, with
`b_3=b(L)` on spatial `(2L)^3`:
- `X≤c` on `T_3` gives `w_3 b_3≤2c=2.44140625e-4`; fraction of `D*=2/137` is `137/8192=1.6724%`.
- If `X_i≤c` on all four tori, `D≤15·2c=30c=15/4096=0.0036621094=2055/8192·D*=25.085%` of
  `D*`, slack `8192/2055=3.9864×` - a viable **alternative sufficient constant package** for E
  (all four `X_i≤c` ⇒ E via `b_i≤2X_i`), while `X≤c` on one torus consumes only 1.67%.
- `X≤c ⇒ D(2T)≤Φ(c)=2.30149e-4=1.577% D*`; MAC(2) weakens the required target from `c` to
  `x_crit=7.8187c`.
- Smith `E ⇒ b_3≤D*` and `X≤b` ⇒ `X(3)≤D*` (necessary; in `X`-units weaker than
  `x_crit` by `15.29×` and weaker than `c` by `119.59×`).

**Opening 3 → external purity/doubling consumers.** The exact dictionary shows every external
threshold sits at a known multiple of `c` in `X`-units (or `2c` in `b`-units); the strict ordering
is `X≤c` (strongest) ⇒ `b≤2c` ⇔ `1−Q≤1−e^{-2c}` ⇒ `D_George` slice ⇒ `Grover D=4`/`FVC`/
`rStation #2` ⇒ `Smith D≤2/137` ≈ `rStation #4 1/69` ⇒ `da Silva 0.058` (weakest in `b`,
`237.6×` larger than `2c`). Cauchy-Schwarz/positivity give no converse beyond Lemma 2; a purity
certificate alone cannot bound `X` below `119.6c` (`1/69`) or `18.2c` (`1/450`).

**Opening 3 → Opening 8 (adaptive certified truncation) / Opening 12 (constructive RG landing).**
The tail-to-threshold lemma gives exact required accuracy for any certified truncation to decide a
threshold; Grover/rStation purity conditions are **the same** per-box `D_N` condition as Smith's
`E`, not an independent shortcut to the crossover. Any `RG` landing check that produces only `Q`
(or `1−Q`) gives a Smith-strength or weaker input unless it controls the exact threshold constants;
producing `Q≥e^{-2/137}` at one fixed physical box uniformly in cutoff is equivalent to Smith `E`'s
single-box condition and remains `OPEN` at crossover.

---

## 4. Finite-box truncation ceiling and tail-to-threshold decision lemma

**Tail-to-threshold lemma (`PROVED`; packaging of report Thm 1.2).** Let `B=P_NTP_N` be a
certified character truncation on a spatial torus with `‖T−P_NTP_N‖≤δ_N`, certified top-eigenvalue
bracket `λ_max(B)∈[l_B,u_B]`, exact truncated traces `a_t=Tr B^t`, tail excess
`τ_t=t(e^{3β}c_0³)^{t−1}e^{3β}Tr(DQ_N)`. Then
\[
L_t:=\log a_t-t\log(u_B+\delta_N)\ \le X(t)\ \le\
U_t:=\log(a_t+\tau_t)-t\log(l_B-\delta_N).
\]
Hence:
- **Certified FAIL:** `L_t>c ⇒ X(t)>c`.
- **Certified PASS:** `U_t≤c ⇒ X(t)≤c`.
- **Undecided** iff `L_t≤c<U_t`; assigning `X(t)` to a side requires shrinking the interval
  sensitivity `(U_t−L_t)` below the distance to the threshold in `X`-units (`c=1.22e-4`), i.e.
  relative trace/λ error `≲(X−c)/X` at the working point.
- Applying `b`-bounds: certified `X` interval `[L_t,U_t]` gives `X≥L_t ⇒ b≥L_t` and
  `X≤U_t ⇒ b≤2U_t` (cruder than direct trace ratio `b=2log TrT^t−logTrT^{2t}`, which needs no
  `λ_0` bracket).

**4D `(1,1,1)` slice status (`QUOTE` report; conditional on exact truncated entries).** report's
combined intervals (N=4) at `β=0.05,0.10,0.20,0.30,0.50` give `X(1)∈[0.0389617,0.0389788]`,
`[0.0807594,0.0808723]`, `[0.1722146,0.1730851]`, `[0.272672,0.275965]`, `[0.490034,0.512735]` - all
300-4000× above `c`, and `b=2X−X(2)` is `0.077,0.160,0.336,0.526,0.932` vs `D*=0.0146`.
Thus the `(1,1,1)` slice **fails every consumer threshold for `β≥0.05`**; only at tiny `β` does
it pass (`b_1=1/548` crosses at `β=0.00121556`, report), a strong-coupling tiny-box regime.
Tail half-widths are already tiny at N=4-9 (`δ_N/‖T‖=7.4e-6` at `β=0.05,N=4`; `1e-6` at
`β=0.5,N=9`, report table), so truncation precision is not the bottleneck.

**Fixed-box no-go (`PROVED` in v4 Thm 10; quoted in FIXEDBOX_ASYMPTOTICS Thm 2.2).** For
`16T^4ε(β/2)≤3/32`, `X_{(2T)^3}(T;β)≥0.659>2/137>c`. Every fixed lattice box `T` eventually
satisfies this as `β→∞`. Therefore no fixed-box truncation can ever certify the crossover target;
the principal moving box `T_N=Ns` is required and its `X_N(s)≤c` remains `OPEN` for actual SU(2) Wilson.

---

## 5. Expanded exact rational 2+1D Z2 testbed (`EXACT/CERTIFIED`, testbed only)

**Construction (own implementation, cross-checked against report).** Spatial torus `Lx×Ly`
(`2×2`, `2×3`), cycle space dimension `V+1` (`dim 32,128`), four `Z2²` homology blocks
(`dim 8,32`). With rational `t=tanh(β/2)=p/q`, build the integer-scaled row transfer operator
`T = C diag(κ) C` where `C_{m,m'}=Σ_{S:∂S=m⊕m'} t^{|S|}` (`|S|`=number of spatial plaquettes
selected) and `κ(m)=tanh(β)^{|m|}=(2t/(1+t²))^{|m|}` (`|m|`=number of occupied links). Clearing
denominators exactly gives integer matrices `M/D` with `D=q^{2P}(p²+q²)^E`; all traces
`Tr T,Tr T²,Tr T⁴` and `Q=Tr T^{2t}/(Tr T^t)²` are exact `Fraction`s; `λ_0` is bracketed by exact
rational Collatz-Wielandt on strictly positive blocks (seed grid `10^12`, exact integer matvec);
`X,b` intervals use outward-rounded 30-digit rational `log_bounds`. Validation: exact match to all
four report `t=1/10,4/11` entries (`X(1),X(2)`) within `5e-7` (report prints 7-9 decimals);
`checks.py` verifies all exact rational identities and interval inequalities.

**Selected certified table** (intervals collapsed to midpoints; exact rational endpoints in
`tables/z2_2p1d_extended.csv`; `exceeded` lists consumer inequalities strictly violated):

| spatial | `t` | `β=2atanh t` | `X(1)` | `b(1)` | `Q(1)` | `1−Q(1)` | exceeded thresholds |
|---|---:|---:|---:|---:|---:|---:|---|
| 2×2 | 1/1000 | 0.00200 | 1.600e-5 | 3.200e-5 | 0.999968 | 3.20e-5 | none |
| 2×2 | 1/500 | 0.00400 | 6.400e-5 | 1.280e-4 | 0.999872 | 1.28e-4 | none |
| 2×2 | 1/300 | 0.00667 | 1.778e-4 | 3.556e-4 | 0.999644 | 3.56e-4 | `X≤c`, `b≤2c` |
| 2×2 | 1/200 | 0.01000 | 4.001e-4 | 8.002e-4 | 0.999200 | 8.00e-4 | `X≤c`, `b≤2c` |
| 2×2 | 1/100 | 0.02000 | 1.602e-3 | 3.203e-3 | 0.996802 | 3.20e-3 | +`1/512`,`1/548`,`xcrit`,`1/450` |
| 2×2 | 1/40 | 0.05001 | 1.007e-2 | 2.012e-2 | 0.980079 | 1.99e-2 | +`1/69`,`2/137` |
| 2×2 | 1/10 | 0.20067 | 0.174445 | 0.342587 | 0.709931 | 0.2901 | all incl `0.058` |
| 2×2 | 4/11 | 0.76214 | 1.380373 | 1.797811 | 0.165661 | 0.8343 | all |
| 2×3 | 1/1000 | 0.00200 | 1.202e-5 | 2.403e-5 | 0.999976 | 2.40e-5 | none |
| 2×3 | 1/500 | 0.00400 | 4.813e-5 | 9.626e-5 | 0.999904 | 9.63e-5 | none |
| 2×3 | 1/300 | 0.00667 | 1.333e-4 | 2.679e-4 | 0.999732 | 2.68e-4 | `X≤c`, `b≤2c` |
| 2×3 | 1/100 | 0.02000 | 1.217e-3 | 2.435e-3 | 0.997568 | 2.43e-3 | `X≤c`,`2c`,`1/512`,`1/548`,`xcrit`,`1/450` |
| 2×3 | 1/40 | 0.05001 | 7.813e-3 | 1.561e-2 | 0.984514 | 1.55e-2 | +`1/69`,`2/137` |
| 2×3 | 1/10 | 0.20067 | 0.154343 | 0.303853 | 0.737969 | 0.2620 | all incl `0.058` |
| 2×3 | 4/11 | 0.76214 | 1.684788 | 2.340671 | 0.096263 | 0.9037 | all |

At tiny `t≤1/300` some `X(2)` intervals straddle 0 (λ₀ bracket width; true `X(2)≥0` by
positivity) and are not used for threshold decisions.

**Certified sign-change crossing brackets** (`tables/z2_2p1d_crossings.csv`; rational endpoints
with opposite certified interval signs, IVT; 2×2 endpoints re-verified independently in
`checks.py`):

| criterion | 2×2 `β` bracket | 2×3 `β` bracket |
|---|---:|---:|
| `X(1)=c` (trace budget) | `[0.00552345, 0.00552540]` | `[0.006333, 0.006500]` |
| `b(1)=2c` | `[0.005524075, 0.005524075]` | `[0.006365083, 0.006365083]` |
| `b=1/548` (FVC) | `[0.0150990446, 0.0150990452]` | `[0.017333281, 0.017333283]` |
| `b=1/512` (rSt#2) | `[0.015620563, 0.015620564]` | `[0.017928322, 0.017928324]` |
| `b=1/450` (Grover) | `[0.016661284, 0.016661286]` | `[0.019115031, 0.019115033]` |
| `b=1/69` (rSt#4) | `[0.042474913, 0.042474915]` | `[0.048231390, 0.048231392]` |
| `b=2/137` (Smith) | `[0.042629020, 0.042629022]` | `[0.048403338, 0.048403340]` |
| `b=0.058` (da Silva) | `[0.084489016, 0.084489019]` | `[0.094233207, 0.094233210]` |

Ordering exactly matches the constants table; larger spatial volume shifts crossings upward
(2×2→2×3: `X=c` from `0.00552` to `0.00636`, ~15%; `0.058` from `0.0845` to `0.0942`, ~12%);
the trace budget's passing window is deep strong coupling (`β≤0.0055-0.0064`), while the
2+1D Z2 crossover/critical/deconfined side (`β≈0.76..1.5`) has `X(1)≈1.38-1.69`, `b≈1.4-2.5`,
`Q≈0.09-0.24`, failing every threshold by `10^4-10^5`. This is the expected confined/deconfined
behaviour and confirms the external rubric qualitatively in an exactly solvable Z2 testbed (not 4D SU(2)).

---

## 6. Exact 4D Z2 temporal purity (`EXACT/CERTIFIED`, testbed only)

From report's exact rational traces on spatial `2×1×1` at `t=tanh(β/2)=1/10` (`β=0.2006707`):
`Tr T = 255377119921530254681/110462212541120451001`,
`Tr T² = 17332372106625229634250108737241657425201/12201900399479668244827490915525641902001`.
Exact ratio and certified log (`logs/checks.log`):
\[
Q=\frac{\mathrm{Tr}\,T^2}{(\mathrm{Tr}\,T)^2}=0.2657627045100429\ldots,\quad
1-Q=0.7342372954899571\ldots,\quad b=-\log Q=1.3251514566561282\ldots
\]
All `b` consumer thresholds (max `0.058`), purity thresholds (max `1/69`), and even `X≤c`
comparisons fail by huge margins; this extends report's 4D Z2 trace testbed to purity/doubling
quantities with exact rational arithmetic. It is a testbed only (abelian, fixed lattice box,
`N=1` box where the passing window is tiny `β≤0.00319`); no 4D SU(2) conclusion follows.

---

## 7. External adaptation: hypotheses checked and limits

- **an external public claim Haldane gap / Grover arXiv:2611.07400** (unrefereed preprint; raw text verified):
  purity bootstrap uses directional purities `S,T≤1`, recursion `u'≤5u²`, and in `d` spatial
  dimensions `Q(L,β)=Z(2L,…,2L,2β)/Z(L,…,L,β)^{2^D}`; criterion `1−Q≤[2(2^D−1)²]^{-1}`, gap
  `log2/β_0`. Hypotheses: Hermitian spatial transfer representation in every direction,
  reflection-positive positive transfer, finite hypercube. For Wilson lattice gauge at fixed
  coupling these are claimed/extended by rStation #4; we did not reproduce their proofs. Our
  exact dictionary shows their per-box `Q` is `e^{−D}` with `D` exactly Smith's bulk defect, so
  the criterion is not an independent estimate and its threshold `1/450` is stronger than Smith's
  `2/137` by `6.56×`.
- **rStation #2/#4** (AI-generated, no explicit licence; cite only): #2 `β_W<1/8` strong-coupling
  Bakry-Émery and explicit purity certificate `Q(N^4)≥1−2^{-9}` at `N=79, β_W=1/16` - far below
  crossover `β_W≈2.2` and fixed-spacing; its threshold maps to `X≤16.016c`, weaker than `X≤c`.
  #4 total-purity recursion `1−Q≤1/69` in D=4 - verified text; equivalent `D≤log(69/68)`, slightly
  weaker than Smith `2/137` by `1.78e-5` relative; no weak-coupling seed.
- **George Zenodo 23227070** (CC-BY-4.0): posterior covariance/localization obstruction and
  threshold `D≤1/4096`, gap `(log2)/n`; equivalent purity `1−Q≤1−e^{-1/4096}`; `59.8×` stronger
  than Smith; no weak-coupling seed; supports skepticism toward coarse-localization shortcuts
  (consistent with internal STOCHLOC).
- **da Silva Jr. Zenodo 25508176** (MIT): Lean 4 reduction to `D_ret(L)≤0.058` for some even
  `L≥256`; exact identification `D_ret(L)=b(L)` (temporal purity on spatial `(2L)^3`); `X(L)≤c`
  gives `b≤2c`, `237.6×` stronger; conversely `b≤0.058 ⇒ X≤0.058` only; seed OPEN at weak coupling.
- **Francescato 3D SU(2)** (Hexagon `2612.00919v3`, `2612.03348v2`, CC-BY-4.0, unrefereed):
  certified directional purity/seed certificates `0<β≤1.80`, gap `>0.3913` on slices both sides
  ≥8, directional purity threshold `0.069→0.13`; 3D superrenormalizable, not 4D; no 4D transfer.
  Our exact 2+1D Z2 testbed shows the same qualitative confined-pass / critical-fail pattern.
- **No external source provides a 4D weak-coupling/crossover `Q` or `X` bound**; all external
  thresholds are conditional/algebraic restatements and do not close Smith `E`, FVC, One Cube or
  the mass gap.

---

## 8. Files, reproduction, checks, labels, blockers

**Files (all in `the working archive`):**
- `REPORT.md` - this report.
- `lib_interval.py` - pure-stdlib exact rational intervals and outward-rounded fixed-point
  `log_bounds`/`exp_bounds` (`Fraction` outputs at 10^{-digits}).
- `bridge.py` → `logs/bridge_constants.log` - constants, threshold conversions, spectral extremals.
- `z2_ext.py` → `tables/z2_2p1d_extended.csv`, `tables/z2_2p1d_crossings.csv`, `logs/z2_ext.log` -
  exact rational 2+1D Z2 matrices, traces, purity, interval spectra, crossing brackets.
- `checks.py` → `logs/checks.log` - **70 PASS / 0 FAIL** independent checks: interval primitives +
  80-digit Decimal cross-checks; exact rational spectral sandwich/purity identities; z2 exact
  `Q`, `b=−log Q`, sandwich feasibility, dyadic identity `X1=½b1+¼b2+¼X4`, report replication,
  crossing sign verification, exact 4D Z2 purity, exact budget fractions.
- Reproduce (fast, pure Python 3 stdlib):
  `python3 bridge.py`, `python3 z2_ext.py`, `python3 checks.py`.

**What is PROVED here:** Lemmas 1-2 and dyadic identity; all constant comparisons/threshold
conversions and budget fractions; tail-to-threshold decision lemma (packaging report Thm 1.2);
exact rational finite-matrix certificates on 2D/2+1D/4D Z2 testbeds (exact arithmetic, outward
log intervals) and report replication; fixed-box no-go consequences quoted from v4 Thm 10.
**What is CLAIMED external (unverified here):** Grover/rStation/George/da Silva/Francescato
theorems and their hypotheses (text/exact statements verified only as reported).
**What is OPEN:** actual 4D SU(2) Wilson `X_{(2T)^3}(T;β_N)≤c` along the weak-coupling tuning,
principal-box `X_cont(s)`, Smith `E`, FVC, `(B_tun)`, One Cube `(H1)+(H2)`, mass gap; exact 4D
truncated quadrature entries on `(1,1,1)` (report) remain floating-point; actual 4D continuous
purity/defect values at crossover; anything beyond testbeds.

**Bridge summary for downstream targets:** moves Opening 8 (decision/accuracy budgets for
certified truncation) and Opening 3→Smith `E`/FVC/MAC(2) consumer accounting via explicit
constant budget (`2c` = 1.67% of `D*`; all-four-tori `30c` = 25.09% with 3.99× slack), and
sharply bounds what external purity bootstraps can supply to Opening 4/12 (they are exactly
`D`-threshold restatements, no independent crossover input). It does **not** move `E` itself:
the crossover fixed-box trace at `β_eff=O(1)` remains the open wall.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
