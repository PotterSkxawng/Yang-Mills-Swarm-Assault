# Full-cluster exact K=238 Ritz certificate at trial width a=1: Omega_allow > 6.540734 and all-coupling obstruction for beta >= 4410551/50000000

## Integrator card

- **Claims / labels:** `PROVED` (certified exact rational computation, reduced constant-mode local-chart toron model): at Gaussian trial width `a=1`, `beta=1`, the full `K=238` `SO(3)`-invariant Ritz tower (`210` even degree-`<=4` monomials + `28` odd `det(V)` times degree-`<=2` monomials) has exact certified eigenvalue upper bounds with excited trace lower bound `B_lb(1)/delta_ub = 692.795271781...`, hence `Omega_allow(1) = log(B/delta) > 6.540734` strictly (exact rational Taylor certificate; the conservative cube-root ceiling `X=10001/10000` also certifies `Omega_allow(1) > 6.540`). `PROVED` (same reduced model): `(B°)` fails for every `beta >= 4410551/50000000 = 0.08821102` at `a=1`, `K=238` (exact certificate at `X = 224642739/100000000`, `X^3 >= 1/beta`, `B_lb(X)/delta_ub > 1`; ratio `1.000000043`), with an explicit exact certificate non-failure witness at `beta = 8821101/100000000 = 0.08821101` (ratio `0.999999597 < 1`). On the coarser `10^-6` grid the certified threshold is `beta >= 22053/250000 = 0.088212` (`X = 112321/50000`, ratio `1.000036670`), with witness `beta = 88211/1000000` (ratio `0.999997020 < 1`). `ERRATUM` (display-only, inherited): the inherited `K=210` block-level record count is `100` (`36+14+25+25`), not `101` and not `36+21+25+25`; multiplicity sum is `210`; no numerical value changes. `OPEN`: actual 4D SU(2) Wilson `(B0)`, `(B_tun)`, `E`, mass gap, Clay.
- **Scope:** All toron/Ritz inequalities are certified exact rational statements in the reduced constant-mode local-chart Hamiltonian only. They do not assert compact-quotient transfer below `0.21`, nonzero-mode/principal-holonomy control, or any actual 4D SU(2) Wilson theorem.
- **Constants:** `delta = exp(1/8192)-1` with `122077/10^9 < delta_lb <= delta <= delta_ub < 122078/10^9`; at `a=1`, `K=238`, `X=1`: excited trace `B_lb/delta_ub = 692.795271781` (even `680.711501`, odd `12.0837707`); `Omega_allow(238,1) > 6.540734` certified; practical lower bound `6.540734532`; at `X=10001/10000`: `692.389639618` (`log > 6.54`). Thresholds: `beta >= 4410551/50000000` (fine `10^-8` grid; witness `8821101/100000000`), `beta >= 22053/250000` (clean `10^-6` grid; witness `88211/1000000`). Inherited `a=6/5` comparison reproduced: `K=238` `684.827802` (even `671.583488`, odd `13.244314`), `Omega_allow > 6.528`, threshold `8839/100000`. `a=1`, `K=210` even: `680.711501` at `X=1` and `680.315562` at `X=10001/10000` (both reproduced).
- **Files:** `REPORT.md`; `certify_a1_k238.py` (pure Python 3 stdlib, deterministic, exact `Fraction`/integer arithmetic); `certify_a1_k238.log` (**58 PASS / 0 FAIL**, 185.1 s); `a1_k238_cert.json` (certificate summary, hashes, cluster brackets, threshold grids).
- **One-line public summary:** Exact rational certificates complete the `a=1` `K=238` toron Ritz spectrum, sharpen the added-potential allowance to `> 6.540734` and the all-coupling obstruction threshold to `beta >= 4410551/50000000 ≈ 0.08821102` in the reduced constant-mode model, and reconcile the `a=1` versus `a=6/5` trial-width constants.
- **Opening exploited:** The `a=1` full-cluster `K=238` Ritz certification (`210` even + `28` odd `O28`) remained open in the campaign ledger: a predecessor computation crashed with `TypeError` while formatting its certified threshold and produced only a preliminary log/JSON and no report. We independently rebuilt and verified the inherited `a=1` `K=210` exact inputs, built and exactly certified the `a=1` odd `O28` clusters, completed the full `a=1` `K=238` trace and all-coupling certification, repaired the threshold formatting bug, and reconciled `a=1` against the inherited `a=6/5` certification.
- **Ledger item moved:** C18-L2 (exploit the phase boundary and `K=210/238` Ritz towers toward a reduced-model actual-Wilson obstruction). The previously OPEN `a=1` `K=238` odd `O28` / full-cluster sub-item is now closed as `PROVED` certified computation with sharpened constants (`Omega_allow > 6.540734`, `beta >= 4410551/50000000`); the actual-Wilson obstruction remains `OPEN`.

