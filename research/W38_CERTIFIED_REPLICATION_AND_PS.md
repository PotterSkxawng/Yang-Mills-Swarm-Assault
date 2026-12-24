# Certified computation, interval replication, and proof of the parallel-slice lemma

**Scope:** report Campaign C24, fourth proof/synthesis thread. Pure-stdlib exact rational and directed-rounding Decimal interval computation; independent replication of report constants and certificates; proof of the single residual product-Gaussian coherence lemma.

## 0. Headline result

**The residual parallel-slice Lemma (PS) of report is `PROVED`, closing the last gap in the product-Gaussian sharp coherence theorem `R_coh <= n'^3` (`C_*^{\rm prodG}=1`).**

The result is a theorem about the product-Gaussian straight-path model class (exact model-class statement). It is **not** an actual 4D SU(2) Wilson theorem. The actual-Wilson coherence, seam/common-mode, uniform fibre-margin `alpha_D`, and mass-gap inputs remain `OPEN`; Clay remains open.

## 1. Proof chain

Fix the notation of report: coarse Hermite multi-index `alpha=(m_e)_{e in S}`, `p_e=2^{-m_e}`, `p_A=\prod_{e in A}p_e`, cut set `A_x` of cube `x`, signs `sigma_e(x) in {+1,-1}`. The exact Gram kernel is

```
<W_{A,sigma},W_{A',sigma'}> / alpha!
  = 1_{sigma=sigma' on A cap A'} p_{A cup A'} - p_A p_{A'},
```

and the exact monomial-Fourier decomposition (report eqs. (0.2)-(0.3)) is

```
R_coh(He_alpha) = [sum_{empty != F subset S} sum_{eps in {0,1}^F} A(F,eps) T(F,eps)^2]
                  / [sum_{empty != F subset S} sum_{eps in {0,1}^F} A(F,eps) V(F)],
A(F,eps) = prod_{e in F} a_{m_e}(eps_e),  a_m(1)=2^{m-1}, a_m(0)=2^{m-1}-1,
T(F,eps) = sum_{x: F subset A_x} p_{A_x} prod_{e in F} sigma_e(x)^{eps_e},
V(F)     = sum_{x: F subset A_x} p_{A_x}^2.
```

This decomposition was independently re-derived and checked exactly against the full Gram formula on the finite geometries in the certification suite (Section 3), with zero mismatches.

### 1.1 Geometry reduction (report, reproduced)

For `n' >= 4`, if `F` contains either two nonparallel edges or parallel edges with different longitudinal bases, the longitudinal cut-set intersection has size at most one slice (or two nonparallel coordinates leave `<= 4 n'^2 <= n'^3` anchors as in report), hence the cube-cut set `C_F` satisfies `|C_F| <= n'^3`. Cauchy-Schwarz gives `T(F,eps)^2 <= |C_F| V(F) <= n'^3 V(F)` termwise. The only remaining case is a nonempty `F` contained in a parallel same-longitudinal-base group `G`.

### 1.2 Lemma PS (`PROVED`)

Let `G` be a parallel same-base group of coarse paths in direction `mu`, with multiplicities `m_e`. For a nonempty `F subset G`, the cubes cutting all edges of `F` split into two longitudinal slices `s in {+,-}`; on one slice all `sigma_e(x)=+1`, on the other all `sigma_e(x)=-1`. Define

```
W_s(F) = sum_{x in slice s, F subset A_x} p_{A_x},    V_s(F) = sum_{x in slice s, F subset A_x} p_{A_x}^2,
A_F^+  = prod_{e in F} (2^{m_e}-1).
```

Then

```
T(F,eps) = W_+(F) + (-1)^{|eps|} W_-(F),
sum_{eps} A(F,eps)       = A_F^+,
sum_{eps} (-1)^|eps| A(F,eps) = prod_{e in F} (a_{m_e}(0)-a_{m_e}(1)) = (-1)^{|F|}.
```

Therefore, summing over all nonempty `F subset G`,

```
N_G := sum_{F,eps} A(F,eps) T(F,eps)^2
     = sum_F A_F^+ (W_+(F)^2 + W_-(F)^2) + 2 sum_F (-1)^{|F|} W_+(F) W_-(F).
```

