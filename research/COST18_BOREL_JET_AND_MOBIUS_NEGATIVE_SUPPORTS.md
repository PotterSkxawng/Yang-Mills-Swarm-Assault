# earlier report - Cavalry: Cost-18 Borel-Stokes Jet and Lattice-Embeddable Möbius Negative Spin-Network Supports

**Slot:** earlier report (Cavalry: bridges/Lean/Borel) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (state once at end). No actual 4D SU(2) Wilson existence, `(H2)`, or mass-gap theorem is claimed.

---

## 0. Result card

1. **`PROVED` (exact rational formal Borel algebra) - complete cost≤18 jet at `t=2`, including the new `u² log u` term.** With `z=1/β`, `u=1−t/2`, and `B E_{c1}^{≤18}(t) = Σ_{N≥0} A_N u^N log u + analytic`, exact product/convolution arithmetic (extending earlier report from cost≤16 to the complete cost≤18 series of earlier report/142/147) gives
   \[
   \pi A_0=-32\,035\,216,\qquad \pi A_1=-1\,531\,579\,704,\qquad \pi A_2=-17\,612\,915\,901.
   \]
   Thus `C_log = -32035216/π`, `E_u = -1531579704/π`, and the new `u² log u` coefficient is `-17612915901/π`; the area-18 Möbius contribution to `A_1` is exactly `-1,171,301,472/π`. All inherited cost≤16 values (`-8,372,560/π`, `-360,278,232/π`) and earlier report descendant fractions are reproduced and asserted in `borel_jet18.py`.
2. **`PROVED` - exact large-`β` jet and composed descendants through cost 18.** `G(0⁺)=923,338`, `[z]G=-24,063,276`, `πC_G=-32,035,216`, `πE_{u,G}=-1,531,579,704`. Composition rule `(C_Φ,E_{u,Φ})=(Φ'(G_0)C_G, Φ'(G_0)E_{u,G}-2C_GG_1Φ''(G_0))` gives exact fractions for `log(1+G)`, `G/(1+G)`, and `2G/(1+G)²` (§2.3); the variance model still has `πC>0` and `πE_u<0`.
3. **`PROVED` - first Stokes lateral-jump correction.** Under the earlier report convention, the lateral jump across the positive ray is
   \[
   \Delta G(\beta)=2\pi i\,e^{-2\beta}C_{\log}\Bigl[1-\frac{E_u}{2C_{\log}}\,\beta^{-1}+O(\beta^{-2})\Bigr],
   \]
   with exact ratio `E_u/(2C_log)=191,447,463/8,008,804=23.904625834…` (cost≤16 ratio `45,034,779/2,093,140=21.5154…`). Leading magnitude `2π|C_log|=64,070,432` is unchanged.
4. **`PROVED` finite + `COUNTEREXAMPLE` - first lattice-embeddable negative connected spin-network amplitudes at area 18 (transfer C09→C08).** The four negative area-18 orbits of earlier report (32 supports each, 128 total) are connected valid `E_{c1}` graph supports with mod-2 boundary exactly `B0` (8 edges), all links of face-degree ≤2 (edge-manifold), `V=22,E=40,F=18`, `χ=0`, nonorientable Möbius bands, and exact fundamental amplitude `-1/262144=-2^{V−E}`. They are the first lattice-embeddable connected supports with negative all-fundamental graph amplitude in the `E_{c1}` expansion. Consequently any claim that every connected lattice-embeddable graph support of `E_{c1}` has nonnegative amplitude (and nonnegative small-`β` activity) is false; the leading monomial `−ρ_{1/2}^{18}/262144` is negative for every `β>0`, and the full support activity is negative for all sufficiently small `β>0`.
5. **`PROVED` finite sign audit (edge-manifold class through area 18).** Across all 2,197 orbit representatives of areas 4-18, exactly 576 are edge-manifold: 572 orientable/positive and 4 nonorientable/negative, with **0** sign mismatches (`scan_orient.py`). Three vertex-pinched orientable exceptions have amplitude `2·2^{V−E}`; the four Möbius bands have exactly `−2^{V−E}`. Closed-support positivity (C08 cube/seam class) is not refuted: capping each Möbius band with the flat coarse disk gives a closed 18-face support of exact amplitude `+1/65536`, and all six pair XORs are closed positive supports (`1/1024` to `1/16777216`); closed lattice-embeddable negativity remains `OPEN`.
6. **Bridge consequences.** earlier report Theorem 3's nonnegative-coefficient hypothesis fails termwise at cost 18, although the aggregate monomial coefficient `c_18=41081/16384>0` and the net log remain non-cancelling (`A_0<0`); the finite-support Borel `t=2` obstruction and all actual-Wilson targets are unchanged (`OPEN`).

