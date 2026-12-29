# Exact Kill Test for Actual-Wilson UV Step Invariance: Printed Trust Base, earlier report Route Exclusion, and the Missing Kernel-Autonomy Lemma

## Summary card

- **Main claims and labels.**
  1. `PROVED` (source line-lock): on the printed Smith trust base, Proposition 4.9 gives the coupling-increment estimates (DS1) `|β^B_{j+1}(g_0,…,g_j)−b_j| ≤ C_1 g_j²(1+log(1/g_j))^{20}` and (DS2) `|B_n−c_G n log L| ≤ E`, `B_n=Σ_{j<n}b_j`; Proposition 4.15 identifies `b_k=lim_{g→0+}β(g)` as the coefficient of the Gaussian factor `log Z^{(k)}` alone, independent of coupling, depth and torus but retaining step `k`; Lemma 4.17 prints `b_j=c[log Z^{(j)}]` in units of step `j+1`; Theorem 4.24 prints only the cumulative bound (DS2). No line in the printed source states `b_j=b`, `b_j≡b`, `b_k=b`, or `C^{(k)}=C`. Thus (DS2) does not imply `b_j=A_L` (`A_L=c_G log L`).
  2. `PROVED` (exact model-class counterexamples to the implication (DS2) ⇒ `b_j=A_L`, not 4D Wilson): the alternating sequence `b_j=A_L+(−1)^j δ` satisfies (DS2) with `E=δ` but `b_j≠A_L`; in the 1D periodic quartic block-spin model, exact fractions satisfy `b_0=17/72 < b_1=3624365/3258288 < b_2=1362750495/305166356` at `L=2, λ=1, M_c=4` with exact gaps `2855047/3258288` and `626258325505/186761809872`, and `b_0−b_1=0.017629…>0` at `M_c=6`. These are model-class only and cannot decide the actual-Wilson leaf.
  3. `PROVED` (exact rational re-verification; abstract two-scale moving-CFN counterexample, not 4D Wilson): the `M=32` witness with `A=10^{-8}, U_*=1, C_r=A/(8·2^{32})=1/3435973836800000000, r_0=3u_0/5, u_0=3269017` satisfies every printed threshold and residual bound (`C_v=A/2`, `C_r u_0^{-2}(1+ln u_0)^{32} > 9,267,340 > r_0`, `e^{15}=3269017.372…`, `ln u_0<15`) yet violates the displayed step bounds `u_1/u_0<1/2` and `|u_0−u_1|/(A+C_r)>1.96×10^{14}`.
  4. `PROVED` (exact rational route exclusion): `f(u)=u^{-2}(1+ln u)^M` has derivative sign factor `M−2(1+ln u)` and peaks at `e^{M/2−1}=e^{15}` for `M=32`. At `u=10^{20}`, `f(u)>3.3×10^{13}>1/4>A_L(13)/4` while `A_L(13)<0.9558<1`; hence any actual-route threshold `f(U_*)≤A_L/4` satisfies `U_*>10^{20}≫e^{15}`. The `M=32` witness requires `U_*=1<e^{15}` and is excluded on the actual-Wilson route; the corrected margin `Φ(U_*)=sup_{u≥U_*}f(u)` (or `U_*≥e^{M/2−1}`) repairs the abstract theorem at no cost on the route.
  5. `OPEN` (actual-Wilson verdict): neither kill-test clause is met on the printed trust base. There is no exact admissible actual-Wilson counterexample to a displayed step bound, and `b_j=A_L`/`(SI+)` is not proved printed-base: the exact missing lemma is kernel autonomy `(K-Aut)` - `F_2^{(k)}(A;R)=F_2^{(0)}(A;R)` for all `k` and tube data (weaker scalar form `b_k≡b`) - plus `(2LKE)`, the two-loop coefficient estimate not extractable from the printed `g²(1+log(1/g))^{20}` bound (holomorphic and kernel-class countermodels).
- **Scope:** actual-Wilson step invariance and bounded moving-coboundary inputs on the named printed trust base. All actual 4D SU(2) Wilson targets remain `OPEN`; model-class and abstract witnesses are not promoted.
- **Constants:** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `A_L=c_G log L`, `A_L(13)<0.9558<1`; `M=32`, `e^{15}=3269017.372472…`, `u_0=3269017`, `ln u_0∈(14.999999886,15)`, `C_r=1/3435973836800000000`, `C_v=A/2`, `r_0=1961410.2`, `C_r u_0^{-2}(1+ln u_0)^{32}>9,267,340`, `u_1/u_0<0.4`, `|u_0−u_1|/(A+C_r)>1.96×10^{14}`, `f(10^{20})>3.3×10^{13}`; block-spin `17/72`, `3624365/3258288`, `1362750495/305166356`.
- **One-line public summary:** The printed Smith trust base supports only cumulative `|B_n−nA_L|≤E` and step-indexed `b_j=c[log Z^{(j)}]`; the `M=32` threshold witness is an exact abstract moving-CFN counterexample at `U_*=1<e^{15}`, excluded on the actual-Wilson route where `U_*>10^{20}≫e^{15}`, so the kill test does not fire and `b_j=A_L`/`(SI+)` remain OPEN on the exact missing lemma `(K-Aut)` (plus `(2LKE)`).

