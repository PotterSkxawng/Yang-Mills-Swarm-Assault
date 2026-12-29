# Stress-sector-resolved first-order weight-6 channel multiplicities and the exact boundary of the Yang-Mills input `(I2)`

**One-line summary.** Exact character computations over `B4`, `SO(4)` and `O(4)` split the first-order weight-6 channel multiplicity of the actual gauge-invariant dictionary by stress-tensor sector: `889 = 588 + 301 = 522 + 66 + 301` (`B4`), `234 = 118 + 36 + 80` (`SO(4)`), `120 = 61 + 19 + 40` (`O(4)`). Every sector - including the traceless symmetric spin-2 stress-tensor sector (`61/118/522`) - is nonzero, so no Lorentz refinement or stress-ansatz decomposition can kill the first-order `d_C=6` channel; the stress-ansatz coefficient space is `3 = 2 + 1` (`B4`), `3 = 1 + 2` (`SO(4)`), `2 = 1 + 1` (`O(4)`). The corrected full-source boundary is `sigma_fixed(kappa,theta) = max(1,kappa) - theta`, i.e. `kappa < 2` at `theta = 0`; the stale `sigma = 1, kappa < 1` boundary is superseded, and the actual 4D `SU(2)` Wilson increment-birth input remains **OPEN** with exact minimal missing lemma `ROPE-SUB`.

## Scope

This is exact finite representation theory and exact rational algebra. It proves no analytic estimate for 4D `SU(2)` Wilson lattice Yang-Mills and promotes no finite, model-class, or conditional result to an actual-Wilson theorem. The increment-birth input `(I2)` is an assumption of the conditional continuum theorem, not a proved theorem.

## 1. Weight-6 dictionary and first-order channel

The actual weight-6 dictionary of gauge-invariant covariant-letter functions is
`V_6 = Lambda^3(L^2) + (L^2 (x) J_4) + Sym^2(DF)`, with dimensions `20 + 270 + 210 = 500`, where `L^2 = Lambda^2 R^4` (`dim 6`), `DF = (R^4 (x) L^2)/Lambda^3 R^4` (`dim 20`), `J_4 = S_(3,1) R^4` (`dim 45`), and the frame space is `V_4 = Sym^2(L^2)` (`dim 21`). The ambient space has `dim 780` and the bosonic quotient `dim 590`.

The first-order (`m=1`, weight `w=6`) channel space is `Hom_G(S_1,V_6)` with `S_1 = Sym^1 R^4 (x) R^4 (x) V_4`. Exact character inner products over the 384 signed permutation matrices give `Hom_{B4}(S_1,V_6) = 889` (ambient `1373` and bosonic `1048` are not actual multiplicities); Weyl integration and twisted-character decomposition give `Hom_{SO(4)}(S_1,V_6) = 234` and `Hom_{O(4)}(S_1,V_6) = 120`.

## 2. Sector-resolved multiplicities (new)

Decompose `R^4 (x) R^4 = Sym^2 R^4 + Lambda^2 R^4` and `Sym^2 R^4 = Sym^2_0 R^4 + 1` (traceless symmetric spin-2 plus trace). Then:

| First-order weight-6 channel domain | `B4` | `SO(4)` | `O(4)` |
|---|---:|---:|---:|
| Total `S_1 = Sym^1 R^4 (x) R^4 (x) V_4` | **889** | **234** | **120** |
| Symmetric stress sector `Sym^2 R^4 (x) V_4` | 588 | 154 | 80 |
| - traceless symmetric spin-2 `Sym^2_0 R^4 (x) V_4` | **522** | **118** | **61** |
| - trace / scalar `1 (x) V_4 = V_4` | **66** | **36** | **19** |
| Antisymmetric `Lambda^2 R^4 (x) V_4` | **301** | **80** | **40** |

All three stress sectors are nonzero under all three groups. In particular, the earlier explicit channel witness built from the antisymmetric contraction `T_{αν} - T_{να}` populates only the `Lambda^2` sector (`301/80/40`); the traceless symmetric spin-2 stress-tensor sector alone carries `522` `B4`-equivariant, `118` `SO(4)`-equivariant and `61` `O(4)`-equivariant first-order weight-6 channels. Therefore no proof that the actual first-order `d_C=6` coefficient vanishes can come from `O(4)`/Lorentz symmetry, stress-tensor symmetry or tracelessness, or any linear decomposition of the stress ansatz.

Without the frame-space factor the character counts are: `Hom(Sym^2 R^4,V_6) = 37/21/12 = (31+6)/(14+7)/(8+4)`, `Hom(Lambda^2 R^4,V_6) = 11/6/3`, `Hom(1,V_6) = 6/7/4` for `B4`/`SO(4)`/`O(4)`.

## 3. First-order stress-ansatz coefficient space

