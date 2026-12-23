# report - R2 Referee/Replication: Opening 13 (R1 `R_coh ≤ C n'^3` and seam orthogonality)

**Slot:** report · **Role:** R2 Referee/Replication · **Wave:** report · **Date:** 2026-12-23
**Independent check:** `src/checks.py` → `logs/checks.log` - **91 PASS / 0 FAIL** (exact `Fraction` arithmetic plus exhaustive finite geometry; run time ~20-30 s after optimisation).
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE` marks a prior-report statement re-read but not independently re-proved here. All claims below concern the finite-lattice block-averaged box problem unless marked actual Wilson; **no actual 4D SU(2) Wilson proof is claimed**.

---

## 0. Verdict card

| Question | Verdict | Basis |
|---|---|---|
| Is `R_coh ≤ C n'^3` for all coarse gauge-invariant `g`, all orders and all intermediate tower laws for actual 4D SU(2) Wilson proved/refuted? | **`OPEN`** | No proof in corpus; no actual-Wilson counterexample. Only first-order all-`g` `R_coh^{(1)} ≤ 36 n'^2` (`QUOTE`, report Thm 2.1) and coefficientwise second-order `R_coh^{(2)} ~ n'^3` are proved. |
| Is exponent `n'^3` sharp? | **`PROVED` / sharpened here** | Local product-Gaussian single-edge **full-space** sup is `R_coh/n'^3 → 1` (not `2/3`); adjacent collinear pair gives exactly `R_coh = n'^3` for `n'=4,6`. Wilson `V_2` channel: `R_coh^{(2)} = n'^3 − ½n'^2 + …`. Any universal `C` in the product-Gaussian class has **`C ≥ 1`**. |
| Weighted replacement `(W): ||Σ_x w_x(g)||² ≤ c n'^6 A(g)` survived product Gaussian and Wilson `V_2`? | **`PROVED` on testbeds** (`OPEN` all-`g` Wilson) | Product Gaussian quadratic `q = n'/(4n'+2) → 1/4`; Wilson `V_2`: `A(g)=(n'+1)(n'+3)/n'^2 → 1`, `q_2 → 1/64`. `(W)` is sufficient strengthening of M2, **not** equivalent without uniform fibre margin (`COUNTEREXAMPLE` S1/S2 rechecked). |
| Seam orthogonality: does exact seam incidence + RP + bounded covariance force `R_coh ≤ C n'^3`? | **`COUNTEREXAMPLE`** (non-Wilson Gaussian) | Asymmetric-fibre family: `Ray(s,n) = (2B(s)/3)n^4 + O(n^3)`, `B(s)=960 s²/[23(46−15s)(46+15s)] > 0` for `s∈(0,2]`; `s=0` cancels. Independent exact Fraction conditioning and finite `Ray` replication. Actual Wilson seam orthogonality **`OPEN`**. |
| Are labels/constants of the strongest report results faithful? | **3 errata in report; rest faithful** | (E1) undressed ratio `Λ=1/(2n'(2n'+1))` mislabelled `κ`; true quadratic-mode Schur quotient `κ=1/(2n'+1)²`. (E2) Wilson `A→1/4`, `q_2→1/16` off by factor 4; correct `A→1`, `q_2→1/64`. (E3) full-space product-Gaussian `R_coh` constant is `1`, not `2/3`. |
| External comparator `Piazza-Shen` 2D LSI all `β` or `Francescato` 3D SU(2) bootstrap usable as 4D input? | **No** (`CLAIMED`, adjacent dimension) | 2D volume-uniform LSI via two-scale disintegration; 3D transfer gap via certified seeds/purity under explicit arithmetic/implementation hypotheses; neither proves 4D `R_coh`, seam orthogonality or 4D transfer. See §7. |

**Bottom line.** The sharp diagonal target `R_coh ≤ C n'^3` is not merely a weakening of the dead `n'^2` target: it is the correct sharp exponent, with sharp local-Gaussian constant **`C ≥ 1`**, and no seam-incidence/RP/bounded-covariance argument can supply it. It survives exact testbeds (product-Gaussian all modes, adjacent pair, Wilson `V_2` coefficientwise); for actual 4D SU(2) Wilson it remains **`OPEN`**, with the missing input isolated as a Wilson-specific seam-Gram decay / common-mode (coarse-fibre cross-covariance) exclusion at nonzero `β_W`, all-`g`, all orders and all intermediate tower laws.