---

## 1. Result at a glance

| certificate (reduced constant-mode model, `beta=1`) | `B_lb/delta_ub` at `X=1` | certified `Omega_allow(1)` | certified all-`beta` `(B°)`-failure threshold |
|---|---:|---:|---:|
| `K=210` even, `a=1` (inherited, independently re-verified) | `680.711501` | `> 6.5225` (inherited; `log >= 6.523...`) | `beta >= 883/10000 = 0.0883` |
| `K=238` full, `a=1` (**this report**) | **`692.795271781`** | **`> 6.540734`** | **`beta >= 4410551/50000000 = 0.08821102`** (`10^-6`-grid clean form `22053/250000`) |
| `K=238` full, `a=6/5` (inherited, cluster table re-certified for comparison) | `684.827802` | `> 6.528` | `beta >= 8839/100000 = 0.08839` |

All three are exact-rational certified inequalities in the reduced constant-mode local-chart model. The new `a=1` `K=238` certificate strictly sharpens both the `a=6/5` `K=238` constants and the `a=1` `K=210` even constants.

## 2. Exact computation and checks

### 2.1 Independent rebuild of `a=1` `K=210` inputs

- The inherited `SH210` exact integer moment matrices (`DS = 1073741824`, `DH = 4294967296`, basis size `210`) were rebuilt from scratch with the exact Wishart/Ritz engine at `p=q=2` (`a=1`); the rebuild equals the stored quadruple exactly (3.69 s). `S,H` are symmetric.
- The stored `S3` SO(2)-weight block decomposition `(triv, sign, s11, s22)` of dimensions `(51, 21, 69, 69)` was **rebuilt from scratch**: integer projectors `6P_triv`, `6P_sign`, `2 sum D_11(g^{-1})R_g`, `2 sum D_22(g^{-1})R_g`, the exact identity `s11+s22 = 6I - M_triv - M_sign` at every monomial, orbit reduction and `B^T S B`, `B^T H B` all match the stored block matrices entry-for-entry (0.5 s). All four `S` blocks are symmetric and positive definite by exact rational inertia. The union of block float spectra matches the inherited full `210` float spectrum to `3.45e-12`.
- All **`100` block-level records** of the inherited `cert210.json` (`DEN=10^7`; `triv: 36`, `sign: 14`, `s11: 25`, `s22: 25`; cumulative multiplicities `51, 21, 69, 69`, sum `210`) were verified by fresh exact `Fraction` congruence inertia: at every record `nn == cum` exactly and `nz == 0`, with strictly increasing endpoints, certifying every local eigenvalue upper bound. Time 74.6 s. The maximum gap between certified upper bounds and a fresh float block spectrum is `2.00e-7`.

**Inherited display erratum.** The inherited `K=210` report text states `36+21+25+25` local levels (`107`), and a preliminary log labels `101` rational levels; the actual certificate has `100` block-level records `36+14+25+25` (its `sign` block has `14` distinct levels and multiplicity `21`). The multiplicity sum, all certified bounds, and every numerical constant are unaffected. We use the verified `100`-record certificate.

### 2.2 Odd `O28` block at `a=1`

`E.basis_G(2)` gives `28` degree-`<=2` monomials in the six `G` entries. The odd `det(V)` block built at `p=q=1` equals the doubled `p=q=2` build; `S` is symmetric positive definite by exact inertia (28x28). Float cluster multiplicities are `[1, 5, 1, 9, 1, 5, 5, 1]`. Each cluster was exact-certified by rational pencil inertia at denominator `10^8`; for every cluster `[start, start+mult)` we have `nn(lo)=start`, `nn(hi)=start+mult`, `nz=0` at both endpoints, proving exactly `mult` eigenvalues inside `(lo,hi)`:

