# Theta-damped Taylor-order channel theorem, full-source minimal subtraction, and exact first-order weight-6 channel multiplicity

## Integrator card

- **Exact claims / labels.**
  1. **PROVED (exact algebra; sharp theorem).** Restoring the Taylor order `m` and damping `a^theta` in the channel sum gives, for a channel `(m,w,d)` with weight-floor exponent `kappa >= 0` and `theta >= 0`,
     `Raw_m(w,d;kappa,theta,P)(a) = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa} (1+log(1/s_j))^P`,
     `sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta)`,
     with a critical logarithm `N` iff `m+d = w+kappa`. The old `m=0` formula `max(7-w-theta,7-d+kappa-theta)` is the special case `m=0` and overstates first-order channels by one power (exact witness `m=1,w=6,d=6,kappa=3/2,theta=0`: old `5/2`, true `3/2`).
  2. **PROVED (sharp per-step tolerance).** The ratio to the `(IB_eta)` right side is bounded for `w>=6`, `theta>=0` iff `kappa+eta <= m+d-5+theta`; with Smith's `eta in (0,1)` cap, an admissible `eta>0` exists iff `kappa < m+d-5+theta` (endpoint log closed iff net log power `<=0`).
  3. **PROVED (full-source margin and window).** For the parity-truncated Ward source (`m=0,1,2`; minimal weights `w=7,6,7`; allowed `d == m+1 mod 2`) after exact `{0,4,5}` subtraction, the retained worst exponent is `sigma_fixed(kappa,theta) = max(1,kappa) - theta`; at `theta=0`, `sigma_fixed(kappa)=max(1,kappa)` and the tolerance is `kappa<2`. Exact window at `theta=0`: `(0,1)` for `0<=kappa<=1`, and `(0,2-kappa]` (closed iff net log power `<=0`) or `(0,2-kappa)` for `1<kappa<2`; `eta_max = min(1, 2-max(1,kappa))`.
  4. **PROVED + ERRATUM (full-source theta-damped minimal subtraction).** For the full `m=0,1,2` source, the unique inclusion-minimal subset of `{0,4,5}` giving `sigma<2` and a positive `(IB_eta)` window is:
     - `theta > 4+kappa`: `empty`;
     - `kappa < theta <= 4+kappa`: `{0}`;
     - `theta <= kappa` and `kappa < theta+2`: `{0,4,5}`;
     - `kappa >= theta+2`: no subset of `{0,4,5}` suffices (higher channels needed).
     If connectedness removes `d=0`: `theta > kappa` gives `empty`, `theta <= kappa < theta+2` gives `{4,5}`, and `kappa >= theta+2` is impossible with low channels only. At `theta=0` this recovers `{0,4,5}` (or `{4,5}` connected) for `kappa<2`. **ERRATUM:** applying the `m=0` theta table `{0}` iff `theta>5+kappa`, `{0,4}` for `kappa<theta<=1+kappa`, etc. to the full source is false; exact witnesses `(kappa,theta)=(0,1/2)`: old `{0,4}`, true `{0}`; `(0,9/2)`: old `{0}`, true `empty`; `(1,0)`: old `{0,4,5,6}`, true `{0,4,5}`. The `m=0` table remains valid for the order-zero residual alone.
  5. **PROVED (adaptive frontier).** Removing all channels `d<=M` (`M>=5`) has sharp per-step tolerance `q_min(M,theta)=M-4+theta` for even `M` and `M-3+theta` for odd `M`; the full source passes iff `kappa < q_min(M,theta)`. No finite `M` lowers the raw `theta=0` baseline below `1` while the first-order Taylor order is retained.
  6. **PROVED (independent exact dictionary certificate).** Direct jet-evaluation of the actual gauge-invariant weight-6 dictionary gives `dim V_6 = 20+270+210 = 500` over Q and exact B4 character with `Hom_{B4}(1,V_6)=6`, `Hom_{B4}(R^4 x V4,V_6)=0`, `Hom_{B4}(S_1,V_6)=889` for `S_1=Sym^1 R^4 x R^4 x V4`, and `Hom_{B4}(S_m,V_6)=(0,889,0,4413,0,12326,0,26374,0)` for `m=0..8`. This independently confirms the exact actual first-order `d_C=6` multiplicity `889` (ambient `1373` is not actual; lower bound `14` is superseded).
  7. **PROVED (first-order decision).** Actual `Hom_{B4}(S_1,V_6)=889>0`: B4/parity/dictionary identities do not kill `m=1,w=6,d_C=6`. Removing `d_C=6` alone is power-neutral (`sigma_fixed=max(1,kappa)-theta` remains, because `m=1` even `d>=8` channels exist explicitly and `m=0,d=7` contributes `kappa`); only removal of the whole `m=1` order lowers the exponent to `kappa-theta` (`kappa` with critical log at `kappa=0,theta=0`). Actual Wilson dynamical vanishing/subtraction remains **OPEN**.
