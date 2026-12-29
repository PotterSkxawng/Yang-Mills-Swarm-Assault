# Adversarial audit of the Yang-Mills stress-tensor input `(I2)`: exact weight-6 channel, first-order stress coefficient, and corrected boundary

**One-line summary.** An independent exact recomputation from the defining tensors confirms the weight-6 gauge-invariant dictionary dimension `500`, the actual first-order multiplicity `889 = 36 + 473 + 380` (ambient `1373` and bosonic `1048` are not actual), an independent `SO(4)` multiplicity `234`, a nonzero finite first-order stress coefficient (`C6 = 6`, `A4 = 3`), and the corrected full-source boundary `sigma_fixed(kappa) = max(1,kappa)` with exact threshold `kappa < 2`; removing the `d_C=6` channel alone is power-neutral, the stale `kappa < 1` boundary and its associated kill-test branch are flagged as superseded, and the actual 4D SU(2) Wilson input remains **OPEN** with exact minimal missing lemma `ROPE-SUB`. 81 exact checks pass, 0 fail, and 13/13 deliberate corruptions are rejected.

## Scope

This is an exact finite representation-theory, rational-algebra, finite-tensor, and source-fidelity audit. It proves no analytic estimate for 4D SU(2) Wilson lattice Yang-Mills and promotes no finite, toy, model-class, or conditional result to an actual-Wilson theorem. The increment-birth input `(I2)` is an assumption of the conditional continuum theorem, not a proved theorem.

## 1. The audited statement

Smith (`sec07.tex`, Proposition 8.35, lines 2098-2109), under `(SD)`, `(LF)` and `h >= h_F`, assumes the increment-birth bound

```
(IB)  |Cov_{mu_a}(F_pi, D_j)| <= C_{pi,eta} ||chi||_{C^3} L^{(1+eta)(j-N)} ||I_j||_j / ||chi||_inf,
      0 <= j < N,  eta in (0,1) fixed,  at chi=0 read by linearity,
```

and derives the frame-transport condition `(FT)`. The constant `C_{pi,eta}` may depend on `G, rho, L, h`, fixed trajectory/dictionary data, probe `pi` and fixed `eta in (0,1)`; it is uniform only in `0 <= j < N`, the cutoff `N`, and the lattice volume - not in `L` (`sec07.tex` lines 35-37). Remark 8.36 (`sec07.tex` lines 2430-2469) gives the equivalent residual-OPE route: after exact coincident subtraction of all dimension-`<=5` channels, a bound `C_pi a^{-sigma}(1+log(1/a))^Q` with `sigma < 2` on the connected pairing of the weight-7 residual `R_nu` with a probe implies `(IB)` with `gamma = 1+eta > 1` (`gamma = 3 - sigma`). The remark states explicitly that this is **not proved**: the OPE dictionary does not contain `R_nu`, and the OPE theorem itself takes input `(I1)` (lines 2466-2468). In the official Lean companion, Proposition 8.35 and the Ward theorem are status `bridge`, with extra inputs `hid` and `hMzU` and 19 Ward-data hypotheses; Remark 8.36 is not used by the main theorem.

## 2. Independent exact weight-6 calculation

Over all 384 signed `4x4` permutation matrices (`B4`), direct signed-permutation traces on explicit monomial bases give:

| Quantity | Exact value |
|---|---:|
| `dim V_6 = dim [Lambda^3(L^2) + L^2 (x) J_4 + Sym^2 DF]` | `500 = 20 + 270 + 210` |
| ambient `dim V_{6,big}` / bosonic `dim V_{6,bos}` | `780` / `590` |
| differentiated-Bianchi relation rank in 60-dim `Sym^2 R^4 (x) L^2`; quotient `J_4` | `15`; `dim 45` |
| `Hom_{B4}(S_m, V_6)`, `m = 0..4` | `(0, 889, 0, 4413, 0)` |
| first-order split | `889 = 36 + 473 + 380` |
| ambient / bosonic tables, `m = 0..4` | `(0, 1373, 0, 6841, 0)` / `(0, 1048, 0, 5202, 0)` |
| `Hom(S_0,V_5)` / `Hom(S_1,V_5)` | `53` / `0` |
| `Hom(S_1,V_4)` / `Hom(S_1,1)` | `40` / `3` |
| independent `SO(4)` Weyl-integration check `Hom_{SO(4)}(S_m,V_6)`, `m = 0..5` | `(0, 234, 0, 569, 0, 677)` |

The `SO(4)` multiplicity `120` is cited from earlier work and was not independently recomputed here. The actual first-order `m=1,w=6,d_C=6` channel space is **nonzero**; the ambient `1373` and bosonic `1048` are not actual multiplicities.

## 3. Nonzero first-order stress coefficient

In `su(2)` with `[T_a,T_b] = eps_{abc} T_c` and Killing form `<T_a,T_b> = delta_{ab}`, define the constant-curvature witness `F01 = (1,0,0)`, `F12 = (0,1,0)`, `F02 = (0,0,-1)` (all other entries skew or zero), with

```
A4(F) = sum_{mu<nu} <F_{mu nu}, F_{mu nu}>,
C6(F) = sum_{mu,nu,rho} <[F_{mu nu}, F_{nu rho}], F_{rho mu}>.
```

