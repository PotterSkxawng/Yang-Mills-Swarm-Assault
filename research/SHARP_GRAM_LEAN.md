# Sharp rational Gram closure and optimizer threshold: Lean 4 kernel-checked core

**Subject:** production Lean 4 formalization of the sharp scalar Gram closure
`C_B^*(n) = (1 + K0/n)(1 + r K1/(n - K1))`, its exact first-order expansion,
sharpness witness, the `4x`-sharper optimizer threshold
`K1* = n0(1-a)^2/(4(1+a))`, and dyadic tower summability.

**Public files:** `lean/YM/SharpGram/Core.lean`, `lean/YM/SharpGram/AxiomAudit.lean`,
`research/SHARP_GRAM_AXIOM_AUDIT.txt`, `research/SHARP_GRAM_CHECKS.py`.

## 0. Headline results

1. **Production Lean module, kernel-checked.** `lean/YM/SharpGram/Core.lean`
   contains 39 theorems, compiles exit 0 under `leanprover/lean4:v4.37.0-rc2`
   with **zero warnings**, imports only Lean core plus the public rational
   block-algebra and dyadic-tower cores, and has no `sorry`, `admit`, `axiom`,
   `native_decide`, `unsafe`, `implemented_by`, `extern`, or `opaque`.
2. **Full axiom audit.** `AxiomAudit.lean` prints `#print axioms` for every one
   of the 39 theorems. All 39 depend only on
   `[propext, Classical.choice, Quot.sound]`: zero `sorryAx`, zero
   `Lean.ofReduceBool`/`trustCompiler`. Full log in
   `research/SHARP_GRAM_AXIOM_AUDIT.txt`.
3. **Sharp Gram closure formalized (39-theorem core).** For every rational
   2x2 block with `D > 0`, `S = A - C^2/D > 0`, `Bc >= 0`, `m > 0`, `K0,K1 >= 0`,
   `n > K1`, and margins `alpha <= u - m`, `beta0 <= 1 + K0/n`,
   `kappa <= K1/n`, the theorem `gramCB_le_sharp` proves
   `gramCB <= (1 + K0/n)(1 + (u/m) K1/(n - K1))`, and `gramPSD_sharp` proves
   the corresponding Gram PSD statement. Only `n > K1` is needed for this form;
   no `K0 + 2K1 <= n` hypothesis is used.
4. **Exact identities and strict improvement.** `cSharp_eq_alt` gives the
   equivalent form; `cSharp_first_order` proves
   `n(cSharp - 1) = (K0 + rK1) + r(K0 + K1)K1/(n - K1)` with `r = u/m`;
   `cSharp_antitone` proves monotonicity in `n`; `cSharp_le_old` proves
   `cSharp <= 1 + (K0 + 2K1 + 4rK1)/n` whenever `n >= K0 + 2K1`.
5. **Exact rational extremizer.** `extBlock = [[9/100, 1/10], [1/10, 10/9]]`
   with `Bc = 99/1000` has `S = 81/1000`, `alpha = 1`, `beta0 = 11/10`,
   `kappa = 1/10`, `beta = 11/9`, `deltaSq = 11/90`, and `gramCB = 77/60`.
   The sharp bound equals `77/60` exactly, while the older constant is `19/10`;
   `ext_gram_threshold` proves `gramPSD Bc 3 CB` iff `77/60 <= CB` for `CB > 0`.
6. **`4x` optimizer threshold.** The sharp boundary/interior threshold is
   `K1starSharp n0 a = n0(1-a)^2/(4(1+a))`; `K1starSharp_eq_four_mul_old`
   proves it equals four times the earlier `n0(1-a)^2/(16(1+a))`.
   `optDerivSharp_threshold_iff` proves the exact equivalence with the
   derivative-numerator sign at `u0 = 1+a`, `m = 1-a`;
   `opt_boundary_dominates_sharp` proves boundary dominance for every
   `m >= 1-a`; `optKinf_boundary` and `optKinf_stationary_identity` give the
   exact boundary value and stationary identity.
7. **Sharp dyadic summability.** `sharp_tower_product_le` proves that along
   `n_j = n0 * 2^j`, when `2K1 <= n0`, `2K0 < n0`, `4rK1 < n0`, any sequence
   `CB_j <= cSharp K0 K1 r n_j` has
   `prod_{j<J} CB_j <= (n0/(n0 - 2K0)) * (n0/(n0 - 4rK1))` for every `J`.