- **Scope:** exact finite algebra, rational sums, finite B4 representation theory and connection-jet polynomial identities. No actual 4D SU(2) Wilson OPE coefficient vanishing, exact coincident subtraction, density floor, `(I2)`, `E`, Ward/F3, scalar/frame E1, Wightman reconstruction, or mass gap is proved or refuted; all remain **OPEN**.
- **Constants:** `sigma_m=max(7-w-theta,7-m-d+kappa-theta)`; critical iff `m+d=w+kappa`; tolerance `kappa+eta<=m+d-5+theta`; fixed `{0,4,5}`: `sigma_fixed(kappa,theta)=max(1,kappa)-theta`, tolerance `kappa<2+theta` (`kappa<2` at `theta=0`), `eta_max=min(1,2-max(1,kappa))`; `q_min(M,theta)=M-4+theta` (M even), `M-3+theta` (M odd); `dim V_6=500`, `dim Hom(S_1,V_6)=889`, `Hom(S_1,V4)=40`, `Hom(S_1,L2)=11`, `Hom(S_1,1)=3`, `Hom(S_1,V5)=0`, `Hom(R4 x V4,V5)=53`, `A4=3`, `C6=6`, `B=6` on the explicit constant curvature `F01=(1,0,0), F12=(0,1,0), F02=(0,0,-1)`.
- **Files:** `REPORT.md`, `checks.py`, `checks.log` (`TOTAL PASS=108 FAIL=0`), `v6_trace.c`, `v6_trace` (compiled helper), `v6_char.txt`, `v6_char_1e9.txt`, `v6_rank.log` (rank 500 at primes `1000003` and `1000000007`), `analyze_v6.py`, `analyze_v6_full.py`.
- **One-line public summary:** The theta-damped channel theorem is made Taylor-order exact, yielding the correct full-source minimal-subtraction table and `kappa<2` tolerance, while an independent connection-jet/B4-trace computation certifies the actual weight-6 dictionary `dim V_6=500` and first-order channel multiplicity `889`.
- **Opening exploited:** exact channel-sum theorem and seed missing-Taylor-order margin; unresolved theta-damped full-source minimal-subtraction table and exact actual `V_6`/first-order channel count.
- **Ledger item moved:** channel/subtraction theorem `sigma(w,d;kappa,theta)` with full-source minimal subtraction and first-order `d_C=6` decision moved from `sigma=1+kappa, kappa<1` and an `m=0`-only theta frontier to exact `sigma_m`, full-source minimal-subtraction classification, `sigma_fixed=max(1,kappa)`/`kappa<2`, and exact `Hom_{B4}(S_1,V_6)=889`; actual-Wilson inputs stay `OPEN`.

---

## 1. Opening exploited -> result -> ledger change