| cluster | range | mult | certified bracket `[lo, hi]` |
|---:|---|---:|---|
| 0 | `[0,1)` | 1 | `[175400413/25000000, 87700207/12500000]` |
| 1 | `[1,6)` | 5 | `[462483809/50000000, 462483811/50000000]` |
| 2 | `[6,7)` | 1 | `[123988149/12500000, 247976299/25000000]` |
| 3 | `[7,16)` | 9 | `[624999999/50000000, 625000001/50000000]` |
| 4 | `[16,17)` | 1 | `[1270975113/100000000, 1270975117/100000000]` |
| 5 | `[17,22)` | 5 | `[654349593/50000000, 130869919/10000000]` |
| 6 | `[22,27)` | 5 | `[388458297/25000000, 194229149/12500000]` |
| 7 | `[27,28)` | 1 | `[1835518033/100000000, 1835518037/100000000]` |

For comparison, the same engine at `a=6/5` exact-certifies odd clusters with ground `[698748587/100000000, 698748591/100000000]` and multiplicities `[1,5,1,9,1,5,5,1]`; its exact trace ratio is `13.244343` versus `13.244314` from the inherited rounded certificate table (difference `2.9e-5`, due only to wider `10^-6` brackets).

### 2.3 Exact trace bound and `Omega_allow(238,1) > 6.540734`

- `delta = exp(1/8192)-1` was bracketed by exact rational Taylor sum and tail: `delta_lb > 122077/10^9` and `delta_ub < 122078/10^9` (width `1.22e-36`); a 12-term refinement is included in the JSON.
- The merged `238` certified upper bounds have a unique global ground bound `3.2686687` (even sector, strictly below the odd lower endpoint `7.01601652...`). Dropping that single ground state leaves `237` excited upper bounds (`209` even + `28` odd).
- For each rational `y>0`, `exp(-y)` is lower-bounded by an exact integer fixed-point `L/Q` (`Q=10^40`): split `y=2^k z` with `z<=1`, take the odd 41-term alternating Taylor partial sum (a lower bound on `e^{-z}`), floor at `Q`, then square `k` times with floor at each squaring.
- At `X=1`: `B_lb = sum exp(-u_j) >= 692.795271781 * delta_ub` (exact rational inequality `B_lb > delta_ub e^T` verified for `T` up to `6.540734`; float lower bound for `log(B/delta)` is `6.540734532`). Hence `Omega_allow(238,1) > 6.540734` is `PROVED` by exact rational arithmetic.
- Exact decomposition: `B238 = B_even + B_odd` with `a=1` even value `680.711501` and odd value `12.0837707`. At the conservative cube-root ceiling `X=10001/10000`, the full ratio is `692.389639618` (`log=6.540148860`), still certifying `Omega > 6.540`; the even `K=210` ratio `680.315562104` exactly reproduces the inherited `680.315562` value.

### 2.4 All-coupling failure threshold at `a=1`, `K=238`

Exact scaling `H_cl(beta) = beta^{-1/3} H_cl(1)` gives `lambda_j(beta) = beta^{-1/3} lambda_j(1;a)`. For a rational candidate `beta_0`, let `X` be the minimal `a/grid` with `X^3 >= 1/beta_0` (exact integer binary search, no float trust). Then for every `beta >= beta_0`, `sum_{j>=2} exp(-lambda_j(beta)) >= B_lb(X)`. If `B_lb(X)/delta_ub > 1` exactly, `(B°)` fails for every `beta >= beta_0`.

Float bisection proposes the transition at `beta_c ~ 0.0882110188`. Exact rational certificates on two grids:

| grid | certified threshold `beta_0` | `X` | exact ratio `B_lb(X)/delta_ub` | witness just below (`beta_1`) | witness exact ratio (non-failure) |
|---|---|---|---:|---|---:|
| `10^-6` | **`22053/250000 = 0.088212`** | `112321/50000` | `1.000036670` | `88211/1000000` | `0.999997020` |
| `10^-8` | **`4410551/50000000 = 0.08821102`** | `224642739/100000000` | `1.000000043` | `8821101/100000000` | `0.999999597` |

Both thresholds are exact rational inequalities; the witnesses are explicit points where the exact certificate inequality fails (ratio `< 1` at the specified `X`), not claims that the true trace ratio is below `1`. The fine-grid threshold `0.08821102` is strictly sharper than the inherited `a=6/5` `K=238` threshold `8839/100000 = 0.08839` and the `a=1` `K=210` even threshold `883/10000 = 0.0883`.

### 2.5 Reconciliation of trial widths `a=1` versus `a=6/5`