Exact integer evaluation gives `A4 = 3`, `C6 = 6`, distinct-index `B = 6`; `C6(g.F) = 6` under all 384 `B4` signed permutations. Hence `C6` is a nonzero `B4`-invariant scalar vector in `V_6`, and `Hom_{B4}(S_1,1) = 3` yields three independent equivariant maps `S_1 -> V_6` (sharpened to exact `889` by the character computation). **Scope:** this certifies the finite channel space only; the actual-Wilson dynamical coefficient's nonvanishing or subtraction remains open.

## 4. Exact channel boundary

With `a = L^{-N}`, `s_j = a L^j`, `p = m+d-w-kappa`, exact sums give
`Raw_m = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^p` and
`sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta)`, with a critical logarithm iff `m+d = w+kappa`. Verified on 10,206 exact rational grid cases.

After exact `{0,4,5}` subtraction of the full parity-truncated Ward source `(m,w) = (0,7),(1,6),(2,7)`:

- `sigma_fixed(kappa,theta) = max(1,kappa) - theta`; at `theta = 0`, `sigma_fixed = max(1,kappa) < 2` iff **`kappa < 2`**.
- `eta_max = min(1, 2 - max(1,kappa))`; eta window `(0,1)` for `0 <= kappa <= 1` and `(0, 2-kappa]` for `1 < kappa < 2`.
- `kappa < 1` is only a sufficient subrange of the stale, Taylor-order-dropped formula. Exact `kappa = 3/2` witness: `Raw_1(6,6) = 64^N (64/3)(1 - 4^{-N})` for `L = 16`, true `sigma = 3/2 < 2` (stale says `5/2`); `Q_j = 16 s_j^{1/4}` has `max_j Q_j = 8`, and `kappa + eta = 7/4 <= 2` passes the true criterion while the stale `<= 1` criterion rejects it.
- Removing `d_C = 6` alone is **power-neutral**: retained `m=1, d>=8` channels keep `1 - theta` and `(m=0,d=7)` keeps `kappa - theta`. Removing the whole `m=1` order lowers raw `sigma` to `kappa - theta`, but the threshold remains `kappa < 2` from `(m=0,d=7)`.
- At `kappa = 2` the fixed-`eta` window is empty; `eta_N = 1/N` gives exact maximal ratio `L^2 = 256` at `j=0`; `kappa = 2 + 1/4` fails even for `N`-dependent `eta_N = 1/N`.
- Weight-6 double-count erratum confirmed: hypothetical order-zero `w=6,d=6,kappa=0` gives `Raw = a^{-1} N` (lattice term `beta_N a log(1/a)/log L`, `sigma = 1`, critical log), while the actual first-order `w=6,d=6` channel gives `Raw = a^{-1} L(1-a)/(L-1)` (lattice term `O(beta_N a)`, `sigma = 1`, log-free) - not `O(beta_N)` / `sigma = 2`.

## 5. Errata and audit verdicts

1. **Stale kill-test branch.** The frozen opening description's clause "vanishing first-order `d_C=6` coefficient" is vacuous against the corrected boundary: the actual multiplicity is `889 > 0` and `d_C = 6` removal alone is power-neutral. No kill or closure can follow from it; the spurious clause is deleted rather than counted as closure. The only live success branch is a proof of the actual-Wilson increment-birth identity via `ROPE-SUB`.
2. **Stale `sigma = 1, kappa < 1` boundary.** Superseded by `sigma_fixed(kappa) = max(1,kappa)`, threshold `kappa < 2`; lines retaining `kappa < 1` as the exact boundary are erroneous.
3. **Non-load-bearing witness-list erratum.** Earlier reports list `(m,w,d) = (2,7,7)` among the `T_min = 2` per-step tolerance witnesses; exact `m+d-5 = 4` for `(2,7,7)`. The binding witnesses are `(1,6,6)` and `(0,7,7)`. Constants `T_min = 2`, `sigma_fixed`, `kappa < 2`, `eta_max` are unchanged.
4. **Source-quantifier confirmations.** `L` is fixed and constants are not `L`-uniform; `C_{pi,eta}` is uniform only in `j, N`, volume. Lean status is `bridge`, with `hid`/`hMzU` and 19 Ward-data hypotheses; `(I2)` remains an unproved input.
5. **Scope.** No circular derivation of `(IB)` was found. Finite-probability covariance identities are exact algebra but do not prove actual-Wilson `(IB)`. Any claim that finite character counts, jet ranks, rational channel algebra, or conditional reductions close the actual-Wilson atom is a scope error.

## 6. Remaining open problem

The actual 4D SU(2) Wilson stress-tensor input `(I2)/(IB)` remains **OPEN**. Its exact minimal missing lemma is `ROPE-SUB`: the residual `R_nu`-frame operator product expansion with uniform remainder, exact coincident subtraction of all dimension-`<=5` channels (`{0,4,5}`, connected `{4,5}`), and post-subtraction bound `C_pi a^{-sigma}(1+log(1/a))^Q`, `sigma < 2` (equivalently floor `kappa_eff < 2`). Sufficient cut set: `{I1_EXT, OPE_EXT, SUB, FLOOR}`. Actual dynamical vanishing/subtraction of the first-order `m=1` coefficient, Ward/F3, scalar/frame E1, Wightman reconstruction, `E`, mass gap, and Clay remain open. No actual-Wilson theorem or counterexample is claimed.

## 7. Verification

The audit script is deterministic pure Python 3 standard library, reads only primary-source excerpts read-only, and reports `PASS=81 FAIL=0 CORRUPTION=13/13`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