The seed channel theorem computed the `m=0` Taylor order and reported `sigma(w,d;kappa,theta)=max(7-w-theta,7-d+kappa-theta)`. Applying it to the full Ward source (which retains orders `m=0,1,2`, with weights `w=7,6,7` and parity `w==m+1 mod 2`, and contains first-order `d_C=6` maps) produced the inherited full-source margin `sigma=1+kappa`, threshold `kappa<1`. An intermediate theta>0 minimal-subtraction table was also computed only for the `m=0,w=7` residual. We re-derive the channel sum with `m` and `theta`, prove exact tolerance and full-source minimal-subtraction classifications, and independently compute the actual weight-6 dictionary by evaluating gauge-invariant weight-6 polynomials on generic connection 3-jets and taking the B4 trace on the resulting 500-dimensional function space.

**Result -> ledger change.** The `m=0` margin is replaced by the exact order-aware theorem and full-source frontier above; the order-zero theta table is corrected for the full source by three explicit counterexamples. The actual dictionary is computed independently as `dim V_6=500` with `Hom_{B4}(S_1,V_6)=889`, deciding the first-order `d_C=6` B4/dictionary question positively; no B4 symmetry or letter identity kills the channel. Only the dynamical Wilson coefficient and exact coincident subtraction remain `OPEN`.

## 2. Exact Taylor-order and theta-damped channel sum

Let `L>=2`, `N>=1`, `a=L^{-N}`, `s_j=a L^j=L^{-(N-j)}` for `j=0,...,N-1`. For a channel of Taylor order `m`, residual weighted order `w`, dictionary dimension `d`, weight floor `w_j >= c s_j^kappa` (inverse loss `s_j^{-kappa}`), channel damping `a^theta` and log power `P`, the normalized raw term is

```
Raw_m(w,d;kappa,theta,P)(a)
  = C_d a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa} (1 + log(1/s_j))^P.
```

The `L^m` comes from Smith's Taylor factor `L^{m(j+1-N)}=(L s_j)^m`; `a^{w-7+theta}` is the Ward-prefactor normalization `beta_N a^2 * a^theta` times the residual weighted order `a^{w-7}`.

**Theorem 1 (`PROVED`).** Put `p := m+d-w-kappa`. For `P=0`, the exact finite sum is

```
S_p(a) = sum_{j=0}^{N-1} s_j^p = (1-a^p)/(L^p-1)  (p != 0),      S_0(a) = N.
```

Consequently:

- `p>0`: `S_p -> 1/(L^p-1)`, so `Raw_m = Theta(a^{w-7+theta})`, exponent `7-w-theta`;
- `p<0`: `S_p ~ a^p/(1-L^p)`, so `Raw_m = Theta(a^{m+d-7+kappa-theta})`, exponent `7-m-d+kappa-theta`;
- `p=0`: `S_0=N=log(1/a)/log L`, a critical logarithm, and the two exponents coincide.

Hence the exact power exponent is

```
sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta),
```

with a critical logarithm iff `m+d=w+kappa` (independent of `theta`). This is sharp for each single channel: the closed-form sum has the stated leading coefficient. For `m=0` it reduces to `sigma(w,d;kappa,theta)=max(7-w-theta,7-d+kappa-theta)`.

**First-order counterexample to the `m=0` formula.** Take `m=1,w=6,d=6,kappa=3/2,theta=0,L=16`. Then `p=1+6-6-3/2=-1/2` and

```
Raw_1 = a^{-1} 16 sum_{j=0}^{N-1} s_j^{-1/2}
      = (64/3)(a^{-3/2} - a^{-1}),
```

so `a^{3/2} Raw_1 = (64/3)(1-a^{1/2}) -> 64/3` while `a^{5/2} Raw_1 = a*(64/3)(1-a^{1/2}) -> 0`. The true exponent is `3/2`; the old `m=0` formula would give `max(1, 7-6+3/2)=5/2`. Exact rational evaluation for `N=2,4,8` is checked in `checks.py` (`raw.scaling.new_exact`, `raw.scaling.old_vanishes`).

## 3. Sharp per-step `(IB_eta)` tolerance and fixed-subtraction margin

