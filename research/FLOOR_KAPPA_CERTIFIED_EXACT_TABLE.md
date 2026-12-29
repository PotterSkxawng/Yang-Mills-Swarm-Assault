# Certified Exact Channel Table for the OPE Density-Floor Staircase

**Theme:** principal · Exact rational computation, finite enumeration, and representation-theoretic certification

## 1. Result summary

Two formulas for the Taylor-order channel exponent were in circulation in the density-floor branch of the OPE/reconstruction chain:

- the Taylor-order-dropped exponent `σ_old(w,d;κ,θ)=max(7−w−θ, 7−d+κ−θ)`, which gives `σ=1+κ` and a `κ<1` threshold with a unit-step subtraction staircase; and
- the order-aware exponent `σ_m(w,d;κ,θ)=max(7−w−θ, 7−m−d+κ−θ)`, where `m` is the Taylor order.

An independent pure-standard-library exact-rational testbed certifies the order-aware map and all of its consequences, with deterministic checks, corruption controls and SHA-256 pinned inputs:

1. **Exact raw identities (`PROVED`, exact rational arithmetic).** With `L=q⁴` (`q=2` gives `L=16`, `q=3` gives `L=81`), `a=L^{−N}`, `s_j=a L^j`, the raw factor
   ```
   R_m = a^{w−7+θ} L^m Σ_{j=0}^{N−1} s_j^{m+d−w−κ},   p = m+d−w−κ
   ```
   satisfies, exactly:
   - `p>0`: `R_m a^{σ_m} = L^m (1−a^p)/(L^p−1)`, `σ_m = 7−w−θ`;
   - `p=0`: `R_m a^{σ_m} = L^m N` (critical log), `σ_m = 7−w−θ`;
   - `p<0`: `R_m a^{σ_m} = L^m (1−a^{−p})/(1−L^p)`, `σ_m = 7−m−d+κ−θ`.

   Certified on `(m,w) ∈ {(0,7),(1,6),(2,7)}`, `d=5..13`, `κ ∈ {0,1/4,…,3}`, `θ ∈ {0,1/4,…,1}`, `N=1..5`, `q ∈ {2,3}`: **17,550 exact cases, 0 failures**.

2. **Origin of the conflicting staircase (`ERRATUM`, exact identity).** The `m`-dropped raw factor `a^{w−7+θ} Σ_j s_j^{d−w−κ}` is exactly governed by `σ_old=max(7−w−θ, 7−d+κ−θ)` (11,700 exact cases). Thus the `κ<1` staircase is the exact answer for an `m=0`-only channel model, not for the order-aware Taylor channel map; the missing Taylor order `m` is the sole source of the conflict.

3. **Fixed `{0,4,5}` subtraction (`PROVED`, exact).** Over all allowed channels for the full Ward source `m=0,1,2` - `m=0,w=7`: odd `d≥5`; `m=1,w=6`: `d ∈ {0,4}` and even `d≥6`; `m=2,w=7`: odd `d≥5` - removing `{0,4,5}` retains 42 channels (`d≤33`; all `d≥34` have `σ_m≤1<2`, an exact cutoff). Their maximum exponent is
   ```
   σ_fixed(κ) = max(1, κ),        σ_fixed(κ) < 2  ⇔  κ < 2.
   ```
   Hence `κ<1` is only sufficient; the exact threshold is `κ<2`. Contributors: `m=0,d=7 → max(0,κ)`, `m=1,d=6 → max(1,κ)`, `m=2,d=7 → max(0,κ−2)`.

4. **Exact witnesses at `κ=3/2, 1, 2` (`PROVED`, exact rationals).** For `m=1,w=6,d=6`:
   - `κ=3/2` (`p=−1/2`): `R_1 = 64^N (64/3)(1−4^{−N})`, so `a^{3/2}R_1 ∈ [16, 64/3)` and `σ_1=3/2<2`. The stale exponent `5/2` is refuted: `a^{5/2}R_1 = a(a^{3/2}R_1) ≤ 1`, with equality only at `N=1`, and `<1/1000` for `N≥5` (tends to 0).
   - `κ=1` (`p=0`): `R_1 = 16^{N+1}N`; `aR_1 = 16N` (critical log, `σ_1=1`), `a²R_1 = 16^{1−N}N ≤ 1`, equality only at `N=1` (`1/8` at `N=2`, `<1/1000` for `N≥5`), so `a² raw → 0` refutes the stale `σ=2` boundary claim.
   - `κ=2` (`p=−1`): `R_1 = a^{−2}(256/15)(1−16^{−N})`, `a²R_1 = (256/15)(1−16^{−N}) ∈ [16, 256/15)`, so `σ_1=2` exactly (no margin).