**First term.** Every cube in `C_F^s` has transverse anchor in the intersection of the boxes `B_e` (`e in F`), each of size `n'^3`; hence `|C_F^s| <= n'^3`. Cauchy-Schwarz yields `W_s(F)^2 <= |C_F^s| V_s(F) <= n'^3 V_s(F)`. Summing with `A_F^+ >= 0` bounds the first term by

```
n'^3 sum_F A_F^+ (V_+(F)+V_-(F)) = n'^3 D_G,
D_G := sum_{F,eps} A(F,eps) V(F).
```

**Cross term.** Expand `W_+(F) W_-(F) = sum_{x in slice +, y in slice -, F subset A_x cap A_y} p_{A_x} p_{A_y}`. For fixed `x,y`,

```
sum_{empty != F subset G cap A_x cap A_y} (-1)^{|F|} = -1  if G cap A_x cap A_y != empty, else 0.
```

Hence the cross term is `-2 sum_{x,y: G cap A_x cap A_y != empty} p_{A_x}p_{A_y} <= 0`. Thus

```
N_G <= n'^3 D_G.
```

Grouping every non-same-base-parallel `F` termwise and every same-base-parallel group by Lemma PS gives `R_coh(He_alpha) <= n'^3` for every finite multi-index `alpha`. Sharpness is attained by collinear consecutive chains (`R_coh=n'^3` exactly; report, independently confirmed in Section 3). Therefore

```
1 <= C_*^{prodG} <= 1,  i.e. C_*^{prodG}=1 (R_coh <= n'^3) is PROVED in the product-Gaussian model class.
```

Equivalently, this removes the single residual even-first-chaos parallel inequality formulated in report and the residual Lemma PS in report. No orthogonality assumption (`A`-seam orthogonality remains false) is used.

## 2. Certified computation and replication engine

`W38_CERTIFY_ENGINE.py` implements pure-stdlib exact rational interval arithmetic with directed Decimal rounding (`ROUND_FLOOR` lower, `ROUND_CEILING` upper, 90-digit precision with explicit outward padding), plus rigorous `exp`, `ln`, `sqrt`, and Machin `pi`. `W38_CERTIFY_SUITE.py` contains exact `Fraction` algebra, a clean-room 4D cube-cut enumerator, full Gram and Fourier coherence evaluators, and the Lemma PS random-exact verifier.

Run output (`certify.log`): **59 PASS / 0 FAIL in 4.7 s**. Main independently reproduced items:

| Item | Replicated certified value | Method |
|---|---|---|
| Wall-I constants | `c=1/8192`; `delta=1.220777633837710765...e-4`; `a_*=9.010852311502157306090797...`; `log(7/delta)=10.956762460557...`; `delta^(5/3)=3.004191454684141...e-7` | interval enclosures |
| Dyadic box | minimal `j=11` for both `B0` and `M0`; `j=10` bound `9.892662648e-4`, `j=11` bound `6.686121378e-5`; `d0crit(j=10)=0.0144490376197893... < 2/137` | exact big-int / interval |
| 2D SU(2) tuned tower | `x_B=9.01085261192110745152...`; `x_0=0.486569500586318...`; `M_eff=1.00000030041899527...`; `x_B-a_*=3.0041895014543255...e-7`; `X(a_*)-c=3.66700207887675...e-11 > 0` | rigorous interval bisection, safe tail |
| Seam / spectrum | `W_actual=64n'^3-216n'^2+248n'-97` → `47,1535,7439,20831`; `R_w(4)=65`; `16 R_w(4)=1040`; eigenvalues `(1535,-91,-25,5,-1)`, trace `1040`; multiplicity listing `(1535,-364,-150,20,-1)` | exact integers |
| Transport / counterexamples | Wilson `V_2` quotient `(2n^2-2n+1)/(128(n+1)(n+3))` → values `5/896, 113/12672, 481/41344, 1613/111488`, limit `1/64`; dense RP `720/47`; R9 `varpi` maxima `0.183939720585721...`, `0.075739334826928...` | exact rational / interval |
| Product-Gaussian coherence | transverse pair `n'=4,6,8`, `(1,1)`: `1/11, 4/21, 9/34`; `(2,2)`: `55/111, 92/189`; `(1,2)`: `11/35, 8/21`; `(3,3)`: `73/137, 100/219`; longitudinal adjacent `(1,1),(2,2),(1,2)`: `1`; star4 `n'=4,m=1`: `1044495/1049536`; star8 `n'=4`: `1` | exact `Fraction` cube-cut enumeration, Gram = Fourier identity |
| Lemma PS | `N_G <= n'^3 D_G` and cross identity on 36 random multi-edge/multiplicity/spectator trials; explicit aligned pair `N/D=64/11` | exact `Fraction` algebra |
| Errata flags | 9 stale transverse multi-chaos table entries differ from exact values; F2 tail ratio `2M+6` is not a valid upper bound | exact checks |