Smith's producer bound `||I_j||_j <= C q_j beta_N a s_j^{-2}||chi||_infty` and the `(IB_eta)` right side `C_{pi,eta}||chi||_{C^3} L^{(1+eta)(j-N)}||I_j||_j/||chi||_infty` reduce to per-step right side `C' q_j beta_N a s_j^{eta-1}`. The ratio of the floored damped channel bound is therefore

```
Q_j^{(m,w,d)} = L^m a^{w-6+theta} s_j^{m+d-w+1-kappa-eta} (log)^P
              = L^m a^A L^{j r},
```

where `A := m+d-5+theta-kappa-eta` and `r := A-(w-6+theta)`.

**Theorem 2 (`PROVED`).** For `w>=6`, `theta>=0` and `q_j>=1`, `sup_{a,j} Q_j < infinity` iff `A>=0`, i.e.

```
kappa + eta <= m + d - 5 + theta.
```

Proof: if `A<0`, the `j=0` term equals `L^m a^A -> infinity`. If `A>=0`, then at `j=0` the term is `L^m a^A <= L^m`; at `j=N-1` it equals `L^{m-r} a^{w-6+theta} <= L^{m-r}` (or directly `max_j Q_j <= L^{m-r}`), while the middle terms are bounded by the endpoint in `s_j^r` since `s_j` is monotone. At `A=0`, extra log powers are bounded iff the net log power is `<=0`. Since Smith requires `eta in (0,1)`, an `eta>0` exists iff `kappa < m+d-5+theta`.

**Parity-truncated Ward source.** Central inversion gives `w == m+1 (mod 2)` and `d == m+1 (mod 2)` for nonzero B4-equivariant maps. Smith retains `m=0,1,2`, with minimal weights above the low-degree `<=5` projection: `m=0 -> w=7` (odd `d`), `m=1 -> w=6` (even `d`), `m=2 -> w=7` (odd `d`). Order-zero selection gives `Hom(R4 x V4,V_d)=0` for `d=0,4,6` and `53` for `d=5`; first order has `Hom(S1,V0)=3`, `Hom(S1,V4)=40`, `Hom(S1,V5)=0`, `Hom(S1,V6)=889`, and explicit nonzero even-weight scalar channels at every even `d>=6` (`A4` and `C6` products below).

After exact subtraction of `{0,4,5}`, the retained worst channels are `(m=0,w=7,d>=7)`, `(m=1,w=6,d>=6)`, `(m=2,w=7,d>=7)`. Taking the maximum of `sigma_m` over them gives

```
sigma_fixed(kappa,theta) = max(1,kappa) - theta.
```

More explicitly: `m=0` gives `max(-theta,kappa-theta)=kappa-theta`; `m=1` at `d=6` gives `max(1-theta,kappa-theta)=max(1,kappa)-theta`; all other retained channels have second term at most `kappa-theta` and first term at most `1-theta`, so the maximum is exactly `max(1,kappa)-theta`. At `theta=0`: `sigma_fixed(kappa)=max(1,kappa)`, so `sigma_fixed<2` iff `kappa<2`. The exact per-step window combines `kappa+eta<=2+theta` (worst channels `(m=1,d=6)` and `(m=0,d=7)`) with Smith's `eta<1`:

```
eta_max(kappa,theta=0) = min(1, 2-max(1,kappa)),
```

giving `(0,1)` for `0<=kappa<=1` and `(0,2-kappa]`/`(0,2-kappa)` for `1<kappa<2` according as the net log power is `<=0` or `>0`. Thus `kappa<1` is only a sufficient subrange; the inherited full-source threshold is corrected to `kappa<2` (at `theta=0`).

## 4. Full-source theta-damped minimal subtraction

The low dictionary channels `d in {0,4,5}` have the following actual source components (central parity and exact B4 `Hom` values):

| channel | existing `(m,w)` | `sigma_m(kappa,theta)` | individual pass `sigma<2` | per-step pass (some `eta>0`) |
|---:|---|---|---|---|
| `d=0` | `(1,6)` | `6+kappa-theta` | `theta > 4+kappa` | `theta > 4+kappa` |
| `d=4` | `(1,6)` | `2+kappa-theta` | `theta > kappa` | `theta > kappa` |
| `d=5` | `(0,7)` (and `(2,7)`: `kappa-theta`) | `2+kappa-theta` | `theta > kappa` | `theta > kappa` |

`m=0` at `d=0,4,6` vanishes by B4 selection; `m=1,d=5` vanishes by parity; `m=2,d=4` vanishes by parity. Removing a dimension removes every order at that dimension.

**Theorem 3 (`PROVED`).** For the full parity-truncated source (`m=0,1,2`), let `S` be the set of low dimensions removed. A set `S subset {0,4,5}` passes all retained channels (`sigma<2` and positive `(IB_eta)` window) iff it contains the required failing channels above and additionally the retained first-order `d=6` channel passes, i.e. `kappa < 2+theta`. The unique inclusion-minimal passing subsets are:

| regime (`kappa,theta >= 0`) | full `D={0} U {d>=4}` | connected `D_conn={d>=4}` |
|---|---|---|
| `theta > 4+kappa` | `empty` | `empty` (since `theta>kappa`) |
| `kappa < theta <= 4+kappa` | `{0}` | `empty` |
| `theta <= kappa` and `kappa < theta+2` | `{0,4,5}` | `{4,5}` |
| `kappa >= theta+2` | none within `{0,4,5}` | none within `{4,5}` |

If connectedness kills `d=0`, the connected table simplifies to `empty` for `theta>kappa`, `{4,5}` for `theta<=kappa<theta+2`, and impossible for `kappa>=theta+2`. At `theta=0` this is the familiar unique inclusion-minimal set `{0,4,5}` (or `{4,5}` connected) for `kappa<2`, with subtraction space dimension `142` (`141` connected).

**Proof.** `sigma<2` for each low channel and existence of `eta>0` both reduce to the individual inequalities in the table (the `(IB_eta)` condition is `kappa<m+d-5+theta`, identical to `sigma_m<2` for these channels). After removing the failing low channels, the retained witness `(m=1,w=6,d=6)` has `sigma=max(1,kappa)-theta`, so `sigma<2` iff `kappa<2+theta` (and for `theta>kappa`, low channels `d=4,5` already pass and `d=6` passes automatically). The table follows. `q.e.d.`

**Erratum (theta>0 `m=0` table applied to full source).** The earlier dictionary-aware table was computed for the `m=0,w=7` residual and reads `empty` for `theta>5+kappa`, `{0}` for `1+kappa<theta<=5+kappa`, `{0,4}` for `kappa<theta<=1+kappa`, `{0,4,5}` for `kappa-1<theta<=kappa`, and larger sets below. That table is correct for the `m=0` residual but not for the full `m=0,1,2` parity-truncated source. Explicit counterexamples verified by exact enumeration in `checks.py` (`erratum.theta_table`, full grid `minimal_table.full_source_grid`, 714 cases):

- `(kappa,theta)=(0,1/2)`: full source `{0}`; `m=0` table would say `{0,4}` (first-order `d=4` has exponent `2+0-1/2=3/2<2`, so `d=4` need not be subtracted).
- `(kappa,theta)=(0,9/2)`: full source `empty`; `m=0` table would say `{0}` (first-order `d=0` has exponent `6-9/2=3/2<2`).
- `(kappa,theta)=(1,0)`: full source `{0,4,5}`; `m=0` table would say `{0,4,5,6}` (the order-zero `d=6` channel is B4-forbidden, and first-order `d=6` has exponent `max(1,1)=1<2`).

**Adaptive frontier.** Subtracting all channels `d<=M` (`M>=5`), the smallest retained per-step tolerance `T=m+d-5+theta` is attained by `(m=1,d=M+1)`/`(m=0,d=M+2)` if `M` is odd and by `(m=0,d=M+1)` if `M` is even:

```
q_min(M,theta) = M-4+theta  (M even),      M-3+theta  (M odd).
```

The full source passes iff `kappa < q_min(M,theta)`. This is sharp on the retained witnesses; exact grid verification is in `checks.py` (`adaptive.q_min(M,theta)`). While the first-order Taylor order is present, its `1-theta` term keeps the raw baseline at least `1-theta` (`1` at `theta=0`) for every finite `M`.

## 5. First-order `d_C=6` decision and independent exact `V_6` certificate

### 5.1 Connection 3-jet model

Put `A_mu(0)=0` by a gauge choice. The connection 3-jet at `0` is:

- `a1_{alpha mu}^a = d_alpha A_mu^a(0)` (48 coordinates);
- `a2_{alpha beta mu}^a = d_alpha d_beta A_mu^a(0)`, symmetric in `alpha,beta` (120 coordinates);
- `a3_{alpha beta gamma mu}^a`, symmetric in `alpha,beta,gamma` (240 coordinates).

In this gauge the covariant jet data at `0` are polynomial in `(a1,a2,a3)`:

```
F_{mu nu}       = a1_{mu nu} - a1_{nu mu}                         (linear a1)
DF_{alpha mu nu}= a2_{alpha mu nu} - a2_{alpha nu mu}             (linear a2)
D^2F = (a3_{beta alpha mu nu}-a3_{beta alpha nu mu})
       + [a1_{alpha mu},a1_{beta nu}] + [a1_{beta mu},a1_{alpha nu}]
       + [a1_{beta alpha}, F_{mu nu}]                             (linear a3 + quadratic a1)