8. **Pure-stdlib independent checks.** `research/SHARP_GRAM_CHECKS.py` reproduces
   every identity, the extremizer, threshold, boundary dominance, stationary
   identity and a tower sample in exact `fractions.Fraction` arithmetic, scans
   the Lean source for forbidden tokens, and audits the axiom log:
   **224 PASS / 0 FAIL**.
9. **Scope.** All formalized statements are exact finite-rational algebra under
   their stated hypotheses. The abstract Hilbert-space operator lemma
   `delta^2 <= alpha*beta*kappa` is not formalized at operator level; its scalar
   2x2 specialization is the identity formalized here. No actual 4D SU(2)
   Wilson estimate, mass-gap theorem, or continuum claim is proved.

## 1. Formal statement of the sharp closure

Let `B : Block2` be the rational block `[[A,C],[C,D]]`, with
`S = A - C^2/D`, `alpha = A/(D*S)`, `beta0 Bc = Bc/A`,
`kappa = C^2/(A*D)`, `beta Bc = Bc/S`,
`deltaSq Bc = Bc*C^2/(D^2*S^2)`, and
`gramCB Bc CA = beta Bc + deltaSq Bc/(CA - alpha)`.

The main theorem in `lean/YM/SharpGram/Core.lean` is:

```
theorem gramCB_le_sharp {B : Block2} {Bc CA0 m K0 K1 n : Rat}
    (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 <= Bc)
    (hm : 0 < m) (hK0 : 0 <= K0) (hK1 : 0 <= K1)
    (hn : 0 < n) (hK1n : K1 < n)
    (halpha : B.alpha <= CA0 - m)
    (hbeta0 : B.beta0 Bc <= 1 + K0 / n)
    (hkappa : B.kappa <= K1 / n) :
    B.gramCB Bc CA0 <= cSharp K0 K1 (rOf CA0 m) n
```

with `rOf u m = u/m` and
`cSharp K0 K1 r n = (1 + K0/n)(1 + r*K1/(n-K1))`. The companion
`gramPSD_sharp` proves
`B.gramPSD Bc CA0 (cSharp K0 K1 (rOf CA0 m) n)` using the same hypotheses.

Supporting exact identities:

- `cSharp_eq_alt`:
  `cSharp K0 K1 r n = (1+K0/n)(1+(r-1)K1/n)/(1-K1/n)` for `n != 0`, `n-K1 != 0`.
- `cSharp_first_order`:
  `n*(cSharp - 1) = (K0 + r*K1) + r*(K0+K1)*K1/(n-K1)`.
- `cSharp_antitone`: `n1 <= n2`, `K1 < n1` implies `cSharp n2 <= cSharp n1`.
- `cSharp_le_old`: for `n >= K0 + 2K1`, `K1 < n`, `K0,K1,r >= 0`,
  `cSharp K0 K1 r n <= cOld K0 K1 r n := 1 + (K0 + 2K1 + 4rK1)/n`.
- `cOld_eq_optK_form`: with `r = CA0/m`,
  `cOld K0 K1 r n = 1 + (K0 + 2K1 + 4*CA0*K1/m)/n`, matching the earlier
  closure constant exactly.
- `cSharp_pos`, `one_le_cSharp`, `rOf_pos`, `one_lt_rOf`,
  `ratio_one_sub_mono`: sign and monotonicity support lemmas.

## 2. Sharpness witness (exact rational equality)

`extBlock` and `extBc` in the Lean module are:

| Quantity | Exact value |
|---|---:|
| `A, C, D` | `9/100`, `1/10`, `10/9` |
| `Bc` | `99/1000` |
| `S` | `81/1000` |
| `alpha` | `1` |
| `beta0 Bc` | `11/10` |
| `kappa` | `1/10` |
| `beta Bc` | `11/9` |
| `deltaSq Bc` | `11/90` |
| `gramCB Bc 3` | `77/60` |
| `cSharp 1 1 (rOf 3 2) 10` | `77/60` |
| `cOld 1 1 (rOf 3 2) 10` | `19/10` |

