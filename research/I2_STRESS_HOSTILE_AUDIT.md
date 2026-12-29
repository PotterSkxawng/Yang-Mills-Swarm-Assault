# Hostile audit of the Yang-Mills stress-tensor input `(I2)` - source-fidelity errata and independent exact certificates

**One-line summary.** A line-locked audit of the Smith stress-tensor increment-birth input `(I2)/(IB)` and its campaign statement records four source/quantifier errata (dependence of constants on the fixed refinement factor `L`, Lean formalization status `bridge` with extra named inputs, a primary-source weight-6 `O(beta_N)` double count, and power-neutral `d_C=6` wording) while independently certifying the exact channel algebra, the weight-6 dictionary multiplicities `dim V_6=500` and `Hom_{B4}(S_1,V_6)=889` (with `SO(4)` 234), a rational `pi^2` interval of width below `10^{-40}`, and an acyclic dependency graph; 79 checks pass, 0 fail. Actual 4D SU(2) Wilson `(I2)` remains **OPEN**.

## Scope

This is a source-fidelity, finite-algebra, finite-representation, rational-interval and dependency-graph audit. It proves no analytic estimate for the 4D SU(2) Wilson lattice and promotes no finite, toy, representation-theoretic or conditional result to an actual-Wilson theorem. `(I2)` is an input of the conditional existence theorem, not a proved theorem.

## 1. The audited statement

Smith, *Existence of Yang-Mills theory* (sec07.tex, Proposition 8.35, lines 2098-2109), under source condition `(SD)`, large-field condition `(LF)` and `h >= h_F`, assumes the increment-birth bound

```
(IB)  |Cov_{mu_a}(F_pi, D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_inf,
      0 <= j < N,  eta in (0,1) fixed,  at chi=0 read by linearity,
```

and derives the frame-transport condition `(FT)`. The same `(I2)=(IB)` is an input of the Ward-identity/stress-tensor theorem (Theorem 8.46, sec07.tex lines 2690-2737), whose Ward identity holds on every probe of every **scalar-sector** list only (sec07.tex lines 2708-2711; Theorem 1.1(d), sec01.tex lines 153-159). Remark 8.36 (sec07.tex lines 2430-2469) gives the equivalent residual-OPE route: after exact coincident subtraction of all dimension-`<=5` channels, a bound `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma<2` on the connected pairing of `a^4 sum_x chi(ax) a^{-7} R_nu(x)` with the probe implies `(IB)` with `gamma=1+eta`; the exponents satisfy `gamma=3-sigma`, so `sigma<2` iff `gamma>1`. The remark explicitly states that this is **not proved**: the OPE dictionary does not contain `R_nu`, and the OPE theorem itself takes input `(I1)` (sec07.tex lines 2466-2468).

## 2. Errata

### Erratum A - constants may depend on `L`; there is no `L`-uniformity
Smith sec07.tex lines 35-37: “All constants below may depend on `G`, `rho`, `L`, `h` and on the fixed constants of Theorem `thm:trajectory`, but not on `N` or on the volume.” `L` is a fixed structural parameter (line 22). The constant `C_{pi,eta}` depends on probe `pi` and `eta` (line 2103), and the related constant is a Schwartz seminorm of `f` (lines 2006-2011). The campaign statement's phrase “`C_{pi,eta}` uniform in `j, N, L` and the lattice volume” is therefore wrong on `L`; the correct quantifier is: for fixed `G, rho, L, h`, probe `pi` and fixed `eta in (0,1)`, uniform in `0 <= j < N`, `N`, and the lattice volume (not uniform in `L`, `h`, probe class or dictionary).