```

where `[u,v]` is the su(2) cross product. Any weight-6 gauge-invariant local polynomial at `0` is a linear combination of products of three letters: `F^3` (weights `2+2+2`), `F · D^2F` (`2+4`), and `DF · DF` (`3+3`). We evaluate the full coordinate spanning list:

- `20` triple-F contractions `epsilon_{abc} F_A^a F_B^b F_C^c` for `A<B<C in 6` planes;
- `576` contractions `F_A · D^2F_{beta alpha B}` (`6*4*4*6`);
- `300` symmetric contractions `DF_A · DF_B` (`24*25/2`),

total `896` gauge-invariant coordinate polynomial expressions. The evaluation rank is invariant under this spanning choice.

### 5.2 Exact dimension `dim V_6=500`

Upper bound by jet degree:

1. `a1^3` sector: gauge transformations preserving `A(0)=0` shift the symmetric part of `a1` by `d_alpha d_mu epsilon(0)`, so gauge-invariant functions of `a1` depend only on `F`. The only cubic gauge invariant in three su(2) adjoints is `epsilon_{abc}` (antisymmetric), forcing three distinct 2-form slots; dimension `dim Lambda^3(Lambda^2 R^4)=C(6,3)=20`.
2. `a1 a3` sector: the coefficient of `a3` in `D^2F` is the map `T: Sym^3 R^4 (x) R^4 -> R^4 (x) R^4 (x) Lambda^2 R^4`, `C_{beta alpha mu,nu} |-> C_{beta alpha mu,nu}-C_{beta alpha nu,mu}`. Its kernel is the fully symmetric `Sym^4 R^4` (dimension `C(7,4)=35`), so its image `J4 = S_(3,1) R^4` has dimension `80-35=45`. Pairing with `F in Lambda^2 R^4 (x) su(2)` through the unique su(2) metric gives `L^2 (x) J4`, dimension `6*45=270`. The quadratic-`a1` lower part of `F · D^2F` lies in the `a1^3` sector.
3. `a2^2` sector: `DF` spans `L3 (x) su(2)` with `L3 = ker(Bianchi: R^4 (x) Lambda^2 R^4 -> Lambda^3 R^4)`, `dim L3=24-4=20`. Symmetric gauge-invariant quadratic forms on `L3` have dimension `dim Sym^2(L3)=C(21,2)=210`.

These multidegrees are disjoint as polynomial functions on `(a1,a2,a3)`, so `dim V_6 <= 20+270+210=500`.

Lower bound: evaluate the 896 expressions at 560 deterministic pseudo-random jets over each prime field `F_1000003` and `F_1000000007` (seed fixed in `v6_trace.c`). Exact modular Gaussian elimination gives rank `500` for both primes (`v6_rank.log`). A nonzero `500 x 500` minor modulo `p` is a nonzero integer determinant for the lifted integer samples, hence rank `>=500` over Q. Therefore `dim V_6=500` exactly over Q. This is an exact finite certificate, not a probabilistic rank claim: the displayed finite-field elimination witnesses a nonzero minor.

### 5.3 Exact B4 character and `Hom` multiplicities

B4 acts on connection jets by signed coordinate permutations and the vector index: for `g=(p,s)`, `A'_mu(x)=s_mu A_{p[mu]}(M^{-1}x)`, hence
`der'_{k}[alpha_1..alpha_k,mu,a] = s_mu (prod_i s_{alpha_i}) der_k[p(alpha_1)..p(alpha_k), p(mu), a]`.
The evaluation map from `V_6` into functions on the 560 samples is a B4-equivariant isomorphism onto a 500-dimensional function space. For each `g`, the action on this function space was computed as `B^{-1} X_g`, where `B` is an invertible `500 x 500` evaluation minor and `X_g` is the value matrix at the transformed pivot samples `g^{-1}s_j`; all arithmetic is over the finite field. The resulting trace modulo `p` matched for both primes; since `|chi(g)|<=500 < p/2`, the signed residues give exact integer characters. Verification: `chi(e)=500`, `chi(-I)=500` (weight 6 is parity-even), class function checked on B4 generators, and histogram `{500:2, 20:42, 12:32, 8:24, 2:64, 0:208, -20:12}`.

