# report - Opening 12: Constructive RG and strong-coupling closure (B3 breach-constructive/adversarial)

**Slot:** report (B3 Breach-Constructive/Adversarial, Opening 12) · **Wave:** report · **Date:** 2026-12-23

**Labels (strict):** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `QUOTE`/`ERRATUM` only as ancillary tags. No actual 4D SU(2) Wilson estimate, mass gap, or Clay claim is made. All finite-torus/spin-network identities below are exact math for the stated finite object; none is a proof of `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(O4c)`, Smith `E`, or a 4D mass gap.

---

## 0. Verdict at a glance

1. **Actual-Wilson status is unchanged: `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `(O4c)` and Smith `E` all remain `OPEN`.** No breakthrough result is claimed.
2. **NEW exact terminal-landing result (`PROVED` analytic germ at `β=0`; finite-lattice coefficient).** For the exact one-step `b=2` straight-path SU(2) block pushforward, the **first genuine connected two-coarse-plaquette coupling** appears at order `β^10` on the bent two-coarse-plaquette boundary loop:
   - fine surfaces of area `≤10` bounding the pulled-back 12-link bent loop: **1** area-8 flat union (`I=1/128`) and **3** area-10 degree-2 surfaces (`I=1/512` each), none of degree `>2`;
   - exact fine expectation in powers of `r_1=c_1/c_0`: `E_f[χ_1(W_bent)] = 2 r_1^8 + 6 r_1^10 + O(r_1^12)`; in `β`: `β^8/32768 − 7β^10/1572864 + O(β^12)`;
   - prediction of **any** sum-of-single-plaquette-potential action matched to the exact one-plaquette marginal `a_1`: `P_bent = a_1^2/2 = 2 r_1^8 + O(r_1^12) = β^8/32768 − β^10/98304 + O(β^12)` (no `r_1^10` term);
   - **connected residual:** `E_f − P_bent = 6 r_1^10 + O(r_1^12) = (3/524288) β^10 + O(β^12) ≠ 0`.
   This upgrades report `TERMINAL_LANDING` §2.3 ("if present, starts at order ≥ β^10 (not computed)"): the connected multi-plaquette deviation is **present at β^10**, and its leading coefficient is positive and exact. Consequently a `(CB1)` reference action must contain genuine multi-plaquette terms already at order `β^10`; matching `a_1` (even by an arbitrary single-plaquette potential, not just a single Wilson coupling) cannot reproduce the bent two-plaquette coarse observable through `β^10`.
3. **Precise `(UCA*)` / `(CF)_SN` common specification supplied (§2).** `(UCA*)` (fixed reference, one common translation-invariant compatible activity family on all `n≥n_0`, `n_0≥n_0^crit(a,θ_*)`, `θ_*≤a/4`) implies `E` (`PROVED-CONDITIONAL` on standard KP, factor `17=16+1`). Literal `(UCA)` fails (`COUNTEREXAMPLE`, exact: `D=2.547285>2/137`). `(CF)_SN` is given a concrete absolute-value KP norm on connected spin-network cumulants; `(CF)_SN ⇒ (UCA*)` is `PROVED-CONDITIONAL` once the cumulants are taken as the activities of the exact exponential/cluster representation (otherwise `PROOF SKETCH WITH GAPS` as in the literature). `(UPT) ⇒ (UCA*)` is `PROOF SKETCH WITH GAPS`/immediate from the all-torus uniform KP hypothesis; neither is proved for actual Wilson.
4. **Recoupling positivity is class-limited; signed recoupling is unavoidable (exact checks).** `T = P_0⊗P_0 + (1/3)P_1⊗P_1` is positive in the spin-channel projector basis, while in the `δ/ε` pairing basis two coefficients are `−1/6`; `{1/2 1/2 1; 1/2 3/2 1} = −1/3` (exact Racah, single `z=3` term), positive control `{1/2 1/2 1; 1/2 1/2 1}=1/6`; the cube six-face fundamental spin network is `1/16`, not the refuted product `∏_e N_e=1`. Therefore exact positive local `δ/ε`-pairing gases are obstructed; global support positivity is proved only on restricted families (report/187/189/190), and the absolute-value connected-cumulant norm `(CF)_SN` is strictly stronger than positivity of `I(A)` and remains `OPEN`.
5. **O4 chain links and consumer constants verified exact; one erratum confirmed.** Exact checks: `c_G²γ_2=c_*`, `128β_0β_1=αβ/2=187/(18π^6)`, `B_L/A_L=17/(11π²)`, `M=4a+8` (`a=6,2,1,0 ↔ M=32,16,12,8`), exact order-`g⁴` product-rule count **463** (`1·4+3·9+1·9+3·16+15·25`), consumer thresholds `310547/33032192<2/137`, `1/4097<2/137`, `32^{15}128^2<63^{15}`, `32^{14}128^2>63^{14}`. **ERRATUM:** report's displayed refined product-rule formula `1·2²+3·3²+1·2²+3·3²+15·5²=437` is wrong (report's `463` is correct; report already flagged it). `M=32→8` holds only under the strengthened all-`n` localization `(LOC2*_∞)` plus `(O4c)`; all printed-only links `(O4c)`, `c_2≤B_L`, `(P)` remain `OPEN`.
6. **External frontier integrated (report, verified summary; no usable 4D estimate).** Shoal issues #8/#11 protocol; an external public claim Oct package `319ecd5` (existence, no unique limit/gap); Alpöge-Sussman (cite only, unlicensed, subsequential SU(2), one observable); Goldstein-Guevara 3D abelian Higgs (full Lean, not pure 4D YM); `balaban-lean`, Armstrong informalization, `bharathsrivats/fisher-lorentz-formalization` (strong-coupling area law, not gap), Cohen one-phase hierarchy, rStation/Grover purity bootstrap, Piazza-Shen 2D LSI, Yi Yu certificates. **None supplies `E`, `(H1)`, `(H2)`, `P`, `(CF)_SN` or `(UCA*)`.**

---

## 1. NEW exact result: connected two-coarse-plaquette coefficient at order `β^10`

### 1.1 Setup and objects
Let `G=SU(2)`, `b=2` straight-path block map `(Q_2 U)_{y,μ}=U_{y,μ}U_{y+e_μ,μ}` on a 4D torus (coarse side `n_0≥3`, so the local supports below embed without wrapping; the coefficient is a local analytic germ independent of `n_0`). Fine Wilson plaquette weight `w_β(U)=e^{β cos θ}=Σ_{n≥0} d_n c_n(β) χ_n(U)`, `d_n=n+1`, `c_n=2I_{n+1}(β)/β`, `r_n=c_n/c_0` (`r_1=β/4−β^3/96+β^5/1536+…`). Let `P_1` be a coarse plaquette in the `(0,1)` plane, `P_2` an orthogonal coarse plaquette in the `(0,2)` plane sharing one coarse edge; `W_bent` is the coarse 6-link boundary loop of `P_1∪P_2`, pulled back to a 12-link fine loop `L_bent = ∂(2×2 block in (0,1) ∪ 2×2 block in (0,2))`. Fine expectation of the pulled-back observable equals the exact coarse expectation (`PROVED`, Fubini/disintegration; report Lemma 1.1).

### 1.2 Surface enumeration (`PROVED` finite exact; reproducible)
Using exact fundamental Temperley-Lieb/epsilon loop evaluation (`src/spinnet_surfaces.py`, copied from report with credit) and exhaustive boundary-anchored backtracking in windows `(-2,4)×(-2,3)` and enlarged `(-3,5)×(-3,4)` (identical result, confirming no missed surface):
- area 8: **1** surface (the flat union of the two `2×2` blocks), integral `1/128`;
- area 10: **3** surfaces, all degree-2, each integral `1/512`;
- area 2,4,6: none; degree `>2` all-fundamental surfaces through area 10: none.
`src/terminal_b10.py` checks these counts/integrals, both windows, and the even-face exclusion (16 PASS / 0 FAIL).

### 1.3 Why no other configuration contributes at order `β^10` (`PROVED` finite parity/label argument)
In the exact expansion relative to the vacuum, a fine face of spin label `n` carries relative weight `d_n r_n(β)=O(β^n)`, so total `β`-order is `Σ_p n_p` at leading order. Mod-2 link parity forces the set of **odd-`n`** faces to have mod-2 boundary exactly `L_bent` (even-`n` faces contribute 0 mod 2). Exhaustive enumeration of face subsets with boundary `L_bent` and cardinality `≤10` finds only cardinality 8 (unique flat union) and cardinality 10 (3 surfaces):
- On the 3 area-10 supports every link has degree 2 including the boundary; link matching forces all labels equal, and the boundary label `1` forces all `n_p=1`.
- On the flat union (8 faces), `Σ n_p≤10` allows either all eight `n=1` (the `r_1^8` term), or one face `n=3` (order 10), or one extra `n=2` face (order 8+2=10). `n=3` vanishes because every flat-union link has degree 2 and meets a face or boundary label `1` (`∫χ_3χ_1=0`). Any distinct fine plaquette shares at most two links with the flat union plus its boundary loop (verified over the window; a distinct plaquette has at least two links outside the union and boundary loop), so a lone `n=2` face has at least two degree-1 links and zero Haar integral. Enlarged-window enumeration finds no other odd support of cardinality `≤10`.
Hence all-fundamental supports listed in §1.2 exhaust the order-`≤10` contribution.

### 1.4 Exact series and residual (`PROVED`)
Each fundamental fine face contributes `2r_1`; summing the surfaces of §1.2:
\[
E_f[\chi_1(W_{\rm bent})]
=\frac{(2r_1)^8}{128}+3\,\frac{(2r_1)^{10}}{512}+O(r_1^{12})
=2r_1^8+6r_1^{10}+O(r_1^{12}).
\]
For **any** sum-of-single-plaquette-potential coarse action `A(V)=Σ_p V_0(U_p)` (allowing arbitrary character coefficients `q_n(β)` in `ρ_0(W)=Σ_n q_n χ_n(W)`):
- On each of the three outer links of `P_1` (and of `P_2`) the link integral pairs the boundary fundamental `χ_1` with the character chosen on that plaquette, forcing `n=1` there; hence only the `q_1` terms of the two plaquettes contribute, with the coarse three-loop integral `I_triple=1/2`.
- The denominator `Z` and the one-plaquette marginal `a_1` differ from `q_1` only through closed coarse clusters containing a fixed plaquette; the smallest such cluster has 4 faces (`2×2` plane on a side-2 torus, order `q_1^4∼r_1^{16}`) or 6 faces (cube, order `q_1^6∼r_1^{24}`), so through order `r_1^10`, `a_1=q_1` and `Z=1` modulo `O(r_1^{16})`.
Thus matching `a_1` fixes the bent prediction to
\[
P_{\rm bent}=\frac{a_1^2}{2}=2r_1^8+O(r_1^{12}),
\qquad a_1=2r_1^4+32r_1^8+O(r_1^{10}),
\]
which has **no `r_1^{10}` term** (the next term `4·32/2 r_1^{12}=64r_1^{12}` is beyond). Therefore
\[
E_f-P_{\rm bent}=6r_1^{10}+O(r_1^{12})=\frac{3}{524288}\,\beta^{10}+O(\beta^{12})\neq0.
\]
In `β` directly: `E_f = β^8/32768 − 7β^10/1572864 + O(β^12)`, `P_bent = β^8/32768 − β^10/98304 + O(β^12)`, difference `3β^10/524288`. Both assertions and `r_1` coefficients are exact-Fraction checked in `src/terminal_b10.py`.

### 1.5 Consequence for `(CB0)/(CB1)` (`PROVED` analytic germ; consequence for actual 4D SU(2) is conditional/structural)
- The exact one-step coarse action is not a sum of single-plaquette potentials through order `β^10` (stronger than report's Wilson-only mismatch at `β^8`, ratio `8/27`, `a_1=β^4/128−β^6/768+β^8/1536+…`, `a_2=β^8/110592+…`).
- Therefore any `(CB1)` reference trajectory whose terminal reference action contains only single-plaquette couplings has a nonzero residual already at order `β^10`; residual control needs genuine multi-plaquette terms (or a bulk-subtracted comparison) at that order.
- `(CB0)/(CB1)` themselves remain `OPEN` for actual Wilson: `(CB0)_X` is exactly the fine one-box bound at scaled boxes (`PROVED` restatement, report §4.1), the strong-coupling frontier `β≤0.3626` (or `109/300`) is separated from crossover `β_eff≈1-2.2` by factor `≥2.76`, and no class theorem for the non-Wilson coarse action exists. Our result does **not** refute terminal landing; it sharpens its reference-action obstruction.
- The exact `r_1^10` residual is positive; it is not a claim about the sign of the full crossover action.

---

## 2. Precise `(CF)_SN` / `(UCA*)` common specification

### 2.1 Repaired `(UCA*)` (following report; labels `PROVED-CONDITIONAL`/`OPEN`)
Keep Smith/report data: `G=SU(2)`, fundamental representation, odd `L≥13`, `h≥h_F`, `a_N=L^{-N}`, exact-shooting `β_N(h)`, admissible `ℓ_0∈2M_Bℕ`, `D_N(h;S)=16 log Z_N(S)−log Z_N(2S)`. Define `(UCA*)`:

> There exist `a>0`, `θ_*≤a/4`, integer `m_*≥0` (`a_*=L^{m_*}`, `n_0=ℓ_0/a_*`), `K`, and admissible `ℓ_0` with `n_0≥n_0^{crit}(a,θ_*)`, and a **single** translation-invariant compatible family of polymer activities `w_*^{(N)}(P)` on finite connected `P⊂ℤ^4` such that for every `N≥K`: (i) the finite-volume polymer expansion of `w_*^{(N)}` on both the `n_0` and `2n_0` tori equals the exact terminal density `ρ_*^{(N)}`; (ii) `sup_{N≥K} sup_{x∈ℤ^4} Σ_{P∋x}|w_*^{(N)}(P)|e^{a|P|}≤θ_*`.

Here `n_0^{crit}(a,θ_*)` is chosen so that the KP wrapping bound gives `17 C(a,θ_*) n_0^4 e^{-c a n_0}≤2/137` (`c=1`/`c>0` standard KP constants absorbed in `C`; definition of the critical threshold only). **Quantifier order:** `∃(a,θ_*,m_*,ℓ_0,K)` with `n_0≥n_0^{crit}` *inside* the existential, `∀N≥K`, one compatible activity family, `sup_N`. No constants depend on `N`; `ℓ_0` and `m_*` may be astronomically large (report Q4).

**`(UCA*) ⇒ E` (`PROVED-CONDITIONAL`, standard Kotecký-Preiss).** Common translation-invariant specification gives one bulk free energy `f` on both tori; wrapping-polymer expansion gives `|log Z_{n_0}−n_0^4 f|≤C n_0^4 e^{-c a n_0}` and similarly for `2n_0`; subtracting yields `|D(ρ_*^{(N)};n_0)|≤17 C n_0^4 e^{-c a n_0}≤2/137`; exact defect invariance `D_N(h;ℓ_0)=D(ρ_*^{(N)};n_0)` gives `E`. `17=16+1` is a valid loose bound on `|16ε_{n_0}−ε_{2n_0}|`.

**Literal `(UCA)` fails (`COUNTEREXAMPLE`, exact arithmetic in `src/checks.py`).** `a=1, θ_*=0.1, n_0=2, u=0.01`: activity `u` on the `n_0` torus and `0` on the `2n_0` torus satisfies even `u e^a=0.02718≤θ_*≤a/4` on each torus separately, yet `D=16·2^4 log(1.01)=2.547285>2/137=0.01459854`. With a common single-site activity on both tori, `Z_n=(1+u)^{n^4}` gives `D=16 n^4 log(1+u)−(2n)^4 log(1+u)=0` identically for every `n` (checked `n=1,2,3,7`). The defect is the **common compatible specification**, not the numerical `θ_*` threshold.

### 2.2 Precise `(CF)_SN` definition (spin-network connected cumulants; our formalization, `OPEN`)
Fix a terminal scale `a_*=L^{m_*}` and torus `Λ_*` with `n_0` coarse sites. For `N≥K`, let `μ_*^{(N)}` be the exact terminal coarse probability measure on link variables `V`. For a finite set `A` of coarse plaquettes and labels `n_A∈ℤ_{≥1}^A`, let
`M_*(A;n_A) := E_{μ_*^{(N)}}[∏_{P∈A} χ_{n_P}(V_P)]`
be the joint character moment and let the **connected spin-network/Ursell cumulant** be
\[
U_*(A;n_A):=\sum_{\pi\vdash A} (|\pi|-1)!\,(-1)^{|\pi|-1}\prod_{B\in\pi}M_*(B;n_B),
\qquad U_*(\{P\};n)=M_*(\{P\};n).
\]
Choose a positive single-plaquette reference `V_0` with character weights `a_n^{ref}>0` satisfying `Σ_{n≥1}a_n^{ref}e^{a n}<∞` for some `a>0`. Define the absolute-value connected KP norm
\[
\|U_*^{(N)}\|_{{\rm SN},a}:=\sup_{x\inΛ_*}\sum_{\substack{A\ni x\\ A\text{ connected}}}
e^{a|A|}\sum_{n_A∈ℤ_{≥1}^A}\Bigl(\prod_{P∈A}a_{n_P}^{ref}\Bigr)\,|U_*(A;n_A)| ,
\]
where `|A|` is the number of coarse plaquettes (or fixed geometric cardinality; the choice is part of the definition) and `A` runs over connected supports in the plaquette-overlap graph (two plaquettes adjacent if they share a coarse link).

> **`(CF)_SN`.** There exist `ℓ_0, K, m_*`, a positive single-plaquette reference `V_0` with `a_n^{ref}>0` as above, and constants `a>0`, `θ_W` small enough for the standard Kotecký-Preiss cluster expansion in the connected remainder around `V_0` to converge, such that for all `N≥K` the exact terminal density factorizes as `ρ_*^{(N)} ∝ exp(−Σ_p V_0(V_p)−W^{(N)}(V))`, the connected part `W^{(N)}` has the exact spin-network cumulant expansion with vertex/edge recoupling amplitudes `W_Λ(m)` (not the refuted product `∏_e N_e`), and
> \[
> \sup_{N≥K}\|U_*^{(N)}\|_{{\rm SN},a}\le\theta_W .
> \]

**Logical relations (sharp labels):**
- **`(CF)_SN ⇒ (UCA*)`:** `PROVED-CONDITIONAL` if the connected cumulant weights `U_*` (or the equivalent connected part of `log Z` with the chosen reference) are by definition the polymer activities of the exact expansion and satisfy the KP bound `θ_W≤a/4`; then `(UCA*)` is immediate with `w_*=U_*` (no re-expansion needed). If one insists on deriving the exponential/polymer representation from a bound on a separately-defined connected remainder `W^{(N)}`, the implication is `PROOF SKETCH WITH GAPS` (standard cluster expansion; prior earlier working reports wording). We state both readings explicitly so "definitional" and "analytic" content are not conflated.
- **`(UCA*)` does not imply `(CF)_SN`:** `OPEN`/heuristic; a KP representation need not be the spin-network character-cumulant expansion.
- **`(UPT) ⇒ (UCA*)`:** `PROOF SKETCH WITH GAPS` (immediate if `(UPT)`'s "uniform KP representation on all admissible coarse tori for `A_K^W` and `A_K^W+W_{N,K}`" is a single compatible translation-invariant family at `K=m_*`; `(UPT)` is strictly stronger because it has all tori and perturbation stability). Conversely `(UCA*)` only constrains two tori and no residual `W_{N,K}`, so it does **not** give `(UPT)`/`(R_0)` (report).
- **`(CB0)` as written does not imply `(UPT)` or `(R_0)`:** `PROVED` in abstract positive-partition class (report; two-box `(CB0)` data cannot constrain disjoint torus sides).
- **`(CF)_SN` is NOT implied by global sign positivity `I(A)≥0`:** absolute values of connected cumulants are strictly stronger; termwise positivity fails at order `β^{2L^2+2}` on the two-plane tower `A_L` (report, exact alternating coefficients) even though `I(A_L)>0` for all `β>0`.

**Nonnegotiable restrictions for any candidate `(CF)_SN` proof:** sign handling for `W_Λ(m)` (6j recoupling can be negative); explicit vertex/edge amplitudes and reference weights `a_n^{ref}`; `(a,θ_W)` uniform in `N`, independent of torus side; no appeal to `∏_e N_e` or bare dual single-face positivity (refuted, see §3).

---

## 3. Recoupling positivity / obstruction (exact finite checks)

All checks in `src/checks.py` (exact Fractions; 31 PASS / 0 FAIL).

1. **Negative 6j (sign-indefinite recoupling).** Exact Racah sum for `{1/2 1/2 1; 1/2 3/2 1}` (twice-spins `(1,1,2;1,3,2)`): single `z=3` term, squared value `1/9`, sign `(−1)^3=−1` ⇒ **`−1/3` PROVED**. Positive control `{1/2 1/2 1; 1/2 1/2 1}=+1/6` (`z=2`, square `1/36`). Basis-change signs obstruct a globally positive recoupling tree.
2. **Seam tensor basis qualification (PROVED on all 256 tuples).** The 4-fundamental link tensor satisfies `T = P_0⊗P_0 + (1/3) P_1⊗P_1` (rank-1 singlet + rank-3 triplet projectors; positive coefficients `1,1/3`), while in the `δ/ε` pairing basis
   `T = (1/3)δ_{ae}δ_{cg}δ_{bf}δ_{dh} + (1/3)ε_{ac}ε_{eg}ε_{bd}ε_{fh} − (1/6)ε_{ac}ε_{eg}δ_{bf}δ_{dh} − (1/6)δ_{ae}δ_{cg}ε_{bd}ε_{fh}`
   with coefficients `(1/3,1/3,−1/6,−1/6)` (equivalently `(1/3,−1/6,−1/6,1/3)` in the four-pairing ordering; `T(0000…)=1/3`, `Tr T=4`). A single spin-channel decomposition is positive; the negative entries are basis-change/recoupling signs, and `T` lies outside the nonnegative `δ/ε` pairing cone. Hence **no positive local `δ/ε`-pairing/standard-loop gas** with positive loop fugacity represents SU(2) Wilson at any `β>0` (earlier working reports/earlier working reports); the no-go is **class-qualified**, not a no-go for all local spin-channel tensors or nonlocal representations.
3. **Genuine spin-network amplitude ≠ product `N_e`.** Cube six-face fundamental spin network `I_cube=1/16` (exact `eval_loops` check), whereas `∏_e N_e = 1`; confirms report's product-`N_e` formula was a surrogate and the exact dual is a signed spin-network contraction `W_Λ(m)`. Bare 2D exact torus is `Z_n=Σ_m(a_m/(m+1))^{n²}` (report/062/064), not the product surrogate.
4. **Global sign status (quotes/verified syntheses, not new proof here).** `I(A;β)>0` for all `β>0`, all spins/sizes on embedded surfaces (closed-form `∏_cΣ_d d^{2−2g_c}(I_d/I_1)^{F_c}>0`), on the two-cube seam (weight 12) and two-plane tower (report); complete `2^4` support positivity through weight 10 (report); `Z^4` exact amplitudes positive on enumerated weight `≤16` seam classes (`Σ B_exact=1920` at weight 12, average 16; `SEAM_ENUMERATION`). A negative **abstract non-embeddable** 4-plaquette support has `Amp=−1/8`, `I=−β^4/128+O(β^5)<0` (report), so general nonlocal connected-support positivity is false without lattice-embeddability; no negative lattice-embeddable support is known (`OPEN` for generic higher seams). Negative 6j and this abstract support do **not** by themselves prove a negative embedded `I(A)`; that remains `OPEN`.
5. **Consequence for `(CF)_SN`:** since cumulants have alternating signs even where support activities are positive (tower coefficients alternate, report; cube `1/16` recoupling), an absolute-value KP bound cannot be inferred from positivity/FKG-type arguments, and no positive local loop-gas majorant exists in the `δ/ε` class. `(CF)_SN` remains **OPEN**, and any proof must bound signed recoupling amplitudes `W_Λ(m)` in absolute value at the crossover.

---

## 4. O4 chain links and consumer constants (existence-side; audit)

**Status map (all conditional/OPEN for actual Wilson; exact checks in `src/checks.py`):**

| Link | Statement | Status | Exact/numeric consumer constants |
|---|---|---|---|
| `(O4a)` | `F_g(A)=E_T^{(k+1)}(U_A)−E_T^{(k+1)}(U_0)` holomorphic on bidisc, `|F_g|≤2M_0`, `F_g→ℓ̃`, `|F_g−ℓ̃|≤2K_1N_b³g²` on real square | `PROVED-CONDITIONAL` on Smith (B1),(B3)(a,b), Lemma 4.13 | `K_2=576eK_1/r_0²`; `N_b³g²≤g^{13/8}` |
| `(O4b+)` | `|e_T(g,A)−e_T(g,0)−g²F_2(A)|≤K_4N_b^a g^4`, `|F_2|≤K_2^F N_b³` | `PROVED-CONDITIONAL` on `(A1-C)` complex-B reading + Balaban printed inputs; `a=6` (report) | `a=6 ⇒ M=4a+8=32`; `a=2,1,0 ⇒ M=16,12,8` |
| `(O4b+)` sharpened | `a=0` on two-bond slice under all-`n` localized `(LOC2*_∞)`; connected Wick graphs `O(1)` anchored | `PROVED-CONDITIONAL` on `(LOC2*_∞)` + `(O4c)`; `OPEN` unconditionally | `M=8`; exponent `0+2+6=8`; 3 higher-order errors `O(g^{39/8})` |
| `(LOC2*)⇒(O4c)` | `|Π^{(2)}_{μν}(x)|≤C_5e^{−δ_1|x|}`, finite second moment, torus comparison; constants uniform in step/history/torus/g | `PROVED-CONDITIONAL` on named readings `(W),(H),(A),(TL)`+`(B5')` (report) or alternate `(OP),(ACT)` (report); print-only `OPEN` | 23 pairings `1+3+1+3+15`; exact product-rule monomials **463**; `≤575≤1024`; `δ_1=δ_0/2`, `κ_V=κ_0/2` |
| `(O4a,c)+(O4b+) ⇒ O6` | `β^B_{j+1}=b_j+c_2/u_j+O(u_j^{-2}(1+log u_j)^M)` with history/torus-uniform `c_2`, `M=4a+8` | `PROVED-CONDITIONAL` | `N_b≤g^{-1/8}` gives `N_b^6g⁴≤g^{13/4}`; tail `R=(8/δ_*)log(1/g)`, `N_b^6≤C log^{24}`, `Λ²=log²`, `R^6=log^6` ⇒ `24+2+6=32` |
| `c_2` uniformity / identification | `c_2≤B_L` (or `=B_L`) for all histories/steps; `c_2=c_*log L` | `OPEN`; `(O4a-c)` alone do **not** imply it (`COUNTEREXAMPLE` in exact Gaussian class: `∂_0∂_1F_2=θ+λ`, shifts `c_2` with residual unchanged) | `c_G=11/(3π²)=0.371511006688572`; `c_*=17/(3π⁴)=0.058173899443211`; `γ_2=51/121`; `c_G²γ_2=c_*`; `A_L=c_G log L`, `B_L=c_*log L`, `B_L/A_L=17/(11π²)`; `B_L(13)=0.149213105998`, `B_L(3)=0.063910560808` |
| Consumer `E` pinning | `(F1)+(F2)+(V4 one-box (P)) ⇒` Smith `E` via `(B°)` at `T_0(n)=ℓ_0L^n/2`, `ℓ_0≥32c_+` | `PROVED-CONDITIONAL`; `(P)/(E_D)/(A)/(R)` `OPEN` | `D_* = 2/137`; explicit bound `310547/33032192<2/137`; `1/4097<2/137`; `1/8192` one-box trace; ascent `32^{15}128^2<63^{15}` exact, `32^{14}128^2>63^{14}` fails; `ℓ_0` astronomically large (`c_+≈10^{5.67×10^8}` at `h=e^{20}`) |

**ERRATUM confirmed (`PROVED` arithmetic).** report §0(2)/§3 displays the refined product-rule count as `437=1·2²+3·3²+1·2²+3·3²+15·5²`; the correct labeled-factor product rule over `s` base factors gives `s²` per monomial: `1·4+3·9+1·9+3·16+15·25 = 463` (report §1.1; report §0 correctly flags report). The valid bounds `575` and `1024` and all conclusions of report are unaffected; only the stated exact count/formula must be corrected to **463**.

**Chain verdict:** O4 links are acyclic and each link is explicitly conditional; no unconditional `(O4c)`, no `(O4c)⇒c_2≤B_L`, no `c_2=B_L`, no `(P)`, no `E`. The exact `463` and consumer constants above agree on independent recomputation; no new counterexample to actual `(O4c)` was found.

---

## 5. External frontier integration (from report, verified summary; not inputs)

- **Protocol/statement fidelity:** Shoal `shoal/yang-mills-mass-gap` issues #8 (V-2 mode-separated replay) and #11 (V-5 full Alpöge-Sussman build ~9 h 54 m, standard axioms, subsequential, SU(2), one observable); never say "half solved"; frozen statement is also satisfied by a free field (humanise PR #339). Credit: <https://shoal.club/shoal/yang-mills-mass-gap>.
- **Existence architectures:** an external public claim Oct package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; 9,477 Lean files; Wightman QFT from Wilson lattice; **no unique infinite-volume limit and no mass gap**); Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only, do not copy files; SU(2), subsequential, one observable, 12,591 Lean files); Armstrong `yang-mills-informalization` (Apache-2.0) and `hairer/humanise-yang-mills` (CC-BY-4.0); Cohen "One phase or many?" equivalences.
- **Adjacent rigorous/Lean assets (not 4D pure YM):** Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; 3D abelian Higgs/scalar QED3, 396 Lean files, standard axioms, no sorry; Hexagon `2611.00321v2`, `2611.00369v2` CC-BY-4.0) and `scottnarmstrong/balaban-lean` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0; strong-coupling Wilson area law/exponential clustering, `4n|β_W|<1`, not gap); Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0; certified directional purity, not 4D); Misumi `2612.00849`; Shen `2611.39042`; Piazza-Shen `2610.35286`; Nissim `2510.22788`.
- **Conditional reductions / purity lineage (all `CLAIMED`, unrefereed, none closes `E/H1/H2/P`):** Smith Zenodo `24094979`; One Cube Hexagon `2610.00341v7`; v4 six-author Preprints `202611.1282.v4`; da Silva Jr Zenodo `25508176` (MIT); Maloney `24628312`; Rémondière `24287758`; George `23227070`; Agience/Sessford; arhancanli/yang-mills-mass-gap (no licence; internal AI referees only; threshold 0.058, `D(n)≥0.35n²` etc. candidate constraints only); an external public claim Haldane/Grover `2611.07400`; rStation <https://rstation.ai/problems/yang_mills/papers> #2/#4/#10/#11/#19 (AI-generated, no explicit licence, cite only; forced-Hessian `β_W<9/56`, purity `1/69` etc. unverified comparators); Yi Yu Zenodo `25530047` (SU(3) exact rational plaquette certificates at `β=6`, no continuum/gap, no licence).
- **Bottom line:** no external work gives a 4D weak-coupling estimate or closes `(CF)_SN`/`(UCA*)`/`(CB0)/(CB1)`/O4; external Lean/verification architecture is reusable only as methodology/statement-fidelity comparison, with licences honoured.

