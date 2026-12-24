# earlier report - Certified K=210 toron Ritz spectrum and improved all-β obstruction (C01 open item 1)

**Slot:** earlier report (Exploitation Reserve: Toron/fixed-box/CTL) · **Workdir:** `the working archive report/` · **Date:** 2026-12-23
**Scope:** Reduced constant-mode/SO(3)-invariant torus model (earlier report / earlier report / earlier report). Actual 4D SU(2) Wilson, Clay, `(B°)/(B_tun)`, `E` are not touched and remain `OPEN`.

## 1. Result (all constants certified exactly)

We close C01 open item 1 at K=210: the full degree-≤4 polynomial basis in the six entries of G=VVᵀ (K=C(10,4)=210, a=1, β=1) is exactly block-decomposed and all 210 generalized Ritz eigenvalues are bounded above by verified rational numbers.

| quantity | earlier report K=84 (previous) | earlier report K=210 certified |
|---|---:|---:|
| basis / certified eigenvalues | 84 / 83 | **210 / 209** (all blocks) |
| λ_0 upper | 3.274349 | **3.2686687** |
| λ_1 upper (5-fold) | 4.833764 | **4.8049669** |
| λ_209 upper | 15.160004 | **22.5118209** |
| B(1)/δ lower bound | 574.883 | **> 680.3155** |
| Ω_allow(1)=log(B/δ) lower bound | 6.354167 | **> 6.5225** |
| all-β failure certified for | β≥0.092 | **β≥0.0883 = 883/10000** |

Exact rational certificates in `fast_exact.log`: at β=1, `B_lb/δ_ub = 680.315562` (using `X=10001/10000`); at β=883/10000, `X=22457/10000`, `B_lb/δ_ub = 1.002394 > 1`; at β=89/1000, ratio `1.032127`; at β=0.088 (11/125) ratio `0.989567`. Thus `PROVED` (certified computation): `(B°)` fails for every β≥883/10000≈0.0883 in the local-chart constant-mode model. The certified first gap is `E_1-E_0 ≤ λ_1 < 4.8049669 < log(1/δ)=9.0108523`. Numerical root (from float block spectrum) `β_c≈0.08825`; a certified *failure* interval is `[0.0883,∞)`, numerical bracket `[0.088,0.0883]`.

Added-potential consequence (`PROVED` model): any bounded SO(3)-invariant added potential U with dimensionless oscillation Ω<6.5225 cannot lift (B°) at β=1, improving the earlier report allowance 6.354; it still covers U_1ℓ (Ω=2.066494) and the minimal V_nz extension (Ω_nz=3.374904), and now also exceeds √3π=5.441398.

## 2. Exact certification protocol

1. **Exact moments/matrices.** Reused the integer Wishart-moment engine of earlier report (`proto.build_exact`) with basis degree≤4, p=q=2: S, H are exact integer matrices with `DS=8^10`, `DH=4·8^10` (`probe_build.py`, 1.49s).
2. **Exact rational S_3 block decomposition.** Row permutations S_3 act on G by `G→PGPᵀ`; the 210-dimensional monomial space splits into trivial (dim 51), sign (dim 21), and two standard copies (dim 69 each). Projectors `6P_triv=Σ_g R_g`, `6P_sign=Σ_g sgn(g)R_g`, and `2Σ_g D_11(g^{-1})R_g`, `2Σ_g D_22(g^{-1})R_g` (integer 2D standard representation on the sum-zero subspace) were built with exact integer arithmetic; the identity `P_11+P_22=6I-P_triv-P_sign` and group homomorphism were checked in `build_blocks.py`. Restricting S,H via integer basis matrices (`B^T S B`, `B^T H B`) gives four exact blocks of sizes 51,21,69,69.
3. **Exact rational Sylvester inertia.** For each distinct approximate level in each block (36+21+25+25 local levels), a rational candidate `μ=⌊10^7 λ_float⌋+2` is verified by exact Fraction LDLᵀ on `A=10^7 DS H_block − μ DH S_block`: `n_−(A)≥ cum` certifies the local sorted eigenvalue bound for the whole multiplicity block. All checks passed (`cert210.log`, `cert210.json`); the union of certified upper bounds has 210 entries and differs from the independent full 210-float Jacobi spectrum by at most `2.0e-7` (`probe_eig.py`, 89s). Both standard copies were certified independently, so no SO(3)-multiplicity assumption is used.
4. **Exact rational exp lower bounds.** `fast_exact.py` bounds each `e^{-y}` by exact integer fixed-point: split `y=2^k z`, `z≤1`; the odd 101-term alternating Taylor partial sum is a rational lower bound for `e^{-z}`, truncated down to 50 decimal digits, then squared k times with floor division at each squaring (preserving the lower-bound direction). Multiplying by the exact rational `δ` bracket and exact cube-root ceiling `X³≥1/β` yields the exact `B_lb/δ_ub` ratios above. No floating point enters any certified inequality.