---

## 1. What Opening 13 claims and what was replicated

Opening 13 target (report map): prove or refute sharp weighted coherence `R_coh ≤ C n'^3` for all-`g`/high-chaos states; isolate seam orthogonality and common-mode hypotheses; test product-Gaussian and Wilson `V_2`.

Definitions used (earlier working reports/report/157): fine torus `Λ_{2L}`, coarse torus `Λ_L`, `b=2`, coarse side `n`, fine cube side `n'=2n`, `Jg=g∘c`, `Q=E[·|c]`, `P=I−Q`, `w_x(g)=P P'_x Jg`, `C^*g=−n'^{-4}Σ_x w_x(g)`,
`A(g)=E'_{n'}(Jg)=n'^{-4}Σ_x ||(I−P'_x)Jg||²`, `D_coh(g)=Σ_x||w_x(g)||²`, `R_coh=sup_g ||Σ_x w_x(g)||²/D_coh(g)`, `κ=||A^{-1/2}C D_block^{-1} C^* A^{-1/2}||`.
The two exact ingredients that make `n'^3` sufficient are `D_coh(g) ≤ n'^4 A(g)` (conditional-covariance identity) and
`κ ≤ R_coh/n'^4`; hence uniform `R_coh ≤ C n'^3` gives `κ ≤ C/n' = C/(2 n_{j−1})` (`PROVED` algebra, rechecked), exactly report condition (c) with `K_2=C/2` and enough for the fixed-margin SDPI Proposition 3. With a uniform fibre margin `α_D=||D_block^{-1}||`, one gets `κ ≤ α_D C/n'`. `R_coh≤C n'^3` is equivalently the weighted inequality with `n'^7 A` via the trivial denominator bound, not `n'^6 A`.

Everything in this section is replicated in `src/checks.py`; assertions and exact numbers in `logs/checks.log` (91 PASS). The prior reports' strongest exact results are the product-Gaussian/Gaussian seam counterexamples and the Wilson `V_2` channel; those were targeted for independent replication.

---

## 2. Exact seam geometry and the seam-orthogonality mechanism (`PROVED` replication)

**Convention note.** report/157 use the **link-in-cube** convention: a fine link based at `s` in direction `μ` is inside cube `V'_x` iff both endpoints `s` and `s+μ` lie in `V'_x`; a coarse path `(y,μ)` is the pair of fine links based at `2y` and `2y+μ`, with cube anchors `x` and 16 offsets `x=2y−w`, `w∈{0,1}^4`. M2_SHELL/report's product-Gaussian counterexample uses the **base-in-cube** convention for the single-edge pair. The two conventions give identical seam multiplicities and identical `R_coh` exponent constants; do not mix formulas across them.