---

## 1. Exact Borel jet at `t=2` through cost 18

Conventions (earlier report/earlier report): `S_ν(z)=Σ b_k^{(ν)}z^k`, `b_k^{(ν)}=(ν+1/2)_k(1/2−ν)_k/(k!2^k)`; `ρ_{n/2}=(n+1)S_{n+1}/S_1`; near `t=2`, `B f(t)=Σ A_N u^N log u+analytic`, with `Q_N:=πA_N` rational. The all-order product rule is
\[
Q_N^{fg}=\frac1{N!}\sum_{n+m=N}(-1)^m2^m n!\bigl[Q_n^f a_m^g+Q_n^g a_m^f\bigr],\qquad a_m^f=[z^m]f.
\]
Hypergeometric log coefficients: `Q_N(S_ν)=(-1)^{ν+1}(a)_N(b)_N/(N!)²`, `a=ν+1/2`, `b=1/2−ν`; solving `S_{n+1}=R_{n/2}S_1` recursively yields `Q_N(R_{n/2})`, then `Q_N(ρ_{n/2})=(n+1)Q_N(R_{n/2})`.

Term table (exact; coefficient `1/π`; `Q_N=πA_N`):

| term | `Q_0` | `Q_1` | `Q_2` | `G_0` | `G_1` |
|---|---:|---:|---:|---:|---:|
| area 4 | -16 | -120 | -165 | 2 | -12 |
| area 8 | -512 | -9,984 | -43,680 | 32 | -384 |
| area 10 | -13,440 | -342,720 | -2,013,480 | 672 | -10,080 |
| area 12 | -14,784 | -465,696 | -3,434,508 | 616 | -11,088 |
| area 14 | -637,952 | -23,923,200 | -212,318,400 | 22,784 | -478,464 |
| area 16 | -7,683,584 | -334,235,904 | -3,467,697,504 | 240,112 | -5,762,688 |
| mixed A `ρ_{1/2}^4ρ_1^6` | -11,520 | -777,600 | -12,042,000 | 1,440 | -43,200 |
| mixed B `ρ_{1/2}^{13}ρ_{3/2}` | -10,752 | -523,008 | -6,161,184 | 384 | -10,368 |
| **area 18** | **-23,662,656** | **-1,171,301,472** | **-13,909,204,980** | **657,296** | **-17,746,992** |
| **total cost≤18** | **-32,035,216** | **-1,531,579,704** | **-17,612,915,901** | **923,338** | **-24,063,276** |
| total cost≤16 | -8,372,560 | -360,278,232 | -3,703,710,921 | 266,042 | -6,316,284 |

So
\[
\mathcal B E_{c1}^{(\le18)}(t)
=-\frac{32\,035\,216}{\pi}\log u-\frac{1\,531\,579\,704}{\pi}u\log u
-\frac{17\,612\,915\,901}{\pi}u^2\log u+O(u^3\log u),\quad u=1-\frac t2 .
\]
The area-18 `Q_0` equals `-2·18·2^18·A_{18}` with `A_{18}=41081/16384`; the 128 negative supports lower it by `4608` relative to the positive-only sum (`23,667,264→23,662,656`) without changing sign. Every aggregate coefficient remains negative.

### 1.1 Composition rule and descendants (cost≤18, exact)