The space of equivariant maps `tau: Sym^2 R^4 -> V_4` (the coefficient space of the Ward stress ansatz `T_{μν} = x A_{μν} + y delta_{μν} A_{ρρ} + z delta_{μν} S`) splits as:

| `Hom_G(Sym^2 R^4, V_4)` | `B4` | `SO(4)` | `O(4)` |
|---|---:|---:|---:|
| Total | **3** | **3** | **2** |
| traceless symmetric `Sym^2_0 R^4 -> V_4` | 2 | 1 | 1 |
| trace `1 -> V_4` | 1 | 2 | 1 |
| `Hom_G(Lambda^2 R^4, V_4)` | 0 | 0 | 0 |
| `Hom_G(R^4, V_4)` (order zero) | 0 | 0 | 0 |

Thus the "first-order stress coefficient" is a finite-dimensional kinematic coefficient space (3-dimensional under `B4`, decomposing as 2 traceless + 1 trace) and not a single dynamical number; the actual-Wilson OPE coefficient is a separate open object. The order-zero selections `Hom(Lambda^2 R^4,V_4) = 0` and `Hom(R^4,V_4) = 0` hold in every group.

## 4. Exact channel boundary and adjudication

With `a = L^{-N}`, `s_j = a L^j`, and `p = m+d-w-kappa`, the exact raw per-channel term is `Raw_m = a^{w-7+theta} L^m sum_{j=0}^{N-1} s_j^p`, giving `sigma_m(w,d;kappa,theta) = max(7-w-theta, 7-m-d+kappa-theta)` with a critical logarithm iff `m+d = w+kappa`.

After exact `{0,4,5}` subtraction of the full parity-truncated Ward source `(m,w) = (0,7),(1,6),(2,7)`:

- `sigma_fixed(kappa,theta) = max(1,kappa) - theta`; at `theta = 0`, `sigma_fixed < 2` iff **`kappa < 2`**.
- `eta_max = min(1, 2 - max(1,kappa))`, positive exactly for `kappa < 2` (`(0,1)` for `0 <= kappa <= 1`, `(0,2-kappa]` for `1 < kappa < 2`).
- `kappa < 1` is only a sufficient subrange of the stale, Taylor-order-dropped `m=0` formula. Exact witness at `kappa = 3/2`, `L = 16`: `Raw_1(6,6) = (64/3)(a^{-3/2} - a^{-1})`, so the true exponent is `3/2` while the stale formula gives `5/2`.
- Removing `d_C = 6` alone is **power-neutral**: the retained `m=1, d >= 8` channels keep `1 - theta` and `(m=0,d=7)` keeps `kappa - theta`. Removing the whole `m=1` order lowers raw `sigma` to `kappa - theta`, but the threshold remains `kappa < 2` via the nonzero `(m=0,d=7)` channel. Only removing both `T = 2` families raises the threshold (to `kappa < 4` when `{0,4,5,6,7}` is subtracted).
- Sharp `kappa = 2` wall: every fixed `eta > 0` fails (`Q_0 = L^{1+N eta}` grows), while `eta_N = 1/N` succeeds with exact `sup_j Q_j = L^2` for every `N`.

**Verdict.** The `d_C = 6`-vanishing branch of the kill test is refuted in every stress sector (`889/234/120` and `522/66/301`, `118/36/80`, `61/19/40` are nonzero) and removing `d_C = 6` is power-neutral, so that branch is deleted as spurious under the full kill test. The only live branch is a proof of the actual-Wilson increment-birth bound `(IB)`, which is not achieved: the finite-probability identity `Cov(F,D_j) = E[A_j D_j] = E[Cov_{Q_j}(B_j,H_j)] = E[A_j H_j]` is exact algebra and does not imply the uniform actual-Wilson bound. The actual 4D `SU(2)` Wilson `(I2)` input remains **OPEN** with exact minimal missing lemma `ROPE-SUB` (residual `R_ν`-frame OPE with exact coincident subtraction of dimension-`<=5` channels and post-subtraction `sigma < 2`).

## 5. Verification

A self-contained pure-standard-library exact certificate performs 70 checks with 0 failures and rejects 18/18 deliberate corruption mutations; it covers: the `B4` character table over all 384 signed permutations (`dim V_6 = 500`, `889`, `1373`, `1048`, sector splits, stress ansatz, order-zero zeros), the `SO(4)` Weyl-integration and `O(4)` twisted-character tables (`234/120`, sector splits, stress ansatz), the exact rational boundary (`sigma_m`, `sigma_fixed`, threshold `kappa<2`, `kappa=3/2` exact witness, power-neutrality, whole-`m=1` removal, `eta_max`, `kappa=2` wall), and the corruption controls. Totals match earlier independent exact computations of the same weight-6 dictionary; the sector-resolved numbers are new and satisfy all decomposition sums (`588+301=889`, `118+36+80=234`, `61+19+40=120`, `522+66=588`, `61+19=80`).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
