# Certified Wick/LOC2 arithmetic and a proved asymptotic for the coupled neutral-forcing cascade

**Role:** Campaign C16, E2 Computation/Certification · **Date:** 2026-12-23
**Reproducibility files:** `REPORT.md`; `certify.py` (pure Python 3 stdlib, deterministic, no network → `certify_output.txt`, **44 PASS / 0 FAIL**); CSV tables `table_constants.csv`, `table_wick.csv`, `table_coupled_certified.csv`, `table_coupled_float.csv`.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`.

---

## 0. Bottom line

1. **New `PROVED` theorem in the stated cascade class (not 4D Wilson): the coupled neutral-forcing coefficient predicted but left `PROOF SKETCH WITH GAPS` in a prior report §5b is proved.** For the forward coupled shooting model with `r_0=0`,
   `r_{j+1}=r_j+g/u_j`, `c_2(j)=B+θ r_j`, `u_{j+1}=u_j-A-c_2(j)/u_j`, `u_N=h` (so `u_0=u_0^{(N)}` is the unique forward-shooting root), set `e_N:=u_0-h-AN` and `D_N:=e_N-(B/A)\log N`. Then for every fixed `A,B,h>0`, `θ≥0`, `g>0`,
   `D_N = (θ g/(2A^2))(\log N)^2 + O(\log N\,\log\log N)`, hence `D_N/(\log N)^2 → θg/(2A^2)`.
   In particular the coupling does **not** alter the leading coefficient; it only produces slow finite-`N` transients. Proof in §2.
2. **Certified exact arithmetic (`EXACT-CERTIFIED` rational enclosures; §1).** `certify.py` computes outward exact-`Fraction` intervals for `π` (width `1.1×10^{-194}`), `log 3`, `log 13`, `c_G=11/(3π^2)`, `c_*=17/(3π^4)`, `B_L/A_L=17/(11π^2)`, `B_L(3)`, `B_L(13)`, verifies `149/1000<B_L(13)<3/20`, `c_G^2 γ_2=c_*`, and rejects the stale half-value `17/(22π^2)`.
3. **Exact Wick/O4c combinatorics (`PROVED` finite combinatorics; §3).** Exhaustive enumeration gives the `1+3+1+3+15=23` pairings (all factor hypergraphs connected), the exact differentiated-monomial count `4+27+9+48+375=463` (sharper than the crude `23·25=575≤1024`), and an exact rational **and** exact complex-covariance verification of the 23-channel Gaussian Wick identity against direct polynomial Wick expectation.
4. **Boundary witness + exhaustive repair for the Cauchy-min tree inequality (§4).** On the `3×3` grid, `F=∅` is an explicit counterexample to `T({b_1,b_2}∪F)≤T({b_1}∪F)+T({b_2}∪F)`; by exhaustive Steiner DP over all `11,439` configurations with `F≠∅`, the repaired inequality holds with **0 violations**. This confirms and certifies the prior report erratum/repair.
5. **Certified interval shooting for the coupled model (§5).** Using outward Decimal interval arithmetic (`70` digits) and the proved monotonicity of `u_N` in `u_0`, `certify.py` certifies `D_N` at `N=100,400,1600` for `L=3` (`θ=0,0.05`) and `L=13` (`θ=0.05`) with enclosure widths `~1.6×10^{-33}`; values reproduce a prior report's table to all displayed digits. A labelled `NUMERICAL` float table extends `N` to `25600`, showing the slow approach to `θ/(2A_L^2)` predicted by the theorem (`L=3,θ=0.05`: `D_N/(\log N)^2=0.05385→0.08933` at `N=1600→25600`, target `0.15007479`).
6. **Status of actual 4D SU(2) Wilson is unchanged.** `(O4c)/(LOC2)` remains `PROVED-CONDITIONAL` on the named readings `(W),(H),(A),(TL)`/`(B5′)`; `c_2^∞=B_L`, uniform `B_eff`, actual history independence, tail contraction and `(O4c)` from literal printed inputs alone remain `OPEN`. The theorem in §2 is a `PROVED` exact result about the cascade testbed only, not a 4D gauge-theory estimate.

---

## 1. Certified constants and stale-value audit

`certify.py` §1 builds `π = 16 arctan(1/5) − 4 arctan(1/239)` and logarithms from exact alternating/positive `atanh` series with rigorous remainders, using `Fraction` intervals throughout. Representative certified values:

| Quantity | Certified interval endpoints (15 dp) / exact relation | Check |
|---|---|---|
| `π` | `3.141592653589793…`, interval width `1.11×10^{-194}` | `EXACT-CERTIFIED` |
| `(11/3)^2·(51/121)` | exactly `17/3` | `PROVED` |
| `c_G=11/(3π^2)` | `0.371511006688572` | `EXACT-CERTIFIED` |
| `c_*=17/(3π^4)` | `0.058173899443211` | `EXACT-CERTIFIED` |
| `B_L/A_L=17/(11π^2)` | `0.156587283810886`, overlaps `c_*/c_G` interval | `EXACT-CERTIFIED` |
| `B_L(3)`, `B_L(13)` | `0.063910560808055`, `0.149213105997897` | `EXACT-CERTIFIED` |
| `149/1000 < B_L(13) < 3/20` | certified strict | `PROVED` |
| stale `17/(22π^2)` | exactly half; outside certified `B_L/A_L` bracket | rejected |

All `44/44` checks pass (`certify_output.txt`). Note `F=∅` and `(L1)⇒(O4c)` counterexample facts from the corpus are not re-derived here beyond the tree witness in §4; the new content is the certified package and the §2 theorem.

---

## 2. Theorem: coupled neutral forcing has exact leading coefficient `θg/(2A^2)` (`PROVED`)

**Model.** Fix `A,B,h>0`, `θ≥0`, `g>0`, integer `N≥2`. With `r_0=0`, define the forward map
```
r_{j+1}=r_j + g/u_j,      c_2(j)=B+θ r_j,
u_{j+1}=u_j - A - c_2(j)/u_j,      j=0,...,N-1,             (2.1)
```
on the domain where `u_0,...,u_{N-1}>0`. Let `u_0=u_0^{(N)}` be chosen so that `u_N=h` (existence and uniqueness are proved below). Put `e_N:=u_0-h-AN`, `D_N:=e_N-(B/A)\log N`.

**Theorem.** For every fixed `A,B,h>0`, `θ≥0`, `g>0` and every sufficiently large `N`, (2.1) has a unique positive forward-shooting solution with `u_N=h`, and
```
D_N = (θ g/(2A^2))(\log N)^2 + O(\log N\,\log\log N).          (2.2)
```
Consequently `D_N/(\log N)^2 → θg/(2A^2)` as `N→∞`.

**Proof.**

*Step 1 - exact shooting identity and existence/uniqueness.* From (2.1),
`u_0-u_N-AN = Σ_{j=0}^{N-1} c_2(j)/u_j`, i.e.
```
e_N = B Σ_{j=0}^{N-1} 1/u_j + θ Σ_{j=0}^{N-1} r_j/u_j = B Σ_j 1/u_j + θg Σ_{0≤i<j≤N-1} 1/(u_i u_j).   (2.3)
```
On any domain where `u_j>0`, differentiate `u_j,r_j` in `u_0`: `v_0=1,w_0=0` and
`v_{j+1}=(1+c_2(j)/u_j^2)v_j-(θ/u_j)w_j`, `w_{j+1}=w_j-gv_j/u_j^2`. Inductively `v_j≥1>0` and `w_j<0`; hence `u_j` is strictly increasing in `u_0` and `r_j` strictly decreasing. Let `T_{N-1}` be the infimum of `u_0` for which `u_0,...,u_{N-1}>0`; by induction `T_{k}>T_{k-1}` (as `u_{k-1}→0+`, `u_k=u_{k-1}-A-c_2/u_{k-1}→-∞`), so at `u_0↓T_{N-1}+`, `u_{N-1}→0+` and `u_N=u_{N-1}-A-c_2/u_{N-1}→-∞`. For large `u_0`, all iterates stay positive and `u_N→∞`. By continuity and strict monotonicity of `u_N(u_0)` there is a unique root `u_0=u_0^{(N)}` with `u_N=h`; all `u_0,...,u_{N-1}` are positive.

*Step 2 - one-sided bounds.* From (2.1), for `j=0,...,N` with `m:=N-j`,
```
u_j = A m + h + Σ_{i=j}^{N-1} c_2(i)/u_i  ≥ A m + h ≥ A m.          (2.4)
```
Hence `1/u_j≤1/(A(N-j))`. Therefore, for every `i`,
```
r_i = g Σ_{s=0}^{i-1} 1/u_s ≤ (g/A) Σ_{k=N-i+1}^{N} 1/k ≤ (g/A) H_N ≤ (g/A)(1+\log N),
c_2(i) ≤ B + (θg/A)(1+\log N) ≤ C\log N                             (2.5)
```
for large `N` and a constant `C` independent of `N`. For `m=N-j` define
`E_m:=u_{N-m}-(Am+h)=Σ_{k=1}^m c_2(N-k)/u_{N-k}` (using (2.4) with `j=N-k`). Then `E_m≥0` and by (2.4)-(2.5),
```
E_m ≤ (C/A)\log N · H_m ≤ C' \log N\,\log(2m).                     (2.6)
```
Let `a_m:=1/(Am)`, `d_m:=a_m-1/u_{N-m}`. Since `u_{N-m}≥Am+h≥Am`, `0≤d_m≤a_m`, and by (2.6)
```
d_m = (u_{N-m}-Am)/(Am\,u_{N-m}) ≤ (h+E_m)/(A^2 m^2) ≤ C''(\log N)\log(2m)/m^2   (2.7)
```
for `N` large. Split `Σ_{m=1}^N d_m` at `M=⌈log N⌉`:
```
Σ_{m≤M}d_m ≤ (1/A)H_M = O(\log M)=O(\log\log N),
Σ_{m>M}d_m ≤ C''(\log N) Σ_{m>M} \log(2m)/m^2 = O((\log N)\log M/M)=O(\log\log N),
```
using the integral bound `Σ_{m>M}\log(2m)/m^2 ≤ ∫_M^∞\log(2x)/x^2 dx=(\log(2M)+1)/M`. Thus
```
0 ≤ Σ_{m=1}^N d_m = O(\log\log N).                                 (2.8)
```

*Step 3 - double sum.* By (2.3), `Σ_{j=0}^{N-1}r_j/u_j = g S_N` with
```
S_N = Σ_{1≤q<p≤N} 1/(u_{N-p}u_{N-q}) = Σ_{1≤q<p≤N}(a_p-d_p)(a_q-d_q).
```
Let `S_N^0:=Σ_{q<p}a_p a_q=(1/(2A^2))(H_N^2-H_N^{(2)})`. Since `d_m≥0`,
```
0 ≤ S_N^0-S_N ≤ Σ_{q<p}(a_p d_q+d_p a_q)
  ≤ (1/A)(\log N)Σ_q d_q + (1/A)(\log N)Σ_p d_p = O(\log N\,\log\log N)   (2.9)