For `Φ` analytic at `G_0`, `C_Φ=Φ'(G_0)C_G`, `E_{u,Φ}=Φ'(G_0)E_{u,G}-2C_GG_1Φ''(G_0)` (earlier report (2)). With `G_0=923,338`, `G_1=-24,063,276`, `C_G=Q_0/π`, `E_{u,G}=Q_1/π`:

| `Φ(G)` | `π C_Φ` | `π E_{u,Φ}` |
|---|---:|---:|
| `log(1+G)` | `-32035216/923339` | `1170433177464/7821604669` |
| `G/(1+G)` | `-32035216/852554908921` | `15314878027512/7221992633469791` |
| `2G/(1+G)^2` | `59158600471584/787197197048207219` | `-28281530488798294896/6668347456195363352149` |

The first two reduce at cost≤16 to the exact earlier report fractions (`-8372560/266043`, `3305810619368/23592959283`; `-8372560/70778877849`, `38561455130728/6276741666527169`), verified by assertions.

### 1.2 Stokes lateral jump

With `Disc B(t)=2πi[C_log+E_u(1−t/2)+…]` for `t>2`, the lateral Laplace difference is
\[
\Delta G(\beta)=\frac1z\int_2^\infty e^{-t/z}2\pi i\bigl[C_{\log}+E_u(1-t/2)+\cdots\bigr]dt
=2\pi i\,e^{-2\beta}\Bigl[C_{\log}-\frac{E_u}{2\beta}+\cdots\Bigr],
\]
yielding the formula in §0.3. Here `β=1/z`. This is the first `β^{-1}` correction to the earlier report jump `2π|C_log|e^{-2β}(1+O(β^{-1}))`.

---

## 2. Lattice-embeddable negative spin-network supports (C09→C08)

### 2.1 Certified support/topology data

Using the read-only earlier report table and exact DSU evaluator (`spin_sign18.py`), each of the four negative orbit reps (indices `1766, 1853, 2102, 2103`, size 32 each) satisfies:

- distinct 18 plaquettes in `Z^4`, face-connectivity one component, mod-2 boundary **exactly equal** to the straight `b=2` coarse loop `B0` (8 edges);
- link face-multiplicity profile `{1:8, 2:32}` (edge-manifold; all 8 degree-1 links are the boundary `B0`), no non-manifold link;
- `V=22`, `E=40`, `F=18`, Euler characteristic `χ=V−E+F=0`, one boundary component, orientation propagation inconsistent ⇒ **nonorientable Möbius band**;
- exact all-fundamental amplitude (DSU, including boundary loop) `−1/262144=−2^{V−E}`, matching the earlier report CSV.

These are valid connected graph terms in the `E_{c1}` expansion `E_{c1}=Σ_{connected S,∂S=B0} I_S(β)`, with leading monomial `A_S(1/2,…,1/2)ρ_{1/2}^{18}` and `A_S(1/2,…,1/2)<0`.

### 2.2 Counterexample and scope

**Theorem (negative lattice supports, `COUNTEREXAMPLE` to boundary-class positivity).** In the connected `E_{c1}` graph expansion, lattice-embeddable connected supports with negative all-fundamental amplitude exist: the 128 support area-18 Möbius bands above. Its leading activity term is `−ρ_{1/2}(β)^{18}/262144<0` for every `β>0`; since the next spin assignment has cost ≥19 and the series is analytic at `β=0`, `I_S(β)<0` for all sufficiently small `β>0`.

**Scope guard (no overclaim).** This refutes positivity over all connected lattice-embeddable `E_{c1}` boundary-`B0` graph terms. It does not by itself address C08's closed-support (cube-boundary/seam) sign question: the four Möbius bands have boundary `B0`. Capping each with the flat 4-plaquette disk (mod-2 symmetric difference; overlap 2 faces) yields a closed 18-face support with exact fundamental amplitude `+1/65536` for all four; all six pairwise XORs are closed positive supports (`1/262144,1/4194304,1/65536,1/16777216,1/16777216,1/1024`). Closed lattice-embeddable negativity and global closed-support `I(A;β)≥0` remain `OPEN`.