## 1. Printed trust base

| Object | Printed source | Content / role |
|---|---|---|
| Coupling increments (DS1)/(DS2) | Proposition 4.9 (`sec03.tex:719-731`, `smith.txt:1650-1658`) | `|β^B_{j+1}(g_0,…,g_j)−b_j| ≤ C_1 g_j²(1+log(1/g_j))^{20}`; `B_n=Σ_{j<n}b_j`; `|B_n−c_G n log L|≤E`. |
| Two-loop remainder | Proposition 4.15 (`sec03.tex:1161-1168`, `smith.txt:1966-1969`) | `b_k=lim_{g→0+}β(g)` equals the coefficient of `log Z^{(k)}` alone; independent of coupling, depth, torus; **not** step. |
| Second moment / constant curvature | Lemma 4.17 (`sec03.tex:1326-1341`, `smith.txt:2107-2123`) | `b_j=c[log Z^{(j)}]` in the units of step `j+1`; `B_n=c[Φ_n]`; `c` scale-invariant only. |
| One-loop coefficient | Theorem 4.24 (`sec03.tex:2465-2470`, `smith.txt:3016-3023`) | Cumulative `|B_n−c_G n log L|≤E` for every `n≥0`; no individual-step statement. |
| Window band | Lemma 4.25 (`sec03.tex:2495-2517`) | `½A_L(n−k)−2E ≤ u_k−u_n ≤ (3/2)A_L(n−k)+2E`; uses (DS1)+(DS2), “no sign of an individual increment”. |
| UV stability and `(B4)` coupling | Proposition 4.30 (`sec03.tex:2679-2707`), Remark B4 (`sec03.tex:558-598`) | UV bounds at every step follow from the band; `(B4)` consumes those coupling comparisons, not step invariance. |
| Step invariance strings | whole files | zero occurrences of `b_j=b`, `b_j\equiv`, `b_k=b`, `C^{(k)}=C`; line 126 says only the constants are step-independent. |

## 2. Why the `M=32` threshold counterexample does not block the actual-Wilson estimate

The function `f(u)=u^{-2}(1+ln u)^M` has derivative sign factor `M−2(1+ln u)`: it increases up to the peak `u=e^{M/2−1}`, then decreases. For `M=32` the peak is `e^{15}=3269017.372472…`. The exact rational witness at `U_*=1` (`u_0=3269017<e^{15}`, `r_0=3u_0/5`, `C_r=1/3435973836800000000`) satisfies all printed `U_*`-only inequalities and the residual bound, yet `u_1/u_0=0.4−A/u_0<1/2` and `|u_0−u_1|/(A+C_r)>1.96×10^{14}`. On the actual-Wilson route, `f(10^{20})=(1+ln 10^{20})^{32}/10^{40}>3.3×10^{13}>1/4>A_L(13)/4`, so the route threshold satisfies `U_*>10^{20}≫e^{15}` where `f` is decreasing and the margin at `U_*` controls all steps. Thus the witness is not actual-Wilson admissible, and replacing `U_*`-only margin by `Φ(U_*)=sup_{u≥U_*}f(u)` or adding `U_*≥e^{M/2−1}` repairs the abstract theorem at no route cost.

## 3. Kill-test verdict and exact missing lemma

The kill test requires either an exact admissible counterexample to a displayed step bound or a printed-base proof of `b_j=A_L`/`(SI+)`. Neither is achieved:
- (DS1), (DS2), the Window band and UV stability are conditional theorems from printed Balaban input; all exact counterexamples found (the `M=32` moving-CFN witness, 1D block-spin `b_0<b_1<b_2`, alternating `b_j`) are model-class and explicitly not actual Wilson.
- From (DS2) alone, `b_j=A_L+(−1)^j δ` shows the cumulative bound cannot imply `b_j=A_L`. The printed source retains the step index in `b_j=c[log Z^{(j)}]`; its exact missing input is **`(K-Aut)`**: step independence of `(C^{(k)},V^{(k)},W_1^{old,(k)},W_2^{old,(k)})` (weaker scalar form `b_k≡b`). If `(K-Aut)` holds, step invariance makes `B_n=n b` and Theorem 4.24 forces `b=A_L`. In addition **`(2LKE)`**, `|β^B_{j+1}−b_j−c_{2,j}g_j²|≤C g_j⁴(1+log(1/g_j))^M`, is an independent analytic input not extractable from the printed `g²(1+log(1/g))^{20}` upper estimate (holomorphic oscillation and kernel-class sharpness countermodels).

Hence the kill test does not fire and the actual-Wilson step-invariance atom remains **`OPEN`**.

## 4. Reproduction

Pure Python 3 standard-library deterministic check script (83 checks, 0 failures; six corruption controls each flip a predicate) runs in about 19 seconds, reads the named local source snapshots read-only, and uses exact rational enclosures for `e^{15}`, `ln 2`, `ln(3269017)`, `ln 10`, the residual bound, the step violations, `f(10^{20})`, the alternating sequence and the block-spin fractions.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