---

## 6. Files, reproducibility, checks

All in `[redacted]/yang-mills/the working archive`; pure Python 3 stdlib; no network; no writes outside slot (plus private inbox via `submit_public.py`).

- `REPORT.md` - this report.
- `src/spinnet_surfaces.py` - unmodified copy of report exact fundamental SU(2) loop-network evaluator/surface enumerator (credit report).
- `src/terminal_b10.py` → `logs/terminal_b10.log` - **16 PASS / 0 FAIL**: bent-loop surface enumeration, window stability, even-face geometric exclusion, exact integrals, exact `r_1`/`β` series and connected residual `3/524288`.
- `src/checks.py` → `logs/checks.log` - **31 PASS / 0 FAIL**: literal `(UCA)` counterexample, common-activity `D=0`, exact 6j `−1/3` and `1/6`, seam tensor projector identity/trace, cube spin network `1/16`, O4 constants/inequalities/count `463` vs erratum `437`.

Reproduce:
```sh
cd [redacted]/yang-mills/the working archive
python3 src/terminal_b10.py > logs/terminal_b10.log
python3 src/checks.py > logs/checks.log
```

---

## 7. OPEN items / blockers (explicit)

1. **`(CF)_SN`:** uniform absolute-value KP norm of connected spin-network cumulants at the crossover scale `a_*=L^{m_*}` along exact shooting - **OPEN**. Needs control of signed recoupling `W_Λ(m)` and reference weights; no local positive loop-gas majorant exists in the `δ/ε` class; bare dual/2D surrogates refuted.
2. **`(UCA*)`:** exact terminal polymer certificate with common specification, `n_0≥n_0^crit`, uniform in `N` - **OPEN**; `(UCA*)⇒E` conditional on standard KP.
3. **`(CB0)/(CB1)`:** actual 4D SU(2) terminal landing - **OPEN**; our exact `β^10` connected term sharpens the reference-action obstruction but does not refute landing. New: compute whether the `β^10` connected term and its sign persist at `β^12+`/crossover (mixed spins/degree-4 appear); assess multi-plaquette reference actions for `(CB1)`.
4. **Recoupling global sign:** existence of a lattice-embeddable closed support with negative `I(A;β)` remains **OPEN** (generic higher seams; embedded/towers/two-cube/weight-≤10 positive, weight-12 Z^4 exact positive on enumerated classes); all-spin nonlocal positive gas unconstructed.
5. **O4:** `(LOC2*)` from printed Balaban inputs, unconditional `(O4c)`, `c_2≤B_L`/`c_2=B_L`, v4 `(P)`, and Smith `E`/gap all **OPEN**. Erratum report `437→463` should be patched by integrator.
6. **Public submission:** see submission status in final reply / `logs/submit.log`.