### 2.3 Finite edge-manifold sign audit

For all 2,197 orbit reps of areas 4-18 in the earlier report table, `scan_orient.py` classifies 576 edge-manifold reps: **572 orientable and positive, 4 nonorientable and negative; 0 sign mismatches**. All four nonorientable reps are the negative area-18 orbits; three orientable vertex-pinched reps have amplitude `2·2^{V−E}` (`1/131072` at `V−E=-18`), so `±2^{V−E}` holds for the Möbius bands and generically for vertex-manifold edge-manifold supports, not for every edge-manifold support. This is a finite certified sign theorem through area 18; an all-area edge-manifold sign theorem is `OPEN` (missing proof of the orientation-sign reduction for arbitrary vertex links).

---

## 3. Bridges and consequences

- **C09:** exact cost≤18 jet, exact descendant fractions, Stokes `β^{-1}` correction, and confirmation that negative supports do not flip any aggregate `A_N` through `u² log u` (all three totals negative). Legal-torus `2∈V_crit(L)` in the bifurcation sense and full all-area Borel cancellation remain `OPEN`.
- **C08:** first lattice-embeddable negative connected spin-network amplitudes on boundary-`B0` supports; refutes boundary-class positivity/small-`β` positive-gas assumption at area 18; C08's checked cube/seam classes are unaffected; closed-support positivity stays `OPEN`. Any `(CF)_SN` absolute-value norm remains basis-dependent (earlier report/133) and no actual-Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, or mass gap is proved.
- **earlier report Theorem 3:** its nonnegative-coefficient hypothesis cannot be applied termwise to the cost-18 graph support sum (128 negative supports); the summed monomial coefficient `c_18=41081/16384` is still positive, so the theorem's conclusion for the aggregate polynomial remains consistent but its proof must use aggregate rather than individual support positivity.
- **C09-jet audit:** `borel_jet18.py` reproduces all earlier report cost≤16 constants and earlier report `Q_0,Q_1,Q_2` tables exactly; no inherited errata found.

---

## 4. Files / reproduction

All files in `the working archive report/`:
- `borel_jet18.py` → `borel_jet18.log` - pure-stdlib `Fraction` exact product-rule Borel jet through cost 18, descendants, asserts (`ALL ASSERTIONS PASS`).
- `spin_sign18.py` → `spin_sign18.log` - exact audit of the four negative orbits, Möbius topology/boundary, capping and pair XORs, asserts (`SPIN_SIGN18 ASSERTIONS PASS`).
- `scan_orient.py` → `scan_orient.log` - 2,197-orbit edge-manifold orientability/sign scan (`mismatch 0`, 576 edge-manifold, 572+/4−).
- `REPORT.md` - this report. No files outside this slot were modified. Sibling inputs read-only and credited: earlier report (negative supports/table/evaluator), earlier report (area-18 orbit table), earlier report (β¹⁸/Borel audit), earlier report (cost≤16 jet/descendants), earlier report (all-order Borel product rule), earlier report (exact su2 evaluator lineage), earlier report/136 (C08 sign statement).

---

## 5. Final labels

`PROVED` = exact rational formal Borel algebra through cost 18 (including `u²log u`, descendants, Stokes correction), finite Möbius support/topology/amplitude audit, and finite edge-manifold sign scan; `COUNTEREXAMPLE` = lattice-embeddable boundary-`B0` negative connected `E_{c1}` graph amplitudes at area 18 and refutation of boundary-class positivity; `OPEN` = closed-support lattice-embeddable negativity/positivity, all-area edge-manifold sign theorem, full all-area/all-spin Borel `t=2` cancellation, legal-torus `2∈V_crit` bifurcation membership, and every actual 4D SU(2) Wilson `(CF)_SN`/`(UCA*)`/`(CB0)/(CB1)`/`E`/mass-gap/Clay statement.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