### Erratum B - Lean formalization status is `bridge`, with extra named inputs
In the official Smith Lean companion (`companion_sec07.tex` line 29; `ledger.tex` line 140), Proposition 8.35 (`s07:prop:FT`) is status **`bridge`**, not an unconditional kernel proof. The literal formalization `s07_prop_FT_literal` requires two extra inputs: `hid` (the identity `Cov(F_pi, L) = sum_j Cov(F_pi, K_j)`) and `hMzU` (a uniform bound on `(MZ)^{-1}`). Theorem 8.46 (`thm:ward`, `companion_sec07.tex` line 36; `ledger.tex` line 147) is also status `bridge`, with 19 Ward-data hypotheses and the limitation “probe lists without derivative fields `dS` (K built on `F` only)”. The companion footer (`companion_sec07.tex` line 38) lists `rem:IB`, `lem:parity-ward` and `lem:flux-sub` as **not used by `thm:main`**. Claims that Proposition 8.35 or Theorem 8.46 are Lean-verified unconditionally, or that the Remark 8.36 channel count is part of the formal dependency of Theorem 1.1, are incorrect.

### Erratum C - primary-source weight-6 `O(beta_N)` double count (Remark 8.36)
Smith sec07.tex lines 2455-2456 prints: “had the residual started at weighted order `6`, the same count would give `O(beta_N)` at the lattice scale and no margin.” This double-counts the dimension shift. With `a = L^{-N}`, `s_j = a L^j` and exact sums `sum_{j=0}^{N-1} s_j^p = (1-a^p)/(L^p-1)` for `p != 0`, `N` for `p=0`:
- a hypothetical order-zero `w=6, d_C=6, kappa=0` channel gives `raw = a^{-1} N`, hence lattice term `beta_N a^2 raw = beta_N a N = beta_N a log(1/a)/log L`; the exponent is `sigma = max(7-6, 7-6) = 1 < 2` (critical logarithm, one power of `a` margin);
- the actual first-order `w=6, d_C=6, kappa=0` channel gives `raw = a^{-1} L(1-a)/(L-1)`, hence lattice term `beta_N a L(1-a)/(L-1) <= beta_N a L/(L-1)`; again `sigma = max(7-6, 7-1-6) = 1 < 2` (log-free, one power of `a` margin).

The printed sentence should read `O(beta_N a log(1/a))` at order zero and `O(beta_N a)` at first order, with `sigma=1<2` and one power of `a` margin. This is the origin of the earlier internal double count that was corrected in later channel audits; the primary text still carries it.

### Erratum D - full-source threshold `kappa<2`, Taylor order `m`, and power-neutral `d_C=6` removal
The exact Taylor-order-aware channel sum is: for Taylor order `m in {0,1,2}`, residual weight `w`, dimension `d`, weight-floor exponent `kappa >= 0` and damping `theta >= 0`,
```
Raw_m = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^{m+d-w-kappa},
sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta),
```
with a critical logarithm iff `m+d = w+kappa`. The per-step `(IB_eta)` tolerance is `kappa+eta <= m+d-5+theta`; a positive `eta` exists iff `kappa < m+d-5+theta`. For the full parity-truncated Ward source (`m=0,w=7`, `d` odd `>=7`; `m=1,w=6`, `d` even `>=6`; `m=2,w=7`, `d` odd `>=7`) after exact subtraction of `{0,4,5}` (connected `{4,5}`):
- `sigma_fixed(kappa,theta) = max(1,kappa) - theta`; at `theta=0`, `sigma_fixed(kappa)=max(1,kappa) < 2` iff **`kappa<2`** (not `kappa<1`), and `eta_max = min(1, 2-max(1,kappa))` (positive iff `kappa<2`);
- **removing `d_C=6` alone is power-neutral**: `sigma_fixed` is unchanged for every `kappa >= 0, theta >= 0`, because `m=1, d>=8` channels saturate `1-theta` and `m=0, d=7` saturates `kappa-theta`; only removing the whole `m=1` order lowers the exponent to `kappa-theta` (critical log at `kappa=0, theta=0`), while the worst per-step tolerance remains `2` (`m=0, d=7`), so `kappa<2` persists;
- order-zero `d_C=6` is forbidden by `B4` (`Hom_{B4}(R^4 x V_4, V_6)=0`); actual `d_C=6` exists only at first order `m=1, w=6`, with `Hom_{B4}(S_1,V_6)=889 > 0` (`S_1 = Sym^1 R^4 x R^4 x V_4`);
- unremoved low channels: `(m=1,d=0)` gives `6+kappa`; `(m=1,d=4)` and `(m=0,d=5)` give `2+kappa`; `(m=2,d=5)` gives `kappa` (dominated). Exact `{0,4,5}` subtraction is load-bearing. The formal identity `raw(m=0,w=7,d=6) = raw(m=1,w=6,d=6) = a^{-1} L(1-a)/(L-1)` holds.

