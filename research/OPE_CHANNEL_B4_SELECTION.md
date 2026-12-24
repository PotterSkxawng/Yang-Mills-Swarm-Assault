# B4 selection rule for the residual-frame OPE: d_C=6 channels vanish and the conditional power margin improves to sigma=0

**Campaign C19 (Computation/Certification E4)** · **Companion certificate:** `checks.py` / `checks.log` (pure Python 3 stdlib, deterministic, **781 PASS / 0 FAIL**).

**Labels:** `PROVED` (exact finite representation theory and exact rational algebra), `PROVED-CONDITIONAL` (consumer consequences from explicitly named open inputs), `OPEN` (actual 4D SU(2) Wilson inputs). No actual-Wilson `(I1)`, `(I2)`, `E`, or mass-gap proof is claimed.

---

## 0. Result in one screen

1. **Exact B4 OPE selection rule (`PROVED`).** Let `R^4` be the standard signed-permutation representation of `B_4` (the residual index `nu`), let `V_4 = Sym^2(Lambda^2 R^4)` be the 21-dimensional frame representation (Smith `s05:lem:low`), and let `V_d` be the grade-`d` gauge-invariant local-polynomial dictionary of Smith `s05:def:dictionary`. For the residual-frame OPE channel space `Hom_{B_4}(R^4 (x) V_4, V_d)`:
   ```
   d=0 : 0,    d=4 : 0,    d=5 : 53,    d=6 : 0.
   ```
   The `d=6` vanishing is proved on the ambient 780-dimensional representation `V6big` that surjects onto the actual weight-6 dictionary `V_6` for SU(2) (and also holds if the symmetric cubic colour sector is retained). Hence **no dimension-6 channel exists**, resolving the open `d_C=6` question of the residual-frame OPE.
2. **Upgrade of the channel power margin (`PROVED-CONDITIONAL` on the two named residual-OPE inputs).** With `d_C=0,4,6` automatically forbidden, exact coincident subtraction in the residual-frame OPE needs to remove only the `d_C=5` channel (multiplicity 53). Every remaining channel has `d_C >= 7`. Therefore, after subtraction, the exact channel sum is `O(beta_N a^2 (1+log(1/a))^{P+1})` at lattice scale, i.e. raw exponent
   ```
   sigma = 7 - 7 = 0 < 2   (previously sigma = 1 from the hypothetical d_C=6 channel).
   ```
   The critical `d_C=7` sum is the logarithm `N = log(1/a)/log L`; all `d_C>=8` sums are geometric and bounded by `1/(L^{d_C-7}-1) <= 1/(L-1)`. Consequently `(IB_eta)` holds for **every** `eta in (0,1)`, with per-step ratio `<= C a (1+log(1/a))^P -> 0`.
3. **Weight-loss tolerance doubles (`PROVED` algebra).** If a weighted input supplies only a floor `w >= c s_j^{kappa}` (so the unweighted bound loses `s_j^{-kappa}`), the post-subtraction `d_C=7` term is now harmless for every **`kappa < 2`** (previously `kappa < 1` from `d_C=6`). Exact threshold: choose `eta in (0, min(1, 2-kappa))`; at `kappa=2` the `j=0` ratio grows like `a^{-eta}`. Unremoved `d_C=5` still gives `sigma=2+kappa >= 2`, so `d_C=5` subtraction remains load-bearing.
4. **Consumer chain.** `(H-I1-ext)+(H-OPE-ext)+d_C=5 subtraction => (IB_eta), all eta in (0,1) => (FT1) => (FT) => Ward/stress F3 (no E) => [with E] scalar E1 on D_0 => scalar Wightman reconstruction on H_0`. Nonscalar E1 still needs the extra two-frame `(SD)`, Ward-on-frame-lists and `(AN)` inputs; sharp-time fields and spatial-coincidence contacts remain `OPEN`; actual Wilson `(I1),(I2),E,mass gap` remain `OPEN`.

---

## 1. Exact B4 character computation

