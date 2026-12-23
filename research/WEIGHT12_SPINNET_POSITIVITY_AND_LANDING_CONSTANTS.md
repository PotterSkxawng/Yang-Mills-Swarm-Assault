# report - E3 (Computation/Certification): all-spin positivity of a weight-12 degree-6 seam support, certified terminal-landing constants, and recoupling audit

**Role:** report, Campaign C08 (Constructive RG, `(CF)_SN`, spin-network positivity, terminal landing), Computation/Certification 3.
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN` (finite-algebra statements are labelled finite).

---

## 0. Verdict

1. **New finite theorem (`PROVED`).** The weight-12 closed support `A_3 = P01 ∪ P02 ∪ P03` on the `2^4` torus - three coordinate 2-tori through the origin sharing the two direction-0 links, with link-degree profile `{6:2, 2:18}` - has exact all-spin amplitude
   \[
   \operatorname{Amp}_{A_3}(a,b,c)=\frac{T(a,b,c)}{(a+1)^4(b+1)^4(c+1)^4},\qquad
   T(a,b,c)=\#\{(r,s,t)\in\mathbb Z^3: 0\le r\le a,\ 0\le s\le b,\ 0\le t\le c,\ |r-s|\le t\le r+s\},
   \]
   where `a,b,c≥1` are twice-spin labels (forced uniform on each plane block). Hence `Amp_{A_3}(a,b,c) ≥ 0` for **all** spins (strictly positive on the grid `1..4`, and in fact `T≥1` since `(0,0,0)` always contributes), and the full-spin activity `I(A_3;β)=Σ_{a,b,c≥1} t_a t_b t_c Amp_{A_3}(a,b,c) > 0` for every `β>0`. This is the first weight-12 **all-spin** positivity theorem and the first all-spin lattice family with degree-6 links (extends earlier working reports through weight 10 and the weight-8 `S_8` seam). Exact values: `Amp(1,1,1)=5/4096`, `Amp(2,1,1)=1/3456`, `Amp(2,2,1)=1/11664`, `Amp(2,2,2)=5/177147`.
2. **Second weight-12 class certified (`PROVED` finite).** The triangle-of-three-tori support `P01∪P02∪P12` (degree profile `{4:6, 2:12}`, weight 12) has fundamental amplitude `5/4608` (independent exact `sn_v3` integral, matching the 3-block triangle computation); all-spin positivity beyond the grid remains `OPEN`.
3. **Certified terminal-landing / constant audit (`PROVED` arithmetic; inherited conclusions).** (i) Wrapping constant: `|D| ≤ 16C n_0^4 r + 16C n_0^4 r^2` with `r=e^{-c a n_0}`; `32C` is the unconditional bound and `17C` holds iff `r≤1/16` (sharp: `r=1/8` gives `9/4>17/8`). Confirms report/109 and the erratum to the unqualified `17`. (ii) `(CB1)` thresholds are not interchangeable: rank-2 spectrum `(1,e^{1/8192}-1)` has `X_T=1/8192` but `ψ_T=2.441257220198×10^{-4} \in (1/4097,1/4096)` (exact Fraction enclosure), certifying `X_T≤1/8192 ⇏ ψ_T≤1/4097`. (iii) 6j signs replicated exactly: `{1/2 1/2 1;1 1 1/2}=-1/3`, `{1/2 1/2 0;1/2 1/2 0}=-1/2`, `{1/2 1/2 1;1/2 1/2 1}=+1/6`; scan gives `180/363` negative/nonzero in twice-spins `1..4` and `272/566` in `0..4`.
4. **Actual 4D SU(2) Wilson status unchanged.** `(CF)_SN`, `(UCA*)`, `E`, `(CB0)/(CB1)`, `(UPT)` and the Clay mass gap remain **`OPEN`**. Positivity/amplitude results here are exact finite-spin-network theorems; no a Clay-level result/a breakthrough claim.

---

## 1. Proof of Theorem 1 (all-spin positivity of the weight-12 degree-6 seam support)

**Support.** On the `2^4` torus let `P_{0μ}` (`μ=1,2,3`) be the four plaquettes in directions `(0,μ)` with the other two coordinates fixed at `0`. Each `P_{0μ}` is a `2×2` coordinate 2-torus; any two share exactly the two direction-0 links at `x_1=x_2=x_3=0` (`x_0=0,1`), and all three share the same two links. Thus `A_3=P01∪P02∪P03` has 12 plaquettes, two degree-6 links (6 faces each), and 18 degree-2 links (checked in `checks.py`: `{6:2,2:18}`).

**Block uniformity.** Each plane block is connected by its 18 internal degree-2 links; a degree-2 link forces equal spin on its two incident faces (`∫χ_j(g)χ_{j'}(g^{±1})dg=δ_{jj'}/(2j+1)`), so every nonzero decoration is constant on each block with labels `a,b,c` (twice-spin).

**Block tensor (report derivation, reused).** Integrating a `2×2` plane block over its six internal links with its two boundary links fixed yields
\[
T_j(A_0,A_1)=d_j^{-4}\,\chi_j(A_1A_0)^2,\qquad d_j=2j+1,
\]
following by gauge-fixing the two boundary links, using `∫χ_j(X)χ_j(XW)dX=χ_j(W)/d_j` and the class average; `∫_{G^2} T_j(A_1A_0)\,dA_0dA_1=∫_G T_j(V)\,dV=d_j^{-4}` reproduces the closed 2D torus amplitude. Gluing the three blocks along their common pair `(A_0,A_1)` (product Haar `A_1A_0=:V` is Haar on `G`) gives
\[
\operatorname{Amp}_{A_3}(a,b,c)=\prod_{i=1}^3 d_{j_i}^{-4}\int_G \chi_{a/2}(V)^2\chi_{b/2}(V)^2\chi_{c/2}(V)^2\,dV .
\]

**Character fusion.** With `φ_m:=χ_{m/2}` (twice-spin label `m`), the SU(2) character ring gives `φ_a^2=Σ_{k=0}^a φ_{2k}` and `∫φ_{2r1}φ_{2r2}φ_{2r3}=1` iff `|r_1-r_2|≤r_3≤r_1+r_2`, else `0` (integer-spin triple multiplicity). Therefore
\[
\int_G \varphi_a^2\varphi_b^2\varphi_c^2\,dV=\sum_{r=0}^a\sum_{s=0}^b\sum_{t=0}^c \mathbf 1_{\{|r-s|\le t\le r+s\}}=T(a,b,c),
\]
and, with `d_{a/2}=a+1`, the displayed formula follows. `T(a,b,c)≥1` from `(0,0,0)`, so `Amp_{A_3}(a,b,c)>0` for **all** `a,b,c≥1`; note the amplitude is not merely nonnegative, it is strictly positive. Since `t_m(β)=(m+1)I_{m+1}(β)/I_1(β)>0` for `β>0`, `I(A_3;β)>0` for every `β>0`.

**Independent check.** `sn_v3.SpinNet.fund_integral` (orientation-aware exact evaluator) on `A_3` returns `5/4096`, equal to `T(1,1,1)/(2^4)^3=5/4096`. The sibling `S_8=P01∪P02` returns `1/128`; the unrelated triangle class `P01∪P02∪P12` (`{4:6,2:12}`) returns `5/4608`.

---

## 2. Certified constants and inherited errata

- **Wrapping (`PROVED` arithmetic).** At side `n_0,2n_0`, `16n_0^4-(2n_0)^4=0`; the two KP volume errors are `16C n_0^4 r` and `16C(2n_0)^4 r^2=16C n_0^4 r^2`, so `|D|≤16C n_0^4(r+r^2)≤32C n_0^4 r` for `0<r≤1`. `17C` dominates `16C(r+r^2)` iff `16r^2≤r`, i.e. `r≤1/16`; at `r=1/8` the two-term bound is `9/4>17/8`. Thus the `17` in earlier working reports/106/107 requires `e^{-ca n_0}≤1/16` (as report/109 state); otherwise use `32C`.
- **`(CB1)` rank-2 separation (`PROVED` exact rational enclosure).** With `X_T=1/8192` and spectrum `(1,e^{X_T}-1)`, the second eigenvalue is `q=e^{1/8192}-1`, and `ψ_T=2X_T-\log(1+q^2)` (equivalently the stated transfer-gap combination) satisfies `2.441257220198×10^{-4}` with `1/4097<ψ_T<1/4096` (Fraction Taylor bounds in `checks.py`). Hence `X_T≤1/8192 ⇒ ψ_T≤1/4096` only; `ψ_T≤1/4097 ⇒ X_T≤x_*=1.2204796621×10^{-4}<1/8192` (report/111 consistent).
- **6j scan (`PROVED` finite exact).** Racah signs on twice-spin labels: values above; `1..4` gives `363` nonzero/`180` negative, `0..4` gives `566`/`272`. Recoupling positivity is basis-qualified; global `I(A)≥0` on **all** connected supports remains `OPEN`.
- **Pressure ceiling.** `1/(4e)=0.09196986<1/8`, consistent with report's `E ⇏ (UCA*)` counterexample class.

---

## 3. Red-team audit (hostile self-review)

1. **Scope of `A_3`.** `A_3` is lattice-embeddable on the `2^4` torus (periodic Wilson measure at `L=2`), not a finite support on infinite `Z^4`; the theorem does not claim `Z^4` embedding nor weight-12 positivity for other degree profiles. The two-seam triangle class `{4:6,2:12}` is only checked at fundamental amplitude (`5/4608`); all-spin positivity there is `OPEN`.
2. **No hidden decoration.** Degree-2 links force equal spins across each connected block; non-uniform labels give zero. Character fusion identity checked as polynomials `φ_a^2=Σ_{k=0}^a φ_{2k}` for `a≤6`, moments by Catalan `[1,1,2,5,14,42,132]`, and triple integral equals triangle indicator for `k_i≤4`. Formula verified independently by `sn_v3` at `(1,1,1)`.
3. **No overreach to Wilson.** Positivity of one connected-support family does not prove the `(CF)_SN` absolute-value KP norm, `(UCA*)`, terminal landing, or mass gap: a positive family still lacks a local FK/FKG structure and uniform `(BL)` bound (earlier working reports ceilings stand); the crossover reference smallness obstruction remains. All actual-Wilson statements stay conditional/`OPEN`.
4. **Constant audit.** `17` vs `32` and `X_T` vs `ψ_T` re-derived by exact `Fraction` arithmetic; inherited `5/4096`, `1/128`, `5/4608`, 6j counts agree with earlier working reports, no new erratum beyond the already-flagged wrapping factor.

---

## 4. Consumer bridge (C07/C16/C17; terminal landing)

- **C07 (non-KP positivity):** adds a weight-12 degree-6 all-spin positive connected support to the positive census; still no local FK/FKG/domain-Markov representation, so no uniform `(BL)`/`(X_avg)` gain.
- **C16/C17 (`(CF)_SN`, `(UCA*)`, L10):** supplies exact all-spin amplitude positivity for one new lattice class and confirms the wrapping `32` vs `17` repair in `(UCA*)⇒E`; the absolute-value KP norm of RG-evolved connected spin-network cumulants at crossover remains `OPEN`. O4 chain remains disjoint from `E`.
- **Terminal landing `(CB0)/(CB1)`:** the rank-2 separation is a hard threshold constraint for `(CB1)` (use `ψ≤1/4097` or `X≤1/8194`; `X≤1/8192` alone is insufficient). No actual-Wilson strong-coupling class theorem at `β_eff=O(1)` is obtained.

---

## 5. Reproduction

`python3 the working archive > the working archive` - **26 PASS / 0 FAIL**, ~13 s, pure stdlib (`fractions`, `math`). Sections: character ring/Catalan/triangle integral; `A_3` formula/table and `sn_v3` direct checks (`5/4096`, `1/128`, `5/4608`); 6j signs/scans; wrapping `32/17`; rank-2 `ψ_T` rational enclosure; pressure ceiling. `sn_v3_vendor.py` copied from `the working archive` (itself from report) with credit.

**Internal credits:** report (`sn_v3`, orientation audit), report (all-spin census through weight 10), report/104/105/106/107/109/110/111 (Opening-12 `(CF)_SN`/`(UCA*)`/terminal landing), report (S_8 block-gluing and 6j convention audit). No external claims used; no unlicensed material copied.

**Exact labels (once):** Theorem 1 (`A_3` all-spin positivity/exact formula) **`PROVED`**; `A_3` full-spin activity positivity **`PROVED`**; triangle class fundamental `5/4608` **`PROVED`** (finite); all-spin triangle class **`OPEN`**; wrapping `32`/`17` audit **`PROVED`**; rank-2 `(CB1)` separation **`PROVED`** arithmetic; 6j sign scan **`PROVED`** finite; global `I(A)≥0` for all connected supports **`OPEN`**; actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `E`, `(CB0)/(CB1)`, `(UPT)`, mass gap **`OPEN`**.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