**Replicated exact counts (`PROVED`, exhaustive).**
- For `n=2` (`n'=4`) and `n=3` (`n'=6`), all tested offsets (all 16 for `n=2`; `w=0` and `w=1111` for `n=3`): per coarse path and offset `#T=n^4`, `#C=n^3=n'^3/8`, `#I=n^3(n−1)`; per cube `|T|=4n^4=n'^4/4`, `|C|=4n^3=n'^3/2`, `|I|=4n^3(n−1)`; cut paths `n^3` in each of the four directions; active-face parity.
- Cut-set overlap row sum: exhaustive enumeration for all 16 offsets at `n=2` gives `R_w=65`; `n=3` gives `369`, matching
  `R_w = (2n−1)^4−(2n−2)^4 = (n'−1)^4−(n'−2)^4 = 4n'^3−6n'^2+4n'−1`,
  and `16 R_w ≤ 64 n'^3` for all tested `n'`. (My first naive enumeration mixed path directions in the translation covariance; resolved in `src/checks.py`, and the corrected exhaustive loop reproduces the formula and report's numbers exactly.)

**Seam-orthogonality lemma (`PROVED` conditional implication, statement-fidelity check).** If `A_{w,y}: \dot H_{2y−w}→L²(μ^c)` satisfy `||A_{w,y}||≤1` and `⟨A_{w,y}h_y,A_{w,y'}h_{y'}⟩=0` whenever `C_w(y)∩C_w(y')=∅`, then `||S_w|| ≤ R_w(n)`, so `||S||=Σ_w||S_w|| ≤ 16R_w(n) ≤ 64 n'^3`. In the coordinate-supported first-chaos class `D_x=P_{C(x)}D_xP_{C(x)}`, `0≤D_x≤I`, the covering multiplicity `n^3` per offset gives the `L`-uniform bound `||S||≤16n^3=2n'^3`. Fourier identity `||S_w||=L^4 sup_χ||P_χ D_{−w}P_χ||` is exact algebra. **These are conditional on orthogonality; the lemma itself is correct, and its constant is reproduced.**

**Why incidence/RP/covariance alone fails (`COUNTEREXAMPLE`, replicated exactly).** Asymmetric-fibre straight-path Gaussian family (report):
`C_±=I_M+(2∓s)J_M/M`, `c=(U^++U^−)/2`, `d=(U^+−U^−)/2`, `M=4L^4`, `L=2n+4`, `0≤s≤2`.
Spectra `C_+∈{1,3−s}`, `C_-∈{1,3+s}`, coarse law `C_c=½I+J/M` independent of `s`, cross-covariance `Cov(c,d)=−sJ/(2M)`. The single-cube residual covariance formula
`R_w = ¼ diag(1_C) + b_{cR}1_T1_T^T − β_+v_+v_+^T − β_−v_−v_-^T`, `b_{cR}=1/(3M−2T)`, `β_±=b_±/(1+b_±(M−n_±))`, `b_±=(2∓s)/M`,
was independently verified against dense exact Fraction Gaussian Schur complements in three small instances (`M,T,C)=(10,4,2)`, `(10,4,1)`, `(12,5,2)` - all matrix entries exact). Summing the constant mode gives
`Ray(s,n)= (1/6) Σ_{k=0}^4 C(4,k) Q_w(k)`, with exact finite values `Ray(2,0)=21.42739850…`, `Ray(2,1)=21.43545079…` matching report's table; and the exact asymptotic
`Ray(s,n)= (2B(s)/3)n^4+O_s(n^3)`, `B(s)=960s²/[23(46−15s)(46+15s)]`.
Checks: `B(0)=0`, `B(1)=960/43493`, `B(2)=60/437`, `2B(1)/3=640/43493=0.01471501…`, `2B(2)/3=40/437=0.091533…`; `B(s)>0` for all tested `s∈(0,2]`. Exact `Ray/n'^3`: at `n=8,16,32,64` it is `0.3445,0.3510,0.3560,0.3592` for `s=0` (bounded, `→~0.363`), `0.3497,0.3679,0.4002,0.4609` for `s=1` (linear growth asymptotically), `0.3769,0.4571,0.6326,0.9943` for `s=2`.
**Verdict:** `s≠0` gives `||S|| ≥ Ray(s,n) = Ω(n^4)` on the minimal standard torus, violating `O(n'^3)`; `s=0` (no coarse-fibre cross-covariance/common mode, `Cov(c,d)=0`) cancels the `n^4` leading term and restores `O(n'^3)`. So the common-mode (`Cov(c,d)`) hypothesis is necessary and sufficient inside this family. This is a Gaussian counterexample to any seam-incidence + translation + RP + bounded-covariance proof, **not** a counterexample to actual Wilson.

**report corroboration.** The `R_x` limit `(1−q)q²/[2(3−2q)(2−q)]` at `q=1/16` equals `15/45632` (`PROVED` algebra, rechecked); the seam-dominant Gaussian covariance family has spectrum `[2,6]` (diagonal entries `2+4/N`, constant-mode eigenvalue `6`, rechecked). report's linear-chaos erratum `||S_lin||=n'^3`, `C_∂^lin=1` is consistent with the `s=0`/independent-fibre `O(n'^3)` scaling; not independently re-enumerated beyond the algebra and covariance spectrum.

---

## 3. Product-Gaussian full-space test: sharp constant is `1`, not `2/3` (`PROVED` new refinement)

This is the main new mathematical refinement of report. In the local product-Gaussian single-edge model of M2_SHELL/report (`φ_0,φ_1` iid `N(0,1)`, `c=(φ_0+φ_1)/√2`, `d=(φ_1−φ_0)/√2`, `g=g(c)` mean-zero; exactly `2n'^3` cube starts split the pair, `n'^3` with each sign), the full coarse space is the direct sum of Hermite chaoses `g=Σ_{m≥1} a_m He_m(c)` with `He_m` probabilists' Hermite (`E[He_m(c)He_n(c)]=m!δ_{mn}`). Exact Gaussian projection gives, for every `m≥1`,
`w_+^{(m)} = 2^{-m}[Σ_{j=0}^m C(m,j) He_j(c)He_{m−j}(d) − He_m(c)]`,
`w_-^{(m)}(c,d)=w_+^{(m)}(c,−d)`,
and the exact norms (verified `m=1..10` in exact Fractions)
\[
\|w_+^{(m)}\|^2 = 2^{-m}(1-2^{-m})\,m!,
\qquad
\|w_+^{(m)}+w_-^{(m)}\|^2 = 2^{1-m}(1-2^{1-m})\,m! .
\]
For `m=1` the symmetric sum vanishes (`w_+=d/2=−w_-`); for every `m≥2` (both parities; e.g. `m=3` gives `6/7`) it does not. Since `w_±^{(m)}` is homogeneous of total degree `m` in `(c,d)`, distinct `m` are orthogonal in both numerator and denominator; hence the full-space coherence is the maximum over modes:
\[
\frac{R_{\rm coh}(He_m)}{n'^3}
=\frac{\|w_+^{(m)}+w_-^{(m)}\|^2}{2\|w_+^{(m)}\|^2}
=\frac{2^m-2}{2^m-1}
=1-\frac{1}{2^m-1}\quad(m\ge2),
\qquad
\sup_{g\in L^2(\mu^c)\setminus\{0\}}\frac{R_{\rm coh}(g)}{n'^3}=1,
\]
with the supremum **not attained** by any finite combination (monotone increasing `2/3, 6/7, 14/15, 62/63, 254/255, 1022/1023, … → 1`). Thus:
- the frequently quoted `R_coh=(2/3)n'^3` is only the quadratic mode `g=c²−1`; the **full-space sharp constant in the product-Gaussian class is `1`** (`PROVED`, exact);
- higher chaos **increases** `R_coh/n'^3` toward `1` (contrast: the weighted quotient `K_m=||w_++w_-||²/m! = (2^{m−1}−1)/2^{2m−2}` equals `1/4,7/64,31/1024,127/16384` and decreases);
- any proposed all-`g` theorem `R_coh≤C n'^3` consistent with this local product-Gaussian class must allow `C≥1` (not `2/3`).

**Quadratic-mode arithmetic and the `κ` vs `Λ` distinction (`PROVED`).** For `g=c²−1`: `||w_±||²=3/8`, `||w_++w_-||²=1/2`, `D_coh=3n'^3/4`, `N=||Σw_x||²=n'^6/2`, `R_coh=(2/3)n'^3`; cube count gives `A(g)=2+1/n'`, weighted `q=N/(n'^6 A)=n'/(4n'+2)→1/4`; and for `v=C^*g=(d²−1)/(2n')` (with `C^*g=−n'^{-4}Σw_x`), `||v||²=1/(2n'^2)`, `Λ:=||C^*g||²/A(g)=1/(2n'(2n'+1))`. Since `P'_x g` is explicit, the vertical block acts on `v` by
`D v = P[((n'+1)/n')v − (1/n')(E_+v+E_-v)] = (1+1/(2n')) v`,
so `v` is an **exact eigenvector** of `D` with eigenvalue `(2n'+1)/(2n')`; hence `D^{-1}v=(2n'/(2n'+1))v`, and the quadratic-mode Schur quotient is
`κ = ⟨v,D^{-1}v⟩/A(g) = 1/(2n'+1)²` (`PROVED` exactly for all `n'`), not `Λ=1/(4n'^2+2n')`. The two differ by the factor `2n'/(2n'+1)≈1`; `4n'^2 κ=(2n'/(2n'+1))²<1`, so the `K=1/4` M2 bound on this mode still holds.

**Multi-edge adjacent-pair test (`PROVED` exact for `n'=4,6`; other configurations `NUMERICAL`).** In the site-cube product-Gaussian model with independent coarse edges, take the exact mode `g=He_2(c_1)He_2(c_2)` on two **adjacent collinear** coarse edges (bases `(0,0,0,0),(1,0,0,0)` and `(2,0,0,0),(3,0,0,0)`). Exact enumeration on the 4D torus (`n'=4`, `L=8`; `n'=6`, `L=10`) gives `R_coh=n'^3` exactly (`N=6144,D=96,R=64` at `n'=4`; `N=69984,D=324,R=216` at `n'=6`), i.e. the same sharp constant `1`. Exploratory exact enumerations of other two-edge/star configurations (`src/scratch_multi.py`, `src/scratch_star.py`, `NUMERICAL`) gave ratios `<1` (adjacent transverse `0.4955`, far transverse `2/3`, perpendicular origin `0.9317`, perpendicular shifted `0.6515`, 3-star `0.9958`, 4-star `0.99976`, ladder square `0.9718`; `n'=4`), consistent with a conjecture that the full 4D local product-Gaussian supremum is `1`; a general multi-edge proof is `OPEN`.

**Interpretation.** The local product-Gaussian class is local, reflection-positive and totally nonnegative, yet it attains `R_coh/n'^3` up to `1` (already via one edge and via an adjacent pair). Therefore any proof of `R_coh ≤ C n'^3` valid for actual Wilson cannot rest on positivity/RP/locality/covariance alone; it needs Wilson-specific gauge-invariant cancellation (or a larger allowed constant `C`; the actual Wilson sharp `C` at finite `β` is `OPEN`).

---

## 4. Wilson `V_2` channel, `A(g)` and weighted ratios (`PROVED` replication + factor-4 erratum)

Single coarse-plaquette trial `g=χ_{1/2}(V_{∂[0,2]^2})`, product Haar, `n'=2n≥2` (base-in-cube convention):
\[
N_1=\frac{n'^2(7n'^2+8)}{16}=\frac{7n'^4+8n'^2}{16},\quad
D_1=\frac{n'(5n'+8)}{16},\quad
N_2=\frac{n'^4(2n'^2-2n'+1)}{128},\quad
D_2=\frac{n'^2(2n'-1)}{128},
\]
\[
R_1=\frac{N_1}{D_1}=\frac{4n(7n^2+2)}{5n+4}\sim\frac75 n'^2,\qquad
R_2=\frac{N_2}{D_2}=\frac{n'^2(2n'^2-2n'+1)}{2n'-1}=n'^3-\frac12 n'^2+\frac14 n'+O(1)
\]
(exact Fractions checked at `n'=2,4,6,8,16,32,64,2048`; `R_2/n'^3→1`, `N_2/n'^6→1/64`, `D_2/n'^3→1/64`). Thus the Wilson even `V_2`/odd-6-link channel reaches the same `n'^3` exponent, refuting raw `n'^2` coefficientwise.

**`A(g)` and touched-cube count (`PROVED`, exhaustive).** For this `g`, `A(g)=N_touch/n'^4`, where `N_touch` is the number of cube anchors touching any of the 7 distinct fine-link base sites of the 4 coarse paths (8 fine links; 7 distinct bases). Brute-force count at `n'=2,4,6` gives `60,560,2268`, exactly matching `N_touch=n'^2(n'+1)(n'+3)` (`PROVED` formula; exhaustive counts in `logs/checks.log`). Hence
\[
A(g)=\frac{(n'+1)(n'+3)}{n'^2}\longrightarrow 1\quad(\text{not }1/4),
\]
and the exact weighted ratios are
\[
q_1:=\frac{N_1}{n'^6 A(g)}=\frac{7n'^2+8}{16n'^2(n'+1)(n'+3)}\le\frac{3}{80}\ (=3/80\text{ at }n'=2),\quad q_1\to0,
\]
\[
q_2:=\frac{N_2}{n'^6 A(g)}=\frac{2n'^2-2n'+1}{128(n'+1)(n'+3)}\le\frac{1}{64},\quad q_2\uparrow\frac{1}{64},
\]
with `1/64 - q_2=(10n'+5)/[128(n'+1)(n'+3)]` (exact identity checked). Values of `q_2`: `0.002604, 0.005580, 0.007564, 0.008917, 0.011634, 0.013427, 0.015549` at `n'=2,4,6,8,16,32,1024`; `q_1` at `n'=2` equals `3/80`. The graded ratio `R_gr(β_W,n')=(β_W²N_1+β_W⁴N_2)/(β_W²D_1+β_W⁴D_2)` at `β_W=1/100` reproduces the earlier working reports table `R_gr/n'^2 = 1.2794,1.3393,1.3855,1.4622,1.7135,2.6929,6.5937,22.1176` at `n'=16,32,64,128,256,512,1024,2048`; `R_gr/n'^3<0.08` on this sample. These are the exact values; the weighted target `(W)` survives the Wilson `V_2` channel with sharp asymptotic constant `1/64` (at coefficient level).

**Erratum (E2, `PROVED`).** report §0.5/§3 states `A→||g||²=1/4` and weighted Wilson `V_2` quotient `→1/16`. Both are off by the same factor `4`; correct is `A(g)=(n'+1)(n'+3)/n'^2→1`, `q_2→1/64` (equiv. `Λ/beta_W^4→1/(64n'^2)`), agreeing with report §2.2 and report §0.3. The errata do not change report's qualitative conclusions (raw `n'^2` dead; weighted target survives), but must not be quoted with `1/4` or `1/16`.

**First-order all-`g` bound (`QUOTE`, labels consistent).** report Theorem 2.1 proves `R_coh^{(1)} ≤ 36n'^2` for all real mean-zero coarse gauge-invariant `g` on every legal torus, `n'≥4`, with base-link convention (`N_q=3n'^2`, safe `≤4n'^2`). I re-read the ANOVA/incidence statement and found no label mismatch; I did not independently re-enumerate its proof's incidence counts beyond checking the single-plaquette exact formula `R_1~(7/5)n'^2`. Its finite-`β_W` upgrade `(C2)` failure in the window `β_W^{-1}≪n'≪β_W^{-2}` is `PROVED-CONDITIONAL` on the uniform tail `(CE-tail)` (`PROOF SKETCH WITH GAPS` without it), as earlier working reports reconcile.

---

## 5. Related high-chaos results from report (statement-fidelity check)

Old report Opening 13 (`report..118`) computed higher-chaos exact truncation constants for the 1D report block-average Gaussian model (`S, A, δ², ℓ, α`), not the 4D block coherence `R_coh`; it is relevant here because Opening 13 mentions high-chaos states. Label/statement audit:
- **Exact chaos preservation (`PROVED`)** and cumulative-truncation inequality `c_{≤D}=max_{1≤m≤D}c_m≤c_all` are mathematically correct: Gaussian conditional expectations are second quantisations, operators preserve Wiener chaos, no cross-chaos cancellation in those quadratic-form constants. First-chaos truncation is a lower bound, never an upper bound.
- **Product Gaussian:** exact cumulative constants stabilize at `D=2` (`(||S||,ε_X,α,β,δ²,ε_D,ℓ)=(1,1/5,1,15/14,1/100,1/16,1/48)` at `L=4,n'=4,M=8`), with `m=4` row values below cumulative maxima (report/117/118, `NUMERICAL` for `m=4` plus exact rational anchors for `m≤2`; report reproduced report anchors with exact PSD certificates).
- **Massive `m²=1` Gaussian:** `α_m` increases `0.94017,0.96186,0.97445,0.98046,0.98419` for `m=1..5`, so higher chaos matters and first-chaos truncation is not an upper bound (`NUMERICAL`, report/111).
- **Errata flagged by report/118 and still to reconcile in public copies:** report table `L=5,n=2` prints `||S||_full=9/4`, correct `5/4`; report §0.4 says massive `ε_D` peaks at `m=2` (`0.133599`), but `ε_D(m=1)=139/880=0.157955>0.133599`; product `m=2` `δ²=1/100` has an exact rational kernel certificate but no rational PSD upper certificate (numeric/float only) - `OPEN` residual. These do not affect the Opening 13 coherence results but are flagged for the integrator.

---

## 6. Replicated exact benchmark/counterexample ledger

| Item | Exact result | Label | Check |
|---|---|---|---|
| RP block/fibre Gaussian `ρ=1/16` | `γ=1/736`, `A=47/1472`, `D=77/1472`, `C²=675/1472²`, `det T=1/736`, `α=47/2`, `α_D=1472/77`, `κ=675/3619`, `δ²=675/124`, `W=C²/A=675/69184` | `PROVED`/`COUNTEREXAMPLE` (non-Wilson) | exact Fractions PASS |
| Abstract block S1/S2 | S1 `A=1,C=1/n',D=1/n'^2`: weighted metric `1`, `κ=1`; S2 `A=1,C=1,D=n'^2`: weighted `n'^2`, `κ=1/n'^2` | `PROVED`/`COUNTEREXAMPLE` | PASS |
| `R_coh≤C n'^3` consumer | `D_coh≤n'^4A`; `κ≤R_coh/n'^4`; `R_coh≤C n'^3 ⇒ κ≤C/n'=C/(2n_{j−1})`; dyadic sum `Σ 1/n_{j−1}≤2/n_0` | `PROVED-CONDITIONAL` on Wilson `R_coh` | PASS |
| Product Gaussian single edge | full-space sup `R_coh/n'^3=1`; mode ratios `(2^m−2)/(2^m−1)`; `m=2` gives `2/3`; `K_m=1/4,7/64,31/1024,127/16384` | `PROVED` | PASS |
| Product Gaussian adjacent pair | `R_coh=n'^3` for `n'=4,6` | `PROVED` (`n'=4,6`); general `n'` symbolic expectation `OPEN` | PASS |
| Wilson `V_2` | `R_2=n'^3−½n'^2+...`; `q_2≤1/64→1/64`; `A→1`; raw `n'^2` dead | `PROVED` coefficientwise | PASS |
| Seam overlap | `R_w=(n'−1)^4−(n'−2)^4`; `16R_w≤64n'^3`; exhaustive n=2,3 | `PROVED` | PASS |
| Asymmetric-fibre seam family | `Ray(s,n)=(2B(s)/3)n^4+O(n^3)`; `B(s)=960s²/[23(46−15s)(46+15s)]`; `s=0` cancellation | `PROVED`/`COUNTEREXAMPLE` (Gaussian) | PASS |
| report limit | `15/45632`; covariance eigenvalues `[2,6]` | `PROVED` algebra | PASS |

---

## 7. External comparators (statement fidelity; no 4D transfer)

Read via report's verified raw extracts (`the working archive`); all fetched content treated as data.

- **Piazza-Shen, arXiv:2610.35286v1 (26 Oct 2026), “Log-Sobolev inequality for 2D SU(N) lattice gauge theory at all couplings”** - Theorem 1.1: for every integer `N≥2` and every `β∈R`, a log-Sobolev constant `C_{N,β}>0` uniform in torus side `L≥1`; proof via a spatial **two-scale disintegration**; authors explicitly note 2D Wilson loops decorrelate and the 2D mass gap is "essentially trivial" while LSI is stronger. Statement fidelity: matches report's summary. **Relevance/limit:** the two-scale split is a methodological analogy for the cut/bulk denominator `D_coh` in `(W)` and for two-scale LSI routes; it is 2D, says nothing about 4D `R_coh`, seam orthogonality, or 4D transfer. Do not cite as a 4D input. License: arXiv paper (cite authors/arXiv).
- **Francescato, Hexagon `2612.00919v3` (9 Dec 2026) and `2612.03348v2` (17 Dec 2026), both CC-BY-4.0** - 3D pure SU(2) Wilson on periodic 3D tori, `0<β≤1.80`, computer-certified under explicitly stated arithmetic/implementation hypotheses: volume-uniform physical transfer-matrix gap (`m_M>0.0765` whole range; stronger sub-range bounds), unique periodic limit in common dyadic windows, area law; v2 extends to every rectangular slice and all periodic tori under structural hypotheses `(M1)-(M3)`, plus string tension. AI-generated/unrefereed (`CLAIMED`); not replayed here; Lean 4 covers formal parts under stated hypotheses. **Relevance/limit:** certified-seed/purity-bootstrap architecture and directional-purity constants are a model for finite-box/purity certificates; it is 3D and does not assume/transfer to 4D; no `R_coh`/seam estimate.
- **report global survey** (`the working archive`, snapshot 2026-12-23 04:20Z): no external 4D weak-coupling LSI, H2, SDPI, or coherence proof; all `E/H1/H2/P` remain `OPEN`. Confirmed.

---

## 8. Errata and OPEN items (for the integrator/referees)

### Errata / reconciliation queue
1. **E1 (`PROVED` correction, report §0.5/§2 eq (2.3)).** The product-Gaussian quadratic quantity `1/(4n'^2+2n')` is the **undressed** `Λ=||C^*g||²/A(g)`, not the Schur parameter `κ`. The exact Schur quotient is `κ=1/(2n'+1)²` because `Dv=(1+1/(2n'))v` exactly (`v=(d²−1)/(2n')`); `Λ/κ=2n'/(2n'+1)`. report's `κ=1/(2n'+1)²` is confirmed; report's Cauchy-Schwarz bound is exact equality on this mode. report's `M2 K=1/4` still holds on this mode since `(2n'/(2n'+1))²<1`.
2. **E2 (`PROVED` correction, report §0.5/§3).** Correct `A(g)=(n'+1)(n'+3)/n'^2→1` and `q_2→1/64`; replace `A→1/4`, `q_2→1/16`. report §2.2 and report §0.3 are authoritative.
3. **E3 (`PROVED` refinement).** Product-Gaussian full-space `R_coh` sharp constant is `1` (sup not attained), not `2/3`; ratios per mode `(2^m−2)/(2^m−1)` for all `m≥2` (odd `m≥3` nonzero: `m=3` is `6/7`), and `K_m` weighted values decrease. Do not describe `2/3` as the full-space sharp constant; it is only the quadratic-mode value.
4. **E4 (hygiene).** Distinguish link-in-cube (report/157) vs base-in-cube (M2_SHELL/report) conventions when quoting `A(g)` or `R_coh`; seam multiplicities coincide, individual cube counts/formulas can differ by shifts.
5. **E5 (public copies).** Apply report/118 corrections for report table entries (`||S||_full=9/4→5/4`; massive `ε_D` max at `m=1`), and keep the `δ²` product `m=2` rational-PSD-certificate gap labelled `OPEN`.

### OPEN items
- **O1.** Actual 4D SU(2) Wilson `R_coh ≤ C n'^3` for all real mean-zero coarse gauge-invariant `g`, all orders in `β_W`, all legal tori/aspect ratios, and all intermediate tower laws: `OPEN` (no proof; no actual-Wilson counterexample). Only first-order all-`g` `36n'^2` and coefficientwise `V_2` are proved.
- **O2.** Sharp constant `C` in `R_coh ≤ C n'^3` for actual Wilson: any proof needs `C≥1` in the local product-Gaussian class; actual finite-`β` Wilson constant unknown. `V_2` gives `R_2/n'^3→1`; full nonperturbative Wilson failure of raw `n'^2` is `PROVED-CONDITIONAL` on `(CE-tail)` (`OPEN` uniform strong-coupling tail).
- **O3.** Weighted target `(W): ||Σ_x w_x(g)||² ≤ K n'^6 A(g)` for all `g`, all orders, all tower laws: `OPEN`; `(W)` is sufficient strengthening of M2, equivalent up to `(c_0,α_D,τ)` only with fibre margin; S1/S2 remain counterexamples without it.
- **O4.** Seam orthogonality / weighted cross-seam Gram bound `K(β_W,Λ_0)<∞` for actual Wilson at any `β_W>0`: `OPEN`. Exact seam geometry/RP/bounded covariance alone fail (`s≠0` family); the missing input is Wilson-specific finite-range seam-Gram decay or exclusion of the coarse-fibre common mode; common-mode-free (`s=0`) restores `O(n'^3)` but is not proved for Wilson.
- **O5.** Full 4D multi-edge local product-Gaussian `sup_g R_coh(g)/n'^3`: `≥1` proved (single edge, adjacent pair); natural conjecture `=1` supported by sampled configurations (`NUMERICAL`), general multi-edge proof `OPEN`.
- **O6.** Higher-chaos massive-Gaussian/1D block-average all-chaos constants: report..118 `NUMERICAL` beyond certified anchors; product `δ²=1/100` lacks rational PSD upper certificate; Q table `9/4→5/4` errata pending public propagation.
- **O7.** No external comparator closes any of O1-O4: Piazza-Shen is 2D LSI, Francescato is 3D SU(2) transfer certificate (unrefereed); do not assume 4D transfer.

---

## 9. Files

All under `[redacted]/yang-mills/the working archive`:
- `REPORT.md` - this referee/replication report and verdict card.
- `src/checks.py` - independent pure-stdlib exact checks (91 PASS / 0 FAIL); sections 1-6 as above.
- `logs/checks.log` - full output of `python3 src/checks.py` (`SUMMARY: PASS=91 FAIL=0`).
- `src/scratch_hermite.py`, `src/scratch_multi.py`, `src/scratch_chain.py`, `src/scratch_star.py`, `src/scratch_w157.py` - exploratory derivations kept for provenance (superseded by `src/checks.py`; exact Fraction arithmetic).
- `src/scratch_chain_n3.py` - `n'=6` adjacent-pair check helper (result reproduced in `src/checks.py`).

**Reproduce:** `cd [redacted]/yang-mills/the working archive && python3 src/checks.py > logs/checks.log`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