Let `B_4` be the 384 signed `4 x 4` permutation matrices. For `g in B_4` put `p_k(g)=tr(g^k)` and
```
chi_R4 = p_1,                      chi_{Lambda^2 R^4} = (p_1^2 - p_2)/2,
chi_{Lambda^3 R^4} = (p_1^3 - 3 p_1 p_2 + 2 p_3)/6,
chi_{DF} = chi_R4 chi_{Lambda^2} - chi_{Lambda^3},         (dim DF = 20)
chi_{V_4} = (chi_{Lambda^2}^2 + chi_{Lambda^2}(g^2))/2,   (dim V_4 = 21)
chi_{V_5} = chi_{Lambda^2} chi_{DF},                       (dim V_5 = 120).
```
For weight 6, every gauge-invariant local polynomial is a partition of the weight into letters of weight `>= 2`: `6 = 2+2+2`, `2+4`, or `3+3` (single-letter terms vanish because `g=[g,g]`, Smith `s05:lem:low`). For SU(2) the symmetric cubic colour invariant vanishes, while the antisymmetric cubic `f^{abc}` is unique, so the cubic-curvature sector is `Lambda^3(Lambda^2 R^4)` (dim 20). With `J4amb = Sym^2 R^4 (x) Lambda^2 R^4` (dim 60; the ambient two-derivative jet space before imposing differentiated Bianchi identities) and `DF` (dim 20),
```
V6big = Lambda^3(Lambda^2 R^4) (+) [Lambda^2 R^4 (x) J4amb] (+) [DF (x) DF],
dim V6big = 20 + 6*60 + 400 = 780.
```
Any gauge-invariant polynomial of weight 6 is a `B_4`-equivariant image of `V6big`; imposing the covariant Bianchi/Ricci identities and the differentiated-Bianchi relations can only quotient `V6big`. Since `B_4` is finite (semisimple), the multiplicity of `R^4 (x) V_4` in the actual `V_6` is at most its multiplicity in `V6big`. (Using the reduced 45-dimensional linear second-jet space `J4 = S_{(3,1)}R^4` gives the same zero; retaining `Sym^3(Lambda^2 R^4)` in place of `Lambda^3` also gives zero.)

The exact inner product is
```
m_d := Hom_{B_4}(R^4 (x) V_4, V_d) = (1/384) sum_{g in B_4} p_1(g) chi_{V_4}(g) chi_{V_d}(g).
```
For `d=6` the only nonzero trace-class contributions are:
```
(p1,p2,p3,p4)        count     sum p1*chi_V4*chi_V6big
( 4, 4, 4, 4)          1                65520
( 2, 4, 2, 4)         16                  384
( 2, 0, 2, 4)         12                  384
(-2, 4,-2, 4)         16                 -384
(-2, 0,-2, 4)         12                 -384
(-4, 4,-4, 4)          1               -65520
```
The total is exactly `0`, so `m_6 = 0`. The same evaluation gives `m_0=0`, `m_4=0`, `m_5=53`. As an independent implementation check, the script reproduces the known table `Hom_{B_4}(Sym^m R^4 (x) R^4, V_4) = (0,3,0,12)` and `Hom_{B_4}(Sym^m R^4 (x) R^4, V_5) = (3,0,26,0)` for `m=0,1,2,3`.

**Theorem (B4 selection).** For the SU(2) gauge-invariant dictionary and the residual vector index `R^4` coupled to the 21-component frame `V_4`, the residual-frame OPE has no channel of dimension `0`, `4`, or `6`; the dimension-5 channel is present with multiplicity `53`. `PROVED`.

---

## 2. Channel power after `d_C=5` subtraction

Assume the residual OPE inputs: `(H-I1-ext)` (Smith `(I1)` for the extended dictionary containing `W_7=a^{-7}R_nu`, lower-mixing partners and frame fields) and `(H-OPE-ext)` (residual-frame OPE remainder `g(r)^n r^{-7-d_B}` and coefficient singularity `|C^C(r)| <= C r^{d_C-11}(1+|log mu r|)^P`). By Section 1 only `d_C=5` among `d_C<=5` is nonzero; subtract it exactly. A remaining channel `d_C>=7` contributes at step `j` (`s_j=a L^j`, `a=L^{-N}`)
```
B_j(d_C) <= C beta_N a^2 s_j^{d_C-7} (1+log(1/s_j))^P,
```
because `s_j^4` cell volume times `s_j^{d_C-11}` singularity times `beta_N a^2` gives `s_j^{d_C-7}`. Summing `j=0,...,N-1`:
- `d_C=7`: `sum_j 1 = N = log(1/a)/log L`, giving `<= C beta_N a^2 N^{P+1} <= C beta_N a^2 (1+log(1/a))^{P+1}`.
- `d_C>=8`, `p=d_C-7>=1`: `sum_j s_j^p = (1-a^p)/(L^p-1) <= 1/(L^p-1) <= 1/(L-1)`.
Thus, for every fixed finite truncation `D`,
```
sum_{7<=d_C<=D} sum_{j<N} B_j(d_C) <= C_D beta_N a^2 (1+log(1/a))^{P+1}.
```
Dividing by the Ward prefactor `beta_N a^2/(2D)` gives raw post-subtraction bound `C_D a^0 (1+log(1/a))^{P+1}`, i.e. **`sigma=0<2`** (one full lattice power better than `sigma=1`). `PROVED-CONDITIONAL`.

