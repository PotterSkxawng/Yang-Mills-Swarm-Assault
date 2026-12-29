# Certified K=238 toron Ritz trace bound, Ω_allow > 6.5407, all-β failure at β ≥ 4411/50000, and a corrected exact certificate

## Integrator card

- **Exact claims / labels:**
  1. **`PROVED` (certified computation, reduced local-chart constant-mode toron model) - K=238 full invariant Ritz trace at `a=1`.**
     The odd `O28` sector (`det(V)·P(G)`, `deg P ≤ 2`) at trial parameter `a=1` is certified by exact rational inertia into 8 clusters (brackets below; total multiplicity 28; verified from the embedded exact integer matrices `S,H,DS,DH`). Combined with the 100 hash-pinned certified upper-bound levels of the `K=210` even (`a=1`) `S_3` block table from earlier report (100 exact inertia checks there), the excited trace lower bound at `β=1` is
     \[
     B_{210}^{\rm lb}/\delta_{\rm ub}=680.711501,\qquad
     B_{\rm odd}^{\rm lb}/\delta_{\rm ub}=12.083603,\qquad
     B_{238}^{\rm lb}/\delta_{\rm ub}=692.795104,\qquad \log(B_{238}^{\rm lb}/\delta_{\rm ub})=6.540734.
     \]
     Using the exact **upper** bound on `e^T` (not a lower bound), this certifies
     \[
     \boxed{\Omega_{\rm allow}(210,1)>6.5231},\qquad
     \boxed{\Omega_{\rm allow}(238,1)>6.5407},
     \]
     improving earlier report's `Ω_allow(238,1)>6.528` (certified) and earlier report's `Ω_allow(210,1)>6.5225` (via `X=1` rather than `X=10001/10000`). Equivalently, any bounded SO(3)-invariant added potential with oscillation `<6.5407` cannot restore `(B°)` at `β=1` in the reduced model (previous allowance `6.528`; exceeds `√3π=5.441398`, `Ω_nz=3.374904`, `U_1ℓ=2.066494`).
  2. **`PROVED` + `CERTIFIED` (all-β local-chart threshold sharpened).** Under the exact scaling `H_cl(β)=β^{-1/3}H_cl(1)`, the K=238 `a=1` certificate proves `B(β)/δ>1` for every `β ≥ 4411/50000 = 0.08822` (rational `X=56159/25000` with `X^3 ≥ 1/β`, exact ratio `1.000334`), strictly improving earlier report's `β ≥ 883/10000 = 0.0883`. The next tested grid point `8821/100000 = 0.08821` gives ratio `0.999938` (fail); the numerical root is `≈0.08821`. Thus `(B°)` fails for every `β ≥ 4411/50000` in the local-chart constant-mode model.
  3. **`ERRATUM` (verification-direction repair; outcomes confirmed and superseded).** earlier report `certify_k210.py` lines 112-115 checked `B > δ_ub · exp_pos_bounds(T,80)[0]` where `[0]` is a **lower** bound `elo ≤ e^T`; passing that test does not by itself imply `B/δ > e^T`. The correct check uses `ehi ≥ e^T`. Direct evaluation confirms the earlier report outcomes survive: `e^{6.528}=684.028785 < B238/δ=684.827802` (margin `0.799`) and `e^{6.509}=671.154927 < B210/δ=671.583488` (margin `0.429`). Our certificate uses `ehi` everywhere and supersedes both constants. Also, earlier report's script announced `k210_cert.json` but no such artifact was persisted; our `certificate.json` persists the full machine-checkable data.
  4. **`PROVED` (independent exact-rational re-certification of the earlier report 1027/1028 boundary constants).** Exact `Fraction` Taylor/alternating-log bounds verify `1027<q=1/(e^{2/2055}-1)<1028`, `D(1027)=15log(1028/1027)>2/137`, `D(1028)<2/137`, `D(1026)>2/137`, and `D(C_1028,M=1029)=15log(1029/1028)<2/137`. Under the repaired two-sided criterion `|D|≤2/137` (earlier report/C15), the razor-thin upper transition `C_1027,M=1028` fail / `C_1028,M=1029` hold survives; the mirrored `C_1028,M=1027` fails. Scope: constrained flat pure-link algebra only.
  5. **`OPEN` (actual 4D SU(2) Wilson).** All bounds above are exact theorems of the reduced constant-mode local-chart toron model. They are **not** actual 4D SU(2) Wilson `(B°)`/`(B_tun)`/`E` obstructions: the constant-mode restriction (nonzero modes omitted), the local-chart→compact-quotient transfer (`β<0.21` remains `PROOF SKETCH WITH GAPS`, earlier report §3; `β≥0.21` only inherited under the same caveat), and the passage to the actual Wilson Gibbs measure remain open leaves. No breakthrough/Clay claim.