5. **Per-step `(IB_η)` criterion (`PROVED`, exact).** `Q_j = L^m a^{w−6} s_j^{m+d−w+1−κ−η}` has a closed-form maximum; it is uniformly bounded in `N` **iff `κ+η ≤ m+d−5`** (thresholds `2,4,2,1,3` for `(1,6,6),(1,6,8),(0,7,7),(0,7,6),(2,7,7)`), certified on 20,280 exact cases. At `κ=3/2, η=1/4`: `Q_j=16 s_j^{1/4}`, `max_j Q_j=8` (`q=2`) / `27` (`q=3`) for every `N`; `κ+η=7/4 ≤ 2` passes while the stale criterion `≤1` rejects.

6. **`H_VANISH_D6` is power-neutral (`PROVED`).** Removing the first-order `d_C=6` channel alone changes neither `σ_max(1,κ)` nor the threshold `κ<2`: `m=0,d=7` still attains `κ` (at `κ=3/2` the maximum stays `3/2`; at `κ=2` it stays `2`). Removing all of `m=1` gives `σ=κ` but still `κ<2`; removing both `d=6` and `d=7` gives `max(1,κ−2)` with ceiling `κ<4` (at `κ=2` only the double removal gives `1`). The claimed ceiling shift from `H_VANISH_D6` is an `m`-dropped artifact.

7. **Corrected width-2 staircase and exhaustive enumeration (`PROVED`, finite).** Removing the prefix `{0,4,…,M}` through `M` gives `q_min(M)=M−4` (`M` even), `M−3` (`M` odd), `σ_M(κ)=max(1,κ−q_min(M)+2)` for `M=5..21`, `κ=0..12`. For `κ ∈ [2j,2j+2)` the unique inclusion-minimal removal set is `{0,4,…,5+2j}`, with `σ=max(1,κ−2j)<2` and ceiling `κ<2j+2`; at `κ=2j+2` the old prefix gives `2` and the next prefix gives `1`. Exhaustive enumeration of all `2⁹` subsets of `{0,4,5,6,7,8,9,10,11}` on 19 quarter-grid values `κ ∈ [0,9/2]` confirms uniqueness (a restriction lemma certifies channels with `d≥12` have `σ≤1<2`). The stale unit-step rule matches on even windows and over-removes on odd windows (e.g. `κ∈[1,2)` needs only `{0,4,5}`, not through `6`).

8. **Nonzero first-order `d_C=6` multiplicity (`PROVED`, finite exact representation theory).** From a literal 384-element `B_4` signed-permutation construction:
   - `dim V_6 = 500 = 20+270+210` with `V_6 = Λ³(L²) ⊕ (L²⊗J_4) ⊕ Sym²(DF)`, `J_4=S_(3,1)R⁴`, `dim J_4=45`;
   - `Hom_{B_4}(Sym^m R⁴ ⊗ R⁴ ⊗ V_4, V_6) = (0, 889, 0, 4413, 0, 12326, 0)` for `m=0..6`, with `m=1` split `36+473+380=889 ≠ 0`;
   - ambient over-space `V_{6,big}` (`dim 780`) gives `1373`; bosonic quotient (`dim 590`) gives `1048`; kernel `484=159+325`;
   - order-zero `Hom_{B_4}(R⁴⊗V_4,V_6)=0`, `Hom_{B_4}(R⁴⊗V_4,V_5)=53`;
   - the 16 differentiated-Bianchi relations in `Sym²R⁴⊗L²` (dim 60) have exact rational rank `15`, span a `B_4`-invariant subspace, and the quotient trace equals the `J_4` character at all 384 elements.

9. **Corruption controls and pinned inputs (`PROVED`, deterministic).** Thirteen negative controls pass: wrong exponents (`σ_old=5/2`, `σ±1`, `σ+1/4`, dropped `+m`) are rejected by the exact identity; dropping a `B_4` element or mutating a character breaks integrality; flipping one matrix sign changes the integrand (168000→144) and the average; substituting ambient `1373` or bosonic `1048` for actual `889` is detected; tampering a pinned file by one byte, tampering a manifest hash, tampering a source anchor, or removing a pinned entry are all detected. Eighteen seed artifacts match recorded SHA-256 pins (frozen opening ledger hash exact); sixteen source-anchor tokens are present.