**`(IB_eta)` verification.** Smith's producer bound gives `||I_j||_j <= C q_j beta_N a s_j^{-2} ||chi||_infty` with `q_j>=1`. The worst per-step ratio to the `(IB_eta)` right side `C_{pi,eta}||chi||_{C^3} s_j^{1+eta}||I_j||_j/||chi||_infty` is
```
beta_N a^2 (1+log(1/s_j))^P / [beta_N a s_j^{eta-1} q_j]
  = a s_j^{1-eta} (1+log(1/s_j))^P / q_j
  <= a (1+log(1/a))^P -> 0
```
for every `eta in (0,1)` (since `s_j<=1`). Hence `(FT1)` holds with any `eta in (0,1)` and no boundary issue.

**Weight-loss tolerance.** If the weighted pointwise input gives only a floor `w >= c s_j^{kappa}` (`kappa>=0`), the `d_C=7` per-step term acquires `s_j^{-kappa}` and the ratio becomes `a s_j^{1-eta-kappa}(log)^P/q_j`. Since `s_j>=a`, this is `<= C a` if `1-eta-kappa>=0`, and `<= C a^{2-eta-kappa}` otherwise. This tends to zero for a choice `eta in (0,min(1,2-kappa))` iff `kappa<2`. At `kappa=2` the `j=0` term is `a s_0^{1-eta-2}=a a^{-1-eta}=a^{-eta} -> infinity` for every `eta>0`. Thus the exact tolerance is **`kappa<2`**; log losses remain harmless; unremoved `d_C=5` is `sigma=2+kappa` (no margin), so `d_C=5` subtraction remains load-bearing. `PROVED` algebra.

---

## 3. Mass-gap implication chain (with labels)

```
(H-I1-ext) + (H-OPE-ext) + exact d_C=5 subtraction                  [OPEN hypotheses]
   => sigma=0, (IB_eta) for every eta in (0,1)                      [PROVED-CONDITIONAL]
   => (FT1) and (FT)                                                [Smith s07:prop:FT]
   => stress tensor and scalar-sector Ward identity / F3            [Smith s07:thm:ward; no E needed]
   => with E (Hyp. 10.16): F4 gap + clustering + annulus + spin-form
   => scalar E1 on D_0, tests S_{n,!=}                              [PROVED-CONDITIONAL on E]
   => scalar-sector Wightman reconstruction on H_0 (fields D_0)     [PROVED-CONDITIONAL on E]
```
Nonscalar/frame E1 additionally requires `(SD)` on two-frame lists, Ward identity on one-frame-plus-scalars lists, and `(AN)` on those lists; sharp-time fields and spatial-coincidence contact extensions remain `OPEN`. The actual Wilson inputs `(I1)`, `(I2)`, `E` and the mass gap remain `OPEN`; this is not an actual-Wilson theorem.

---

## 4. Adversarial verification and scope

- **Exact arithmetic:** all characters are integers computed from `tr(g^k)` on the 384 signed permutation matrices; all inner products divide exactly by 384; the six contributing trace classes cancel pairwise/sum to zero. No floating point is used.
- **Ambient overcount safety:** `V6big` (dim 780, before Bianchi/Ricci reduction) is deliberately larger than `V_6`; vanishing on it kills any risk that omitted derivative relations hid a channel. The reduced `J4` candidate (dim 690), the symmetric-cubic general-colour variant, and each of the three weight-6 sectors separately all also give zero.
- **Positive control:** the same routine returns `m_5=53 != 0` and reproduces the independent `Sym^m R^4 (x) R^4 -> V_4,V_5` table, ruling out a zero-bug in the character/inner-product implementation.
- **Caveat:** the vanishing uses the exact tensor types in Smith: residual index in `R^4` and frame in `V_4=Sym^2(Lambda^2 R^4)`. It does not assert vanishing for arbitrary tensor insertions or for `d_C>=7`.
- **Exact finite checks:** `checks.py` (pure Python stdlib, 781 PASS / 0 FAIL) certifies the representation computation, exact channel sums over `L=3,5,7`, `N=1..8`, the `kappa<2` triangle and boundary failure, and the `sigma=0` consumer exponents.

**Final exact labels:** B4 OPE selection `d_C=0,4,6 -> 0`, `d_C=5 -> 53`: `PROVED`. Post-subtraction `sigma=0`, `(IB_eta)` for all `eta in (0,1)`, weight-loss threshold `kappa<2`, and the conditional Ward/F3/scalar-E1/reconstruction chain: `PROVED-CONDITIONAL` on the named open inputs. Actual 4D SU(2) Wilson `(I1)`, `(I2)`, `E`, mass gap, frame E1, sharp-time fields: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