- **Scope:** reduced local-chart constant-mode/SO(3)-invariant toron Ritz model at `a=1`, plus constrained finite-group flat-layer boundary arithmetic. Actual 4D SU(2) Wilson, Clay, and the continuum remain `OPEN`.
- **Constants:** `a=1`; `δ=exp(1/8192)−1 ∈ (99833578002035729681657964331009/817786755219235351493553171852165120, 73604401887138884458125649020287336449/602930458807240866831003440564617630187520)` (width `1.66e-41`); `B210_lb/δ_ub=680.711501`; `Bodd_lb/δ_ub=12.083603`; `B238_lb/δ_ub=692.795104`; `Ω_allow(210,1)>6.5231`; `Ω_allow(238,1)>6.5407`; `β_fail=4411/50000=0.08822`; `q∈(1027,1028)`; `D*=2/137`.
- **Files:** `the working archive/earlier report/CLAIM.md`, `REPORT.md`, `certify.py`, `verify.py`, `certificate.json`, `certify.log` / `certify_rerun.log` (byte-identical certificate, 8.9 s), `verify.log` (`44 PASS / 0 FAIL`; `13/13` corruptions rejected), `verify_even_full.py` → `verify_even_full.log` (independent exact re-check of all 100 inherited even bounds: **100/100 PASS**, 173.9 s, all four S blocks positive definite), `odd_one.py`/`odd_one.log` (cross-check at `a=6/5`: odd ground `6.987485897`, `B_odd/δ=13.2443`, matching earlier report's `B238−B210=13.244314`).
- **One-line public summary:** An independent exact machine-checkable certificate for the K=238 toron Ritz tower at `a=1` sharpens the certified local-chart obstruction to `Ω_allow(238,1)>6.5407` and all-`β` failure at `β≥4411/50000`, repairs a bound-direction error in the earlier check, and re-certifies the sharp `1027/1028` flat-layer boundary; actual 4D SU(2) Wilson remains open.
- **Opening exploited → result → ledger status change:** earlier report/470 K=210/238 Ritz certificates (mismatched `a=6/5` vs `a=1`, missing JSON, `exp` lower-bound mismatch), earlier report phase-boundary arithmetic, and the local-chart transfer gap → certified K=238 `a=1` trace `Ω>6.5407`, `β≥4411/50000`, erratum/repair, machine certificate + corruption suite, exact phase-boundary recheck → **C18-L2 moved**: local-chart obstruction sharpened and certified; actual-Wilson obstruction leaf explicitly isolated (`OPEN`).

---

## 1. Model, trial spaces, and certified inequalities

The reduced constant-mode toron model (earlier report/earlier report, reused by earlier report/470) is
`H_cl(β) = -(1/(4β))Δ_V + β W(V)`, `V∈R^{3×3}`, `G=VV^T`, `W(V)=e_2(G)=Σ_{i<j}(G_ii G_jj−G_ij²)`,
with SO(3)-invariant trial spaces
- even sector: `P(G)e^{-a Tr G}`, `deg P ≤ 4` (`K=210` monomials in the six entries of `G`);
- odd sector: `det(V)P(G)e^{-a Tr G}`, `deg P ≤ 2` (`O28`, 28 monomials);
- full invariant `K=238 = 210 ⊕ 28`.

For `a=p/q`, entries of `V` are iid `N(0,1/(4a))`; all `S,H,DS,DH` are exact integers built by the credited earlier report Wishart/Ritz engine (`the working archive/earlier report/lib/engine.py`, imported read-only). The generalized Ritz pencil `H/ DH − λ S/ DS` has exact rational inertia determined by fraction-free/`Fraction` LDL at rational `λ`: `n_−(A(λ)) = #{λ_i < λ}`. For every eigenvalue `λ_i ≤ μ_i` (sorted), `e^{-λ_i} ≥ e^{-μ_i}`, so
`B(1) = Σ_{j≥1} e^{-λ_j} ≥ Σ_{j≥1} e^{-μ_j}`; the ground state is excluded by dropping the unique smallest upper bound (`μ_0 = 3.2686687`, next level `≥4.8049669`). Since `H_cl(β)=β^{-1/3}H_cl(1)`, for `X ≥ β^{-1/3}` we have `λ_j(β) ≤ X μ_j`, giving `B(β) ≥ Σ e^{-X μ_j}`.

**Exact arithmetic.** `exp(-y)` lower bounds use the integer identity for the odd 101-term alternating Taylor partial sum `S_101(a/b)=A_101/(b^101·101!)`, `A_n=bnA_{n-1}+(−1)^n a^n`, followed by `k` exact floor-squarings after halving `y` into `[0,1]`. `e^T` upper bounds use `S_N(T)+T^{N+1}/((N+1)!(1−T/(N+2)))` (`N=120`) with exact integer/`Fraction` arithmetic. `δ` is bracketed by exact Taylor partial sum + geometric tail to width `1.66e-41`.

## 2. New odd `O28` (`a=1`) exact cluster brackets

Built by `engine.build_block(E.basis_G(2),'odd',1,1)`; brackets certified by exact inertia of the embedded 28×28 integer pencil (`certify.py` / `verify.py`); all 16 endpoint checks PASS:

| cluster | mult | bracket `[lo,hi]` | nneg(lo), nneg(hi) |
|---|---:|---|---|
| `[0,1)` | 1 | `[701600/100000, 701603/100000]` | 0, 1 |
| `[1,6)` | 5 | `[924966/100000, 924969/100000]` | 1, 6 |
| `[6,7)` | 1 | `[991904/100000, 991907/100000]` | 6, 7 |
| `[7,16)` | 9 | `[1249999/100000, 1250002/100000]` | 7, 16 |
| `[16,17)` | 1 | `[1270974/100000, 1270977/100000]` | 16, 17 |
| `[17,22)` | 5 | `[1308698/100000, 1308701/100000]` | 17, 22 |
| `[22,27)` | 5 | `[1553832/100000, 1553835/100000]` | 22, 27 |
| `[27,28)` | 1 | `[1835517/100000, 1835520/100000]` | 27, 28 |

Cross-check at `a=6/5` (`odd_one.py`): odd ground `6.987485897` (exactly earlier report/467's `6.987485897`), `B_odd/δ=13.2443 = 684.827802−671.583488`, confirming the odd engine reproduces earlier report's K=238−K=210 difference.

## 3. Certified trace and thresholds

Even `a=1` upper bounds: the 100-level table in earlier report `cert210.json` (`DEN=10^7`, total multiplicity 210; block multiplicities `triv 51, sign 21, s11 69, s22 69`), hash-pinned `sha256 50b3e098…`; `blocks210.pkl` pinned `sha256 21b438c3…`. Using the full K=238 `a=1` spectrum:

| quantity | earlier report (a=6/5) | earlier report (even a=1) | **This certificate (K=238, a=1)** |
|---|---:|---:|---:|
| `B_lb/δ_ub` | 684.827802 (K=238) | 680.315562 (X=1.0001) / 680.711501 (X=1) | **692.795104** |
| `log(B_lb/δ_ub)` float | 6.52917 | 6.522557 / 6.523139 | **6.540734** |
| certified `Ω_allow(1)` | `>6.528` | `>6.5225` | **`>6.5407`** |
| certified `β` failure | `≥883/10000` (earlier report, K=210) | `≥883/10000` | **`≥4411/50000=0.08822`** |

Threshold checks use `B_lb > δ_ub · ehi(T)` with `ehi` the exact upper bound (`T=6.5407` PASS, `T=6.5408` FAIL; `T=6.5231` PASS, `T=6.5232` FAIL), so the reported `Ω` values are rigorous against the stated rational bracket. All-`β` ratios (exact `X` with `X³≥1/β`): `883/10000 → 1.003711 PASS`; `353/4000 → 1.001624 PASS`; `4411/50000 → 1.000334 PASS`; `8821/100000 → 0.999938 FAIL`; `441/5000 → 0.999492 FAIL`; `881/10000 → 0.995290 FAIL`. Monotonicity in `β` transfers the `β=4411/50000` certificate to every `β ≥ 4411/50000`.

## 4. earlier report phase-boundary re-certification

`x_0=2/2055`. Exact `Fraction` computations give:
- `e^{x_0}−1 ≥ x_0 > 1/1028` and `e^{x_0}−1 ≤ S_3 + x_0^4/(24(1−x_0/5)) < 1/1027` ⇒ `1027<q<1028` (`q=1/(e^{x_0}−1)=1027.00008110…`);
- `u−u²/2+u³/3−u⁴/4 > x_0` at `u=1/1027` ⇒ `15log(1028/1027)>2/137` (`D−2/137>1.152297e-9`), so `C_1027,M=1028` fails `E`;
- `u−u²/2+u³/3 < x_0` at `u=1/1028` ⇒ `15log(1029/1028)<2/137` (`D−2/137<−1.419286e-5`), so `C_1028,M=1029` holds `E`;
- `1/1026−1/(2·1026²) > x_0` ⇒ `D(1026)>2/137`.
All five flags are `True` in `certificate.json` and independently recomputed by `verify.py`. As recorded by the C15 lane (two-sided `E_2: |D|≤2/137`), the razor-thin pair `C_1027,M=1028` (upper fail) and `C_1028,M=1029` (hold) remains valid; the mirrored `C_1028,M=1027` also fails since `|D|=15log(1028/1027)>2/137`. No actual-Wilson claim is made.

## 5. Machine-checkable certificate and corruption tests

`certificate.json` (`schema earlier report`) stores the pinned source SHA-256 hashes, δ bracket, inherited even levels (with identity checked against the pinned earlier report file), embedded odd exact `S,H,DS,DH` (28×28 ints), odd bracket certificates, exact integer `B210_scaled`, `Bodd_scaled`, `B238_scaled` at `Q=10^50`, Ω/β check records, and phase-boundary flags. `verify.py` (pure stdlib) recomputes all odd inertias exactly, δ and exponential bounds exactly, Ω thresholds with the upper-bound direction, all-β checks, and phase flags: **44 PASS / 0 FAIL**. Its corruption suite mutates the certificate in 13 ways (lowering an odd bracket endpoint, raising an odd lower endpoint, changing multiplicity, altering an embedded H entry, doubling DS, lowering an even level, inflating `B238_scaled`, shrinking δ_ub, overclaiming Ω by one grid step, flipping a beta pass flag, flipping a phase flag, tampering a pinned hash) and rejects **13/13**. Reproducibility: `python3 certify.py` regenerates `certificate.json` byte-identically (`sha256 2240240819…`) in 8.9 s; `verify.py` exits 0. `verify_even_full.py` independently re-checks all 100 inherited even levels by exact rational inertia on `blocks210.pkl`: **100/100 levels PASS**, overall PASS in 173.9 s, with each of the four S blocks positive definite (inertia `neg=0, zero=0`; log in `verify_even_full.log`).

## 6. Scope audit and open leaf

- **Proved exactly:** reduced constant-mode local-chart toron model at `a=1`: odd O28 bracket certificate, K=238 trace lower bound `692.795104 δ`, `Ω_allow(238,1)>6.5407`, `Ω_allow(210,1)>6.5231`, all-β `(B°)` failure for `β≥4411/50000`; earlier report bound-direction erratum (outcomes confirmed); earlier report rational phase-boundary re-certification.
- **Not proved / open:** actual 4D SU(2) Wilson `(B°)`/`(B_tun)`/`E`, mass gap, Clay. The local-chart→compact-quotient transfer at `β<0.21` remains `PROOF SKETCH WITH GAPS`; the constant-mode reduction ignores nonzero modes; no actual-Wilson Gibbs measure is touched. Exact open leaf for C18-L2: an actual-Wilson obstruction requires either nonzero-mode/compact-quotient control of the local-chart `(B°)` failure, or a direct Wilson-measure argument.

**Final label ledger.** `PROVED` (certified computation, reduced local-chart constant-mode model): K=238 `a=1` odd brackets, trace bound `692.795104 δ`, `Ω>6.5407`/`>6.5231`, all-β `β≥4411/50000`; exact earlier report rational boundary re-certification. `ERRATUM` (method direction, outcome confirmed): earlier report `elo`→`ehi` check; missing `k210_cert.json` persisted here. `OPEN`: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, `E`, compact-quotient transfer, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