Theorems `ext_S`, `ext_alpha`, `ext_kappa`, `ext_beta0`, `ext_beta`,
`ext_deltaSq`, `ext_gramCB`, `ext_cSharp`, `ext_cOld`, `ext_attains_cSharp`,
`ext_sharp_strict_old`, `ext_gramPSD`, `ext_gram_threshold` certify all entries,
equality in the sharp closure, strict improvement `77/60 < 19/10`, and the exact
threshold `gramPSD Bc 3 CB <-> 77/60 <= CB` for every `CB > 0`.

## 3. Optimizer algebra and the `4x` threshold

Definitions in the Lean module:

- `Kinf K0 K1 r = K0 + r*K1`.
- `optKinf K0 K1 u0 m = K0 + K1 + K1*u0/m`.
- `optDerivSharp n0 K1 u0 m = 2*K1*u0*(u0+m) - n0*m^2`.
- `K1starSharp n0 a = n0*(1-a)^2/(4*(1+a))`.
- `K1starOld n0 a = n0*(1-a)^2/(16*(1+a))`.

Proved theorems:

- `optDerivSharp_boundary`: `optDerivSharp n0 K1 (1+a) (1-a) =
  4*(1+a)*K1 - n0*(1-a)^2`.
- `optDerivSharp_threshold_iff`: for `n0 > 0`, `1+a > 0`,
  `optDerivSharp n0 K1 (1+a) (1-a) <= 0 <-> K1 <= K1starSharp n0 a`.
- `K1starSharp_eq_four_mul_old`: `K1starSharp n0 a = 4 * K1starOld n0 a`.
- `K1starSharp_two_zero`: `K1starSharp 2 0 = 1/2`;
  `K1starOld_two_zero`: `K1starOld 2 0 = 1/8`.
- `optKinf_boundary`: for `1-a != 0`,
  `optKinf K0 K1 (1+a) (1-a) = K0 + 2*K1/(1-a)`.
- `optKinf_eq_Kinf`: for `m != 0`,
  `optKinf K0 K1 u0 m = Kinf K0 K1 ((u0+m)/m)`.
- `optDerivSharp_stationary_iff`: `optDerivSharp n0 K1 u0 m = 0 <-> m^2 =
  (2*K1*u0/n0)*(u0+m)` for `n0 != 0`, `m != 0`.
- `opt_boundary_dominates_sharp`: for `0 <= a < 1`, `n0 > 0`, `K1 >= 0`,
  `K1 <= K1starSharp n0 a`, `1-a <= m`, one has
  `optDerivSharp n0 K1 (1+a) m <= 0`.
- `optKinf_stationary_identity`: if `n0,u0,m > 0` and
  `m^2 = (2*K1*u0/n0)*(u0+m)`, then
  `2*optKinf K0 K1 u0 m/n0 = 2*K0/n0 + m/u0`.
- `sq_le_self_of_zero_one`: `0 <= x <= 1` implies `x^2 <= x`.

## 4. Dyadic tower summability with the sharp closure

`kappa_le_two_kappa` proves `K1/(n-K1) <= 2*K1/n` when `0 < n`, `K1 >= 0`,
`2*K1 <= n`. `cSharp_le_split` then proves

```
cSharp K0 K1 r n <= (1 + K0/n) * (1 + 2*r*K1/n)
```

under the same condition. Combining this with the public dyadic product bound
gives `sharp_tower_product_le`:

```
theorem sharp_tower_product_le {n0 K0 K1 r : Rat}
    (hn0 : 0 < n0) (hK0 : 0 <= K0) (hK1 : 0 <= K1) (hr : 0 <= r)
    (h2K1 : 2 * K1 <= n0)
    (h2K0 : 2 * K0 < n0) (h4rK1 : 4 * r * K1 < n0)
    {CB : Nat -> Rat} (hCB0 : forall j, 0 <= CB j)
    (hCB : forall j, CB j <= cSharp K0 K1 r (n0 * pow2 j)) (J : Nat) :
    prod CB J <= (n0 / (n0 - 2 * K0)) * (n0 / (n0 - 4 * r * K1))
```

This replaces the old `(1 + (K0 + 2K1 + 4rK1)/n_j)` per-level constant in the
rational consumer chain with the sharp constant while retaining only
`2K1 <= n0` for the split and the stated small-constant summability conditions.

## 5. Red-team and statement-fidelity audit