Consequently, the earlier kill test “first-order `d_C=6` coefficient vanishes would remove `kappa<1, sigma=1`” is void as stated. The corrected kill test is: vanishing or removal of the whole first-order `m=1` order (or a proof that the actual Wilson `m=1` coefficient is zero or subtractable) lowers the exponent from `max(1,kappa)` to `kappa`; `d_C=6` alone does not. Dynamical actual-Wilson coefficient vanishing remains **OPEN**; a finite dimension count cannot kill it. Likewise, calling `d_C=6` the “unique dangerous remaining channel” should read “unique minimal-`d` channel at `kappa=0`”; it is not the unique saturating channel.

## 3. Independent exact certificates

All arithmetic uses exact rational numbers (`fractions.Fraction`); no floating-point inequalities are used in any certificate. Pure Python 3 standard-library verifier, deterministic, runtime about 3 seconds, 79 checks pass and 0 fail.

| Family | Content | Result |
|---|---|---|
| Channel sums | Direct and closed `sum_j s_j^p` on 7,560 exact grid cases (`L in {2,3,5,7,16,81}`, `N in {1,2,3,5}`, `m in {0,1,2}`, `w in {6,7,8}`, `d in {0,4,5,6,7,8,9}`, rational `kappa`); exponent classification on 3,024 cases; exact leading identities; critical-log criterion; `m=0` formula counterexample at `(m=1,w=6,d=6,kappa=3/2)`: old exponent `5/2`, true `3/2`, exact witness `(64/3)(1-a^{1/2})` at `L=16`; weight-6 sums; `gamma=3-sigma` threshold | 11 PASS |
| Full-source table | `sigma_fixed=max(1,kappa)-theta`; min tolerance `2+theta`; `kappa<2` iff `sigma_fixed<2`; `eta_max=min(1,2-max(1,kappa))`; `d_C=6` removal power-neutral; removing whole `m=1` gives `kappa-theta`; tolerance stays 2; unremoved low-channel exponents | 10 PASS |
| B4 representation | 384 signed permutations; all character values integral; `dim V_6=500`, `V_6big=780`, `V_6bos=590`, `V_5=120`, `V_4=21`, `J_4=45`, `DF=20`, `L2=6`, `L3L2=20`; `Hom_{B4}(S_m,V_6)=(0,889,0,4413,0,12326,0)` for `m=0..6`; `V_6big=(0,1373,0,6841,0,19142,0)`; `V_6bos=(0,1048,0,5202,0,14534,0)`; order-zero `Hom(S_0,V_6)=0`, `Hom(S_0,V_5)=53`, `Hom(S_1,V_5)=0`; `Hom(S_1,V_4)=40`, `Hom(S_1,1)=3` | 8 PASS |
| SO(4) representation | Independent torus Weyl integration: `dim V_6=500`, `V_6big=780`, `V_6bos=590`, `V_5=120`; `SO(4)` tables `V_6=(0,234,0,569,0,677,0)`, `V_6big=(0,403,0,950,0,1113,0)`, `V_6bos=(0,306,0,721,0,843,0)`, `V_5[0]=28`; `I(1)=1`, `I(chi_{V6})=7` | 4 PASS |
| Rational interval | Machin formula with 60+60 exact rational alternating-series terms: `pi in (3.14159265358, 3.14159265360)`, `pi^2 in (9.8696044010, 9.8696044012)`, width `<10^{-40}`; certifies `2 pi^2 > 0` and `pi^2/4 > 0` (nonzero `d_C=7` residue `2 pi^2 delta` and `d_C=5` contact residue `(pi^2/4) Delta delta`) | 3 PASS |
| Source fidelity | Line-locked assertions on sec07.tex, sec01.tex, companion_sec07.tex, ledger.tex and the frozen campaign statement (23 checks, including the four errata) | 23 PASS |
| Dependency graph | 14-node/16-edge acyclic graph; roots of `(I2)` are `{I1, I1_EXT, EXACT_SUB, ROPE_SUB}`; each of `ROPE_SUB`, `EXACT_SUB`, `I1_EXT` is a single-node cut; Ward/F3, scalar E1, scalar Wightman, `E`, coordinate E4 and mass gap are not ancestors of `(I2)`/`(FT)`; `E1_scalar` needs Ward/F3 and `E`; E4 and mass gap need `E` only; `I1` reaches Ward/F3 only through `(I2)` (unfolding only) | 9 PASS |
| Corruption controls | 10/10 finding-object mutations rejected (dim 500→780, 889→1373/888, order-zero 0→53, threshold `kappa<2`→`kappa<1`, exponent formula→`1+kappa`, power-neutrality→false, stale-kill refutation→false, L-refutation→false, Lean bridge→false) plus numeric, formula, source, interval, DAG-cycle and gamma-relation mutations rejected | 11 PASS |