---

## 8. Credit and licence lines

- Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2) and #11 (V-5).
- an external public claim, 2026 Yang-Mills Lean package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); related `an external public claim-YM-20261028` commit `3456e5e`.
- L. Alpöge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` - cite only; no licence file; do not copy files.
- KITP Yang-Mills Working Group statements 3 (2026-11-09) and 4 (2026-11-25).
- M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` (Apache-2.0), Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0); S. Armstrong `scottnarmstrong/balaban-lean` (Apache-2.0) and `yang-mills-informalization` (Apache-2.0); M. Hairer et al. `hairer/humanise-yang-mills` (CC-BY-4.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0).
- A. Francescato Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); T. Grover arXiv:2611.07400; an external public claim "periodic spin-one Haldane gap" (2026-09-24); Y. Meurice arXiv:2612.06189; H. Shen arXiv:2611.39042; J. Piazza & H. Shen arXiv:2610.35286; R. Nissim arXiv:2510.22788; T. Misumi arXiv:2612.00849; P. M. Aronow & P. Lopatto Hexagon `2610.00512v1` (CC-BY-4.0).
- Internal: report `TERMINAL_LANDING`; report `CONSTRUCTIVE_RG`; report/060/062/064 (Opening 7); report/186/187/188/189/190 (Opening 21 signs); report/219/223 (O4); report (bridge); report/291/294/320 (triage/route map); report `SEAM_ENUMERATION`; report external survey. Only report's 463-count and report enumerator code are reused/credited; all new checks are in this slot.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