- **Old threshold versus sharp threshold.** The public earlier core proves the
  optimizer threshold `n0(1-a)^2/(16(1+a))`. The new module proves
  `K1starSharp = 4 * K1starOld` under the same rational conditions, and the
  threshold equivalence uses the exact derivative numerator
  `2*K1*u0*(u0+m) - n0*m^2`. No factor mismatch remains: at `n0=2, a=0`,
  `K1* = 1/2`, versus old `1/8`.
- **Hypothesis audit.** `gramCB_le_sharp` and `gramPSD_sharp` require only
  `n > K1` (plus positivity and margins); they do not silently use
  `K0 + 2K1 <= n`. That stronger condition appears only in the comparison
  theorem `cSharp_le_old`, matching the stated algebra.
- **Comparison algebra.** The difference numerator in `cSharp_le_old` is
  `K1 * (n*(2+3r) - r*K0 - (2+4r)*K1)`, which is nonnegative when
  `n >= K0 + 2K1`; this is proved explicitly rather than assumed.
- **Boundary dominance sign.** `opt_boundary_dominates_sharp` does not assume
  the conclusion: it derives from `K1 <= K1starSharp` that
  `4(1+a)K1 <= n0(1-a)`, uses `(1-a)^2 <= 1-a` on `0 <= a < 1`, and factors the
  derivative difference exactly.
- **No hidden axioms or unsound shortcuts.** Source scan over code (comments
  stripped) finds zero forbidden tokens; axiom log contains only standard
  axioms for all 39 theorems; compile log is exit 0 with no warnings.
- **Formalization boundary.** This is a scalar/rational block core. It does not
  formalize the abstract Hilbert-space operator inequality
  `delta^2 <= alpha*beta*kappa` (used mathematically in the campaign
  derivation) nor any gauge measure. The exact scalar identity
  `deltaSq = alpha*beta*kappa` was already proved in the public core and is
  reused here. No statement in this module mentions or proves 4D SU(2) Wilson
  mass gap or continuum existence.

## 6. Consumer bridge

**Conditional consumer usage.** Suppose at dyadic scales `n_j = n0 * 2^j` each
scalar block `B_j` satisfies `alpha_j <= CA0 - m`,
`beta0_j <= 1 + K0/n_j`, `kappa_j <= K1/n_j`, with fixed `u = CA0`, `r = u/m`,
`m > 0`, `0 <= K0,K1`, and `n0 > K1`. Then `gramPSD_sharp` gives
`gramPSD B_j Bc CA0 (cSharp K0 K1 r n_j)` at every level. If additionally
`2K1 <= n0`, `2K0 < n0`, and `4rK1 < n0`, then `sharp_tower_product_le`
bounds the full product by `(n0/(n0-2K0)) * (n0/(n0-4rK1))`. This is a strictly
sharper rational input to the block-averaging consumer than the earlier
`K0 + 2K1 + 4rK1` closure and old `1/16` threshold. The measure-side inputs
(uniform per-level margins for the actual Wilson or intermediate non-Wilson
laws) remain unproved and are not supplied by this module.

## 7. Reproduction

From the public repository root:

```sh
python3 research/SHARP_GRAM_CHECKS.py
```

Expected tail: `SUMMARY PASS=224 FAIL=0`.

For a fresh kernel check (Lean 4.37.0-rc2; the module imports only Init
transitively):

```sh
cd lean
lake env lean YM/SharpGram/AxiomAudit.lean
```

Every `#print axioms` line must read
`depends on axioms: [propext, Classical.choice, Quot.sound]`.

## 8. Credits and provenance

The module builds on the public rational block-algebra and dyadic-tower Lean
cores in this repository and on the campaign's sharp block-inequality and
optimizer algebra. No external code was copied or imported; no external Lean
replay was required for this module. Pure-stdlib verification uses only
`fractions.Fraction`, `hashlib`, `os`, and `re`.

## Labels

`PROVED`: the 39 Lean theorems (kernel-checked finite-rational statements under
their explicit hypotheses, with all 39 axiom audits standard and no `sorry`).
`PROVED-CONDITIONAL`: the block-averaging consumer usage in Section 6,
conditional on uniform per-level margins and measure-side inputs.
`OPEN`: all actual 4D SU(2) Wilson margin/Gram estimates, mass gap, continuum
existence, and any abstract Hilbert-space operator formalization.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