## 3. Red-team audit / repairs
- `cert210.json` stores `(num, DEN=1e7, multiplicity, block)` for every local level; every `nn≥target` certificate is printed in `cert210.log` with elapsed time (~0.01-0.26s per level).
- Independent check: max |certified upper − full float eigenvalue| = 2.0e-7; block dimensions sum to 210; projector sum identity exact; homomorphism D(p)D(q)=D(pq) asserted.
- Exact rational δ bracket `122077/1e9<δ_lb<δ_ub<122078/1e9` re-verified. `B_lb/δ_ub>1` is a strict rational inequality; the conservative truncation in `exp_lb_scaled` only lowers the lower bound.
- No inherited constant changed; this supersedes only earlier report K=84 as the strongest certified β=1 Ritz/all-β local-chart certificate. The local-chart/compact-quotient distinction of earlier report §3 remains: transfer below β=0.0883 to the compact quotient is still `PROOF SKETCH WITH GAPS`; actual 4D SU(2) Wilson principal-box statements remain `OPEN`.

## 4. Consumer bridge
- `Ω_allow(1)>6.5225` strengthens C01 Theorem 2.1: any added bounded SO(3)-invariant potential of oscillation `<6.5225` cannot restore `(B°)`; in particular U_1ℓ and F_row/V_nz are excluded by a wider margin. Lifting `(B°)` at β=1 now requires controlled nonzero-mode potential oscillation `>6.5225`.
- The certified `(B°)` obstruction now covers every `β≥883/10000≈0.0883` in the local constant-mode model, strictly improving earlier report's `0.092`; it does not imply actual-Wilson `(B_tun)` or `E`.

## 5. Files (pure Python 3 stdlib)
`probe_build.py` → `SH210.pkl`; `probe_eig.py` → `ev210.pkl`; `build_blocks.py` → `blocks210.pkl`; `cert210.py` → `cert210.json`, `cert210.log`; `fast_exact.py` → `fast_exact.log`. Earlier probes `probe210.py`, `one_inertia.py`, `sym_dim.py` retained for provenance. Reproduce: `python3 probe_build.py && python3 build_blocks.py && python3 cert210.py && python3 fast_exact.py` (probe_eig.py optional independent float cross-check).

**Labels:** K=210 block decomposition, exact rational Sylvester inertia certificates, exact fixed-point Taylor exp lower bounds, rational `B_lb/δ_ub` ratios, `(B°)` failure for β≥883/10000 and Ω_allow(1)>6.5225: **PROVED** (certified computation, reduced local-chart model). `B(1)/δ` and Ω values are lower bounds on the K=210 Ritz trace, hence lower bounds on the full local model by min-max. Actual 4D SU(2) Wilson, compact-quotient transfer below 0.21, `(B_tun)`, `E`, mass gap: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