```
(using `Σ_{p>q}a_p≤(1/A)H_N≤(1/A)(1+\log N)` and `Σ_{q<p}a_q≤(1/A)H_{p-1}≤(1/A)\log p≤(1/A)\log N`, and (2.8)). Also `H_N=\log N+O(1)`, so `S_N^0=(1/(2A^2))(\log N)^2+O(\log N)`. Therefore
```
S_N = (1/(2A^2))(\log N)^2 + O(\log N\,\log\log N).                (2.10)
```

*Step 4 - conclude.* By (2.3),
`e_N = B(H_N/A-Σ_m d_m)+θg S_N`. Using (2.8)-(2.10),
```
D_N = e_N-(B/A)\log N = θg S_N + O(\log N) + O(\log\log N)
    = (θg/(2A^2))(\log N)^2 + O(\log N\,\log\log N).  ∎
```

**Remarks.** (i) `θ=0` is covered: then `e_N=BΣ1/u` and `D_N=O(1)`; formula gives `0`. (ii) The proof explains the slow numerical convergence: the sum of the deviations `d_m` is bounded only by `O(\log\log N)`, while the leading term is `(\log N)^2`; at computationally reachable `N` the approach is slow, especially for larger `θ`. (iii) This upgrades a prior report §5b's explicit `PROOF SKETCH WITH GAPS` to `PROVED` in the stated coupled model; it is not a statement about the actual 4D Balaban/Smith block map.

---

## 3. Exact Wick/O4c combinatorics (`PROVED` finite checks)

From `W_{A,1}=a_iB_i+v_{ijk}B_iB_jB_k` and `W_{A,2}=q_{ij}B_iB_j+r_{ijkl}B_iB_jB_kB_l`, `z_2=E_A[W_{A,2}+½W_{A,1}²]` has channels (pairings, base factors `s`, product-rule monomials `s²` per pairing):
```
qC:    1 pairing,  s=2,  1·4  = 4
rCC:   3 pairings, s=3,  3·9  =27
aaC:   1 pairing,  s=3,  1·9  = 9
avCC:  3 pairings, s=4,  3·16 =48
vvCCC:15 pairings, s=5, 15·25 =375
TOTAL:23 pairings, exact differentiated monomials = 463 ≤ 575 ≤ 1024.       (3.1)
```
`certify.py` enumerates all perfect matchings exhaustively, verifies every pairing's factor hypergraph is connected (no disconnected vacuum pairing), verifies the exact channel counts and the exact `463` product-rule count, and verifies on deterministic rational tensors (`N=3`) that the 23-channel ordered formula equals direct polynomial Wick expectation (`22445491/110250 ≈ 203.587`), both with a real rational SPD covariance and with an exact complex symmetric covariance perturbation (confirming polynomial holomorphy of the Wick expression in `C_A`). What this certifies is the combinatorial `(O4c)` reduction; the analytic tree-localization input `(L2_T)` remains the named conditional input from `O4C_LOC2.md`/`a prior report`, and the slow-`χ` counterexample still shows row sums alone are insufficient.

---

## 4. Tree-subadditivity witness and exhaustive repair

The Cauchy-min Lemma 1 in `a prior report` uses `T({b_1,b_2}∪F)≤T({b_1}∪F)+T({b_2}∪F)`; its "union is connected at shared fluctuation indices" step requires `F≠∅`. `certify.py` computes exact Steiner-tree costs (`|V|-1` over connected vertex masks) on the `3×3` grid:
- boundary witness: `b_1=(0,0)`, `b_2=(2,0)`, `F=∅`: `T({b_1,b_2})=2 > T({b_1})+T({b_2})=0` (`COUNTEREXAMPLE` to the unqualified inequality);
- repaired statement: across all `b_1,b_2∈3×3` and all `11,439` nonempty `F` subsets disjoint from `{b_1,b_2}`, the inequality holds with `0` violations (`PROVED` finite check; all `O4c` base factors have nonempty fluctuation-index sets, so the actual proof is unaffected).

---

## 5. Certified interval shooting and numerical trend

Using outward-rounded `Decimal` interval arithmetic (`prec=70`) with certified `A_L∈[c_G\log L]`, `B_L∈[c_*\log L]` intervals and certified `log N`, `certify.py` bisects the forward map with certified sign tests (`u_N(lo)<h<u_N(hi)`), proving the root bracket and enclosing `D_N` with width `~1.62×10^{-33}` (`EXACT-CERTIFIED` finite `N`):

| `L` | `θ` | `N=100` | `N=400` | `N=1600` |
|---:|---:|---:|---:|---:|
| 3 | 0 | `D=-0.183498276667` | `-0.188607606341` | `-0.190062054271` |
| 3 | 0.05 | `D=1.142032530533` | `2.402770236633` | `4.160254583572` |
| 13 | 0.05 | `D=0.317617318981` | `0.645480978200` | `1.077650136388` |

`D_N/(\log N)^2` for `L=3,θ=0.05` (`NUMERICAL` floats at larger `N`, residual `<10^{-6}`): `0.053850 → 0.066934 → 0.076431 → 0.083649 → 0.089332` for `N=100,400,1600,6400,25600`, approaching the proved limit `θ/(2A_3^2)=0.15007479` slowly, as expected from the `O(\log N\log\log N)` error bound. For `L=3,θ=1.0` the same trend is `0.49025→0.60173→0.72860→0.85945→0.98571` toward `3.00149572`. All certified values match a prior report's `table_coupled_neutral_forced.csv` to its displayed digits.

---

## 6. Reproducibility

From `the working archive`:
```
python3 certify.py
```
Pure Python 3 stdlib (`csv, decimal, fractions, math, os`), deterministic, no network; regenerates `certify_output.txt`, the three CSV tables, and reports `SUMMARY PASS=44 FAIL=0 TOTAL=44`. No writes outside this slot; no `the public repository` edits.

**Limits.** Actual 4D SU(2) Wilson `(O4c)/(LOC2)`, `c_2^∞=B_L`, history independence, `B_eff≤B_L` and `B_eff=B_L` remain `OPEN`; `(O4c)` from print-only inputs remains `PROVED-CONDITIONAL` on the named readings `(W),(H),(A),(TL),(B5′)` of `a prior report`/`O4C_LOC2`; the §2 theorem is a `PROVED` finite-dimensional/cascade testbed theorem, not a gauge-theory or mass-gap result. No intermediate or Clay claim.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
