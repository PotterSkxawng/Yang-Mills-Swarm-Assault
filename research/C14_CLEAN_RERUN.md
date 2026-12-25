# Integrator card

- **Exact claims / labels:**
  1. **PROVED / exact computation (reproducibility certificate):** the independent clean-room verifier `verify_c14.py` exits 0 with **TOTAL PASS 48 FAIL 0**. Using explicit monomial B4 basis actions (signed fixed-point trace counts), independent of trace-power/Newton formulas, it certifies: `dim V4=21`, `dim V5=120`, `dim V6big=780`; order-zero selection `Hom_{B4}(R4 x V4,V6big)=0`, `Hom(R4 x V4,V5)=53`, `Hom(R4 x V4,Lambda^2)=0`; ambient first-order table `(0,1373,0,6841,0,19142,0)`; trivial-channel table `Hom(Sym^m R4 x R4 x V4,1)=(0,3,0,12,0,31,0)` with `Hom(S1,1)=3`; `C_6(F_0)=6` under the explicit cross-product contraction and invariance under all 384 B4 elements; hence `dim Hom_{B4}(S1,V6) >= 3 > 0`.
  2. **PROVED / exact rational identity:** `raw(m=1,w=6,d=6)=raw(m=0,w=7,d=6)=a^{-1}L(1-a)/(L-1)` on the 25-point grid `L in {2,3,5,7,16}`, `N in {1,2,3,5,8}` plus a 100-point extra geometric-sum grid.
  3. **PROVED / exact kinematic lattice:** `sigma(w,d;kappa,theta)=max(7-w-theta,7-d+kappa-theta)`; at `w=7,kappa=theta=0`, `sigma(d=0,4,5,6,7,8)=7,3,2,1,0,0`; fixed `m=5` gives `sigma_worst=1+kappa` and `sigma<2 iff kappa<1`; exhaustive downward-closed subset enumeration yields passing sets `{0,4,5},{0,4,5,6},{0,4,5,6,7}` and unique inclusion-minimal `{0,4,5}` (connected `{4,5}`), low-space dims `142` (`141` connected); adaptive `m_min=floor(4+kappa)+1` with residual `1+frac(kappa)` verified on a quarter grid.
  4. **PROVED / exact arithmetic:** seed constants `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`, `1-C_*s_*=9/3425`, `3/274+1/274=2/137`, `m_imp/m_*=625/256`; rigorous alternating-series rational enclosure gives `26311/10^7 < ln(3425/3416) < 26312/10^7`.
  5. **PROVED abstract separators / exact checks:** `m=k^2`, `w=1/k` gives `||wP_G||_{L1->L2}=1` while `C_WPD=k` (`k=1..50`); cap-1 no-go; tower-martingale exponent shift `kappa_q=kappa_p+log_L M`; finite-volume count `N_P<=24(n'+1)^4<=384 n'^4` for `n'=1..49` giving `768=2*384` and `768*2^4=12288`; minimax `U_2(1)=(101-14sqrt7)/108 in (9/16,19/32)` and `<39/64` by exact integer squares.
  6. **Reproducibility inventory:** `run_all.py` reruns the independent verifier and six read-only seed scripts; all six reproduce their declared totals with 0 failures and 0 total mismatches: `98/0`, `2413/0`, `11908/0`, `781/0`, `106/0`, `25/0`. `RUN_MANIFEST.json` records SHA-256 hashes of package/upstream/campaign files, Python 3.9.6, exact commands, non-stdlib audit (`[]`), missing-artifact audit (`[]`), seed rerun summaries, and `all_ok: true`.
  7. **OPEN (actual 4D SU(2) Wilson):** unchanged. No actual-Wilson `(I1)`/density floor, exact coincident OPE subtraction, `(I2)`, `E`/Hyp. 10.16, Ward/F3, scalar Wightman reconstruction, frame E1, or mass gap is proved or refuted here.
- **Scope:** finite B4 representation theory, exact rational algebra, finite-volume/abstract obstructions, and reproducibility audit. `C_6` membership in the actual dictionary quotient `V_6` is inherited from the seed definition; the exact actual multiplicity `dim Hom(S1,V6)` beyond `>=3` remains OPEN.
- **Constants:** ambient first-order multiplicity `1373` (ambient only); `Hom(S1,1)=3`; actual lower bound `>=3`; `C_6(F_0)=6`; order-zero `53`; `dim V4=21`, `dim V5=120`, `dim V6big=780`; subtraction dims `142/141`; `C_*=1708/25`, `s_*=2/137`, `C_*s_*=3416/3425`; `m_imp/m_*=625/256`; `sigma_worst=1+kappa`, threshold `kappa<1`; finite-volume `768`, dyadic `12288`.
- **Files:** `verify_c14.py` (independent verifier, pure stdlib), `verify_c14.log` (`TOTAL PASS 48 FAIL 0`), `run_all.py` (one-command runner), `seed_reruns.log`, `seed_summary.json`, `build_manifest.py`, `RUN_MANIFEST.json`.
- **One-line public summary:** An independent clean-room B4/OPE/channel recomputation reproduces all campaign finite constants with 48/48 checks and six seed reruns at zero failures, while every actual 4D SU(2) Wilson OPE/density/Ward/reconstruction statement remains open.
- **Opening exploited:** the C14 campaign verdict relied on reruns of scattered upstream seed scripts and a Chief check script; no single independent clean-room implementation, runnable manifest, or dependency list existed (the prior-wave reproducibility lane stalled at claim only).
- **Ledger item moved:** C14-L2 and C14-L3 (independent exact certification of weight-6 selection, ambient `1373`, actual lower bound `>=3`, raw identity, `sigma=1`, `kappa<1`, minimal `{0,4,5}`), with C14-L1/L5/L6 finite/abstract regression coverage. Actual-Wilson status of all C14 items remains OPEN.