**Total: 79 PASS, 0 FAIL.** The O(4) multiplicity 120 is cited from prior exact character work and was not independently recomputed in this audit; B4 and SO(4) are independently recomputed.

## 4. Circularity and scope audit

The conditional chain is acyclic: `(SD), (LF), h>=h_F` and `(IB)` imply `(FT)` and then the Ward identity/stress tensor on scalar-sector probes; adding `E` gives scalar O(4) covariance; adding `E` and the OS Hilbert space gives scalar Wightman reconstruction. Unfolding `(IB)` runs through `(I1)`, extended `(I1)`, exact coincident subtraction of `{0,4,5}` and the residual `R_nu`-frame OPE `(ROPE)`, all open and independent of Ward/F3, scalar E1, scalar Wightman, E4 or the mass gap. Adding an edge from Ward/F3 back to `(IB)` creates a cycle and is rejected by the verifier. Forbidden circular moves: citing the stress tensor/Ward identity or scalar E1/Wightman/E4/mass gap to prove `(I2)` or `(FT)`.

Toy-to-Wilson leaks blocked: (i) finite `B4`/`SO(4)` character counts are kinematic and do not prove dynamical Wilson OPE coefficients or subtraction; (ii) no finite-dimensional or abstract model can satisfy the actual Wilson `(SD)`, `(LF)`, `h>=h_F`, volume-uniform cutoff-cumulant hypotheses, so no toy counterexample may be called an actual-Wilson counterexample; (iii) the Ward identity is conditional on `(I2)` and holds only on scalar-sector probes, not frame lists, not sharp-time fields, and not all-field Wightman reconstruction; (iv) `(I2)`/Ward/F3 is not an ancestor of the Smith seed `E`, mass gap, or `(H2)`/`H1`/`BP_loc`; it reaches only the Wightman/Clay branch; full Clay needs `E` plus the defect leaf and frame leaves.

## 5. Open status

Actual 4D SU(2) Wilson `(I2)` remains **OPEN**. In particular open: the residual `R_nu`-frame OPE with exact coincident subtraction of `d_C<=5` channels (`sigma<2`), `(I1)` and extended `(I1)`, exact actual-Wilson coincident subtraction, dynamical first-order `m=1` coefficient vanishing/subtraction, any numerical or `h`/dictionary-uniform value of `C_{pi,eta}` (none is given in the source), `E`, actual Ward/F3, frame covariance, full Wightman reconstruction, mass gap, and the Clay problem.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