For `S_m = Sym^m R^4 (x) R^4 (x) V4` (`V4=Sym^2(Lambda^2 R^4)`, `dim V4=21`) and `M=V_6`,
`dim Hom_{B4}(S_m,M) = (1/384) sum_{g in B4} chi_{S_m}(g) chi_M(g)` with `chi_{S_m}=h_m p_1 chi_{V4}`, where `h_m` are complete symmetric characters computed by Newton's recurrence from `p_k(g)=tr(g^k)`. Exact results:

| quantity | value |
|---|---:|
| `dim V_6` | `500` |
| `Hom_{B4}(1,V_6)` | `6` |
| `Hom_{B4}(R^4,V_6)` | `0` |
| `Hom_{B4}(R^4 (x) V4,V_6)` (order-zero `d=6`) | `0` |
| `Hom_{B4}(S_1,V_6)` (`m=1, w=6, d_C=6`) | **`889`** |
| `Hom_{B4}(S_m,V_6)`, `m=0..8` | `(0,889,0,4413,0,12326,0,26374,0)` |
| `Hom_{B4}(S_1,1)` / `Hom_{B4}(S_1,Lambda^2)` / `Hom_{B4}(S_1,V4)` / `Hom_{B4}(S_1,V5)` | `3` / `11` / `40` / `0` |
| `Hom_{B4}(R^4 (x) V4,V5)` | `53` |