Using the inherited certified `a=6/5` cluster table (multiplicity totals `210` even + `28` odd) and the same exact delta/exp engine reproduces `B238_lb/delta_ub = 684.827802336` (even `671.583488`, odd `13.244314`), matching the inherited `684.827802`, and `K=210` even `671.583488`, matching the inherited value. The `a=1` and `a=6/5` constants are different trial widths, not a contradiction:

| quantity (`K=238` unless noted) | `a=1` | `a=6/5` | difference (`a=1` minus `a=6/5`) |
|---|---:|---:|---:|
| even excited trace ratio | `680.711501` | `671.583488` | `+9.128013` |
| odd `O28` trace ratio | `12.083771` | `13.244314` | `-1.160543` |
| full trace ratio at `X=1` | `692.795272` | `684.827802` | `+7.967469` |
| certified `Omega_allow(1)` lower bound | `> 6.540734` | `> 6.528` | `+0.012734` |
| all-`beta` failure threshold | `0.08821102` (`10^-8` grid) | `0.08839` | `-0.00017898` |

The `a=1` odd spectrum is slightly higher (ground `7.01601654` versus `6.98748590`), lowering its odd trace by `1.160543`, but its even excited spectrum yields a higher even trace by `9.128013`, so the full `a=1` certificate dominates by `+7.967469` in ratio and moves the failure threshold down.

## 3. Corruption suite (all corrupted certificates REJECTED)

The script runs 15 explicit corruption/guard checks in addition to the positive verifications; all are rejected/detected and counted in the `58 PASS / 0 FAIL` total:

- swapped `delta` bracket endpoints rejected; `delta` bracket shifted by `+1e-9` rejected by the known `(122077/10^9, 122078/10^9)` bounds;
- `cert210` first `triv` level lowered by `10^-3` yields `nn=0 < 1` rejected; endpoint sanity `N(3.26)=0`, `N(3.28)=1`;
- dropped `cert210` level rejected (cumulative `50 != 51`); multiplicity `+1` rejected at first level (`cum=2`, `nn=1`); swapped adjacent levels rejected by endpoint ordering;
- odd cluster 0 upper endpoint lowered to its old lower endpoint rejected (`nn=0<1`); dropping one odd cluster rejected (`total=27 != 28`); raising odd cluster 0 lower endpoint to its old upper endpoint rejected (`nn=1 != 0`);
- `X` one grid step too small for the `10^-6`-grid threshold rejected by `X^3 >= 1/beta` (`X_bad^3=11.336037433 < 1/beta=11.336326123`), while `X=112321/50000` passes;
- trial-width interchange detected (ratios differ by `7.967469 > 7`); omitting the odd `O28` sector detected (ratio drops by `12.083771 > 12`).

## 4. Reproduction and scope

- Reproduce with pure Python 3 standard library: `python3 certify_a1_k238.py > certify_a1_k238.log 2>&1` (deterministic; 185.1 s; `a1_k238_cert.json` written in the same directory). All seed inputs are read-only; SHA-256 hashes of the exact inputs are recorded in `a1_k238_cert.json`.
- **Inherited bug repaired:** the predecessor script crashed in `minimal_X_for_beta` after assigning a stringified fraction to `best_beta` (`TypeError: unsupported operand type(s) for /: 'int' and 'str'`). Our script keeps `Fraction` objects throughout and uses exact integer binary search for `X`; it reproduces the predecessor's preliminary `22053/250000`-scale threshold and sharpens the odd brackets from width `5e-6` to `4e-8`, changing the full ratio from `692.795240993` to `692.795271781` (`log` from `6.540734488` to `6.540734532`).
- **Final label ledger.** `PROVED` (certified exact rational computation, reduced constant-mode local-chart toron model): `a=1` `K=238` full-cluster exact brackets, `B_lb/delta_ub = 692.795271781`, `Omega_allow(1) > 6.540734`, all-`beta` `(B°)` failure for `beta >= 4410551/50000000` with explicit witness below on the `10^-8` grid; reconciliation of `a=1` and `a=6/5` constants; `100`-record `cert210` verification. `ERRATUM` (display-only): `100 = 36+14+25+25` block-level records, not `101` or `36+21+25+25`. `OPEN`: compact-quotient transfer below `0.21`, nonzero-mode/principal-holonomy control, actual 4D SU(2) Wilson `(B0)/(B_tun)`, `E`, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