**Scope (`OPEN` actual Wilson).** All results are exact finite/kinematic OPE floor channel algebra, exact rational identities, exhaustive finite enumeration, and finite exact `B_4` representation theory. No actual 4D SU(2) Wilson OPE, coincident subtraction, density floor, Ward/F3, Wightman reconstruction, mass gap, or Clay claim is proved or refuted. All actual-Wilson leaves remain open; the `κ<2` threshold is a sharp kinematical boundary of the conditional channel algebra.

## 2. Rational/interval witness table (`m=1,w=6,d=6`, `L=16`, exact fractions)

### `κ=3/2`: `R_1=64^N(64/3)(1−4^{−N})`, `σ=3/2<2` (stale `5/2`)

| `N` | `R_1` exact | `a^{3/2}R_1` | `a^{5/2}R_1` |
|---:|---|---|---|
| 1 | 1024 | 16 | 1 |
| 2 | 81920 | 20 | 5/64 |
| 3 | 5505024 | 21 | 21/4096 |
| 4 | 356515840 | 85/4 | 85/262144 |
| 5 | 22884122624 | 341/16 | 341/16777216 |
| 6 | 1465657589760 | 1365/64 | 1365/1073741824 |

### `κ=1`: `R_1=16^{N+1}N`, `σ=1` (critical log; stale `2`)

| `N` | `R_1` exact | `aR_1=16N` | `a²R_1=16^{1−N}N` |
|---:|---|---|---|
| 1 | 256 | 16 | 1 |
| 2 | 8192 | 32 | 1/8 |
| 3 | 196608 | 48 | 3/256 |
| 4 | 4194304 | 64 | 1/1024 |
| 5 | 83886080 | 80 | 5/65536 |

### `κ=2` boundary: `R_1=a^{−2}(256/15)(1−16^{−N})`, `σ=2` exactly

| `N` | `R_1` exact | `a²R_1` |
|---:|---|---|
| 1 | 4096 | 16 |
| 2 | 1114112 | 17 |
| 3 | 286261248 | 273/16 |
| 4 | 73299656704 | 4369/256 |
| 5 | 18764980551680 | 69905/4096 |

## 3. Corrected staircase and channel multiplicities

| `κ` window | minimal removed dims | connected variant | worst retained channels | `σ_worst` | ceiling |
|---|---|---|---|---|---|
| `[0,2)` | `{0,4,5}` | `{4,5}` | `m=0,d=7; m=1,d=6` | `max(1,κ)` | `κ<2` |
| `[2,4)` | `{0,4,5,6,7}` | `{4,5,6,7}` | `m=0,d=9; m=1,d=8` | `max(1,κ−2)` | `κ<4` |
| `[4,6)` | `{0,4,…,9}` | `{4,…,9}` | `m=0,d=11; m=1,d=10` | `max(1,κ−4)` | `κ<6` |
| `[6,8)` | `{0,4,…,11}` | `{4,…,11}` | `m=0,d=13; m=1,d=12` | `max(1,κ−6)` | `κ<8` |

`q_min(M)=M−4` (`M` even), `M−3` (`M` odd), `M≥5`; `σ_M(κ)=max(1,κ−q_min(M)+2)`.

| module | dim | `m=0` | `m=1` | `m=2` | `m=3` | `m=4` | `m=5` | `m=6` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `V_6` actual | 500 | 0 | **889** | 0 | 4413 | 0 | 12326 | 0 |
| `V_{6,big}` ambient | 780 | 0 | 1373 | 0 | 6841 | 0 | 19142 | 0 |
| `V_{6,bos}` bosonic | 590 | 0 | 1048 | 0 | 5202 | 0 | 14534 | 0 |

`m=1` actual split: `Λ³(L²) 36 + L²⊗J_4 473 + Sym²(DF) 380 = 889`. Kernel `1373−889=484=159+325`.

## 4. Verification

A pure Python 3 standard-library exact-`Fraction` certificate (`floor_kappa_cert.py`, output `checks.log`) passes **161 checks with 0 failures**; the pinned-input SHA-256 verifier (`pin_verify.py`, output `pin_verify.log`) passes **8 checks with 0 failures** including 18 file hashes, 16 anchor tokens, and 4 tamper/missing controls. Both are deterministic, self-contained, and reproducible from a clean copy.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