Thus the actual first-order channel space is nonzero with multiplicity `889`; ambient `1373` and reduced-ambient `1048` are not actual multiplicities. This independently reproduces the exact quotient count obtained in the companion algebraic quotient calculation, and supersedes both the lower bound `14` and the stale upper bound `1373`.

### 5.4 First-order decision and even-weight tower

Because `Hom_{B4}(S_1,V_6)=889>0`, B4 representation theory and all weight-6 letter identities allow the `m=1,w=6,d_C=6` channel. However removing this channel alone is power-neutral: first-order channels exist at every even `d>=6`. On the explicit integer constant curvature `F01=(1,0,0)`, `F12=(0,1,0)`, `F02=(0,0,-1)`, exact vector algebra gives

```
A4 = sum_{mu<nu} <F_{mu nu},F_{mu nu}> = 3,
B  = sum_{mu,nu,rho} <F_{mu nu} x F_{nu rho},F_{rho mu}> = 6,
C  = sum_{i,j,k} <F_{ij} x F_{jk},F_{ki}> = 6,
```

all nonzero. Hence `C_6^a A_4^b` is a nonzero B4-invariant scalar word of every even weight `d=6a+4b>=6`, and composing `Hom_{B4}(S_1,1)=3` with its inclusion gives `dim Hom(S_1,V_d)>=3` for every even `d>=6`. Removing `d_C=6` leaves first-order `d>=8` supplying the `1-theta` baseline and `m=0,d=7` supplying `kappa-theta`, so `sigma_fixed(kappa,theta)=max(1,kappa)-theta` is unchanged. Only cancelling the entire `m=1` Taylor order lowers the exponent to `kappa-theta` (`kappa` at `theta=0`, with critical logarithm at `kappa=0`). Whether the actual Wilson OPE coefficient vanishes or can be subtracted is a dynamical question and remains **OPEN**.