## 3. Audit, errata, red-team notes

1. **Stale transverse multi-chaos table.** Exact aligned-transverse values at `n'=4` are `(2,2):55/111`, `(1,2):11/35`, `(3,3):73/137` (and `92/189`, `8/21`, `100/219` at `n'=6`; `143/282`, `43/98`, `951/2170` at `n'=8`), confirmed independently by full Gram enumeration, the clean-room report certifier, and the aligned-pair formula. Older table entries `13/37, 1/5, 415/959` (and the corresponding `n'=6,8` entries) must not be reused; a replication snapshot carried them as expected values.
2. **Minor rigorousness flag in inherited interval bound.** In the inherited report `F2_iv`, the geometric tail ratio was bounded by `exp(-x(2M+6)/3)`, whereas the true first ratio is at least `exp(-x(2M+5)/3)` (ratio decreases with exponent increasing); `2M+6` is an underestimate and hence not a rigorous upper bound (numerically harmless at `M=45`). Our engine uses the safe bound `2M+3` at `x.lo`; the certified digits above use only the safe bound.
3. **Independent interval bisection.** Our bisection uses the correct monotone direction for a decreasing function (`F2(lo)>delta>F2(hi)` is checked at the output bracket), 96 iterations, and an explicit rigorous tail bound. The resulting bracket width is `< 10^-30`.
4. **Red-team on Lemma PS.** The proof uses no unproved positivity or sign assumption: `A_F^+ >= 0`; the signed cross sum is explicitly nonpositive; Cauchy-Schwarz is applied only to nonnegative weights `p_A`; the slice cardinal bound `|C_F^s| <= n'^3` follows from box intersection inside one slice (even with arbitrary spectators or extra cut edges, which only shrink `p_A`). Spectator edges are allowed in the 36 exact trials and in the proof; multiplicity `m_e>=1` is handled through `A_F^+` and `(-1)^{|F|}`. Sharpness is exact on collinear chains. Remaining scope: the theorem is model-class product-Gaussian, not actual Wilson.

## 4. Consumer bridge

With `C_*^{prodG}=1` proved, the exact product-Gaussian coherence input in report reads `R_coh <= n'^3`, giving the conditional transport `Lambda_coh <= 1/n'`, and (under the still-open actual-Wilson fibre margin `alpha_D <= a_0`) `kappa <= alpha_D/n'`, `K_2 = alpha_D/2`. This closes the model-class coherence branch and sharpens its consumer constant; it does not prove actual 4D SU(2) Wilson coherence, seam/common-mode elimination, uniform `alpha_D`, or mass gap.

## 5. Reproduction

```
python3 W38_CERTIFY_SUITE.py
```

Companion files: `W38_CERTIFY_ENGINE.py`, `W38_CERTIFY_SUITE.py`, `audit_table.csv`, `certify.log`.

## 6. Labels

- Lemma PS and product-Gaussian `R_coh <= n'^3` / sharp `C_*^{prodG}=1`: **PROVED** (exact model-class theorem; chain above).
- Exact Gram/Fourier identities, tested coherence table, seam/spectrum/constants and Lemma PS finite checks: **PROVED** exact arithmetic / certified interval enclosures.
- Stale transverse table entries and `2M+6` tail-ratio flag: **ERRATUM**.
- Actual 4D SU(2) Wilson coherence, `alpha_D`, `(SO)/(CM)`, mass gap, Clay problem: **OPEN**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