---

## 1. Independent clean-room method

`verify_c14.py` imports only `fractions`, `itertools`, `sys` and reads no file. Unlike the trace-power/Newton character formulas used upstream, it constructs each B4 representation as a **monomial (signed-permutation) action on an explicit basis**:

- `R4` basis `e_0..e_3`; `Lambda^2 R4` (6), `Lambda^3 R4` (4), `Lambda^3(Lambda^2 R4)` (20) by exterior-power basis with permutation-parity signs; `Sym^m R4` (dims `1,4,10,20,35,56,84`, `m=0..6`) and `V4=Sym^2(Lambda^2 R4)` (21) by multiset bases.
- `DF = ker(R4 x Lambda^2 -> Lambda^3)`, dimension `24-4=20`, via the exact sequence; `V5 = DF x Lambda^2` (120); `V6big = Lambda^3(Lambda^2) + Lambda^2 x Sym^2 R4 x Lambda^2 + DF x DF` (20+360+400=780).
- Characters are **signed fixed-point counts** over all 384 signed permutation matrices. Inner products `(1/384) sum_g chi_A(g) chi_B(g)` are exact `Fraction`s with integrality asserted. This independently reproduces the entire Hom table and confirms `1373` is an ambient multiplicity, while `Hom(S1,1)=3` and the invariant `C_6` give only the valid actual lower bound `>=3`.

`C_6(F)=sum_{mu,nu,rho distinct} <F_{mu nu} x F_{nu rho},F_{rho mu}>` is evaluated on the explicit antisymmetric su(2)-valued field `F_0` (`C_6(F_0)=6`) and checked invariant under `F -> M F M^T` for all 384 signed permutation matrices `M`.

Exact rational checks cover the raw-factor identity, channel exponents and exhaustive downward-closed subtraction subsets, adaptive cutoff, seed constants, a rigorous rational alternating-series bracket for `ln(3425/3416)`, weighted-norm `m=k^2` separator, cap-1 and tower-martingale obstructions, finite-volume count, and minimax `U_2` via integer-square inequalities. No pass/fail predicate uses floating point.

## 2. Clean rerun of seed scripts

`run_all.py` executes, read-only and from the repository root:

| Seed script | Declared total | Observed | Exit |
|---|---|---|---|
| weight-6 B4 certificates | 98/0 | 98/0 | 0 |
| exact channel/subtraction/floor certificates | 2413/0 | 2413/0 | 0 |
| density/floor/consumer certificates | 11908/0 | 11908/0 | 0 |
| order-zero B4 selection certificates | 781/0 | 781/0 | 0 |
| DAG/constants certificates | 106/0 | 106/0 | 0 |
| Chief B4/weight-6 checks | 25/0 | 25/0 | 0 |

Each rerun is checked against its expected `(pass,fail)` pair; any mismatch fails `run_all.py` and sets `all_ok: false`. `seed_summary.json` stores exit code, totals, expectation, and output SHA-256; `seed_reruns.log` records the compact run trace.

## 3. Manifest and dependency list

`build_manifest.py` hashes the package files (`CLAIM.md`, `REPORT.md`, `verify_c14.py`, `verify_c14.log`, `run_all.py`, `build_manifest.py`, `seed_reruns.log`, `seed_summary.json`), the read-only upstream reports/checks/logs, and the campaign ledger/dossier/lane files. It parses the independent log (`pass=48, fail=0`), embeds the seed rerun summary, runs an AST import audit against a stdlib allowlist (`ast, fractions, hashlib, itertools, json, os, re, subprocess, sys`), and reports missing artifacts. Result: `missing_artifacts: []`, `non_stdlib_requirements: []`, `all_ok: true`.

## 4. Scope and limits

This package certifies finite/kinematic computations and their reproducibility; it does not change any actual-Wilson status. In particular, the actual weight-6 dictionary quotient and `dim Hom_{B4}(S1,V6)` beyond `>=3`, exact coincident subtraction of `d_C<=5` in the `R_nu`-frame OPE, finite-`kappa` density floors, `(I2)`, `E`, Ward/F3 and scalar Wightman reconstruction for actual 4D SU(2) Wilson, frame E1, and mass gap remain **OPEN**. The frame-E1 contact-gap dimension (`10=3+5+1+1`) and DAG acyclicity numbers are inherited seed certificates, not recomputed here.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