## 6. Scope, labels, and remaining open items

- **PROVED:** Theorems 1-3 (exact channel sums, order-aware `sigma_m`, per-step tolerance, full-source minimal-subtraction table, adaptive `q_min`); exact actual `V_6` dimension `500`, B4 character, Hom table, `Hom(S1,V6)=889`, order-zero `Hom(R4 x V4,V6)=0`; explicit scalar even-weight tower values.
- **ERRATUM:** old `sigma=max(7-w-theta,7-d+kappa-theta)` applied to `m=1` channels overstates by one power; inherited full-source `sigma=1+kappa`, `kappa<1` is replaced by `sigma_fixed=max(1,kappa)` (`theta=0`) and `kappa<2`; the `m=0` theta>0 minimal-subtraction table does not apply to the full `m=0,1,2` source (three explicit counterexamples); ambient `1373`, reduced ambient `1048`, and lower bound `14` are not the actual multiplicity.
- **OPEN:** actual 4D SU(2) Wilson OPE coefficients (including dynamical vanishing/subtraction of the `m=1,d_C=6` and all `d_C<=5` channels), exact coincident subtraction map, weighted/operator-representative density floor with finite `kappa`, `(I1)`, `(I2)`, `E`/Hypothesis 10.16, Ward/F3, scalar/frame E1, Wightman reconstruction, mass gap, and the Clay problem. No finite-dimensional, finite-group, finite-volume, or conditional result here discharges an actual-Wilson analytic input.

## 7. Reproducibility and credits

Files in the working directory:

- `v6_trace.c`: exact modular connection-jet evaluation, Gaussian rank, B4 character computation via sample-transformed evaluation. Build and run:
  `cc -O2 v6_trace.c -o v6_trace`
  `./v6_trace 1000003 560 v6_char.txt > v6_rank.log 2>&1`
  `./v6_trace 1000000007 560 v6_char_1e9.txt >> v6_rank.log 2>&1`
- `checks.py`: pure Python 3 standard library, deterministic; reads `v6_char.txt` and `v6_char_1e9.txt`. Run `python3 checks.py > checks.log`. Output: **TOTAL PASS=108 FAIL=0**, covering: V6 character integrity/two-prime equality/class function; all B4 Hom values; structural `20+270+210=500`; exact channel sum closed form on 25,272 rational cases; critical log; first-order raw identity on `(L,N)=(2,3,5,7)x(1,2,3,5)`; old-formula scaling counterexample; per-step tolerance iff criterion on 11,340 exact rational cases; fixed margin/window and power-neutrality; full-source minimal-subtraction table on 714 `(kappa,theta,connected)` grid points; three theta-table erratum witnesses; adaptive `q_min` grid; explicit scalar tower values `A4=3`, `C6=6`, `B=6`.
- `v6_rank.log`: both primes report `rank=500`, `done chars=384`.
- `analyze_v6.py`, `analyze_v6_full.py`: character inspection / Hom-table reproduction.

Credits: dictionary definitions and Taylor-order parity conventions follow Smith's manuscript (Zenodo `24094979`, CC-BY-4.0), used as mathematical source only; no unlicensed material copied. Internal credits: prior seed channel-sum and parity analysis, explicit scalar `C6`/`A4` witnesses, and the contemporary exact quotient computation of `V6`; all proofs and computations above are self-contained.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
