# C19 X1 Adversarial Red-Team: weighted `(I1)/I2`, exact OPE subtraction, Ward/F3 and reconstruction

**Role:** Campaign C19, Adversarial/Red-Team X1 · **Date:** 2026-12-23
**Reproducibility files:** `REPORT.md`; `checks.py` (pure Python 3.9 stdlib, deterministic, no file reads); `checks.log`.
**Certified checks:** `python3 checks.py` → **2663 PASS / 0 FAIL**.
**Labels (strict):** `PROVED` (complete finite/exact algebra or elementary proof checked here), `PROVED-CONDITIONAL` (from named unproved inputs), `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE` (finite/model/kinematic; never actual Wilson unless stated), `OPEN`.

---

## 0. Verdict at a glance

1. **The C19 algebraic spine survives hostile audit, with two repairs and one new hidden-uniformity counterexample.** The finite-state weight/floor classification, the exact `d_C≤5` minimal subtraction theorem, the `σ=1` margin and the `(IB_η)` consumer window all survive; the endpoint window is exactly `(0,1−κ]` if `P≤K` and `(0,1−κ)` if `P>K` (with the exact proof repaired below). No actual 4D SU(2) Wilson input is closed: the density/operator-representative floor, the `R_ν`-frame OPE with exact coincident subtraction, `(I1)`, `(I2)`, `E`/terminal hypothesis and the mass gap remain `OPEN`.
2. **Erratum R1 (finite-`N` bound, proof repair; criterion unchanged).** A prior report eq. (4.3) claims `R_j(η) ≤ R_*(a)=a^δ(1+log 1/a)^{P−K}` with the log factor “maximized at `j=0`”. For `r=P−K<0` the log factor `(1+(N−j)log L)^r` is maximized at `j=N−1`, not `j=0`, and the displayed bound is false at finite `N`. Explicit exact counterexample: `L=27,N=2,j=1,δ=2/3,r=−5` (`η+κ=1/3`) gives `R_1/R_* = 27^{−1/3}((1+2log 27)/(1+log 27))^5 > 5.7 > 1` (certified with rational `log 27` interval). Corrected universal bound: `R_j ≤ a^δ M` with `M=max(1,(1+log 1/a)^r)` (and `M=1` for `r<0`). The exact `(IB_η)` criterion `δ>0` works, `δ=0` bounded iff `r≤0`, `δ<0` fails, and hence `κ<1 iff ∃η∈(0,1)` all stand.
3. **New Counterexample/Obstruction H1 (hidden `d_C`-uniformity).** A prior report §3.4 and a prior report §3.4 treat the higher-channel tail `d_C≥8` as a convergent geometric sum `a²Σ_{r≥1}1/(L^r−1)` with unit constants. This requires a **uniform-in-`d_C` coefficient bound**, which is not stated in Smith Thm 7.43(b) for growing dictionaries and is not implied by the per-channel exponent bound `σ(w,d_C)<2`. Sharp exact threshold for `w=7, κ<1`: coefficients `C_{7+r}=L^{γr}` (dictionary truncated at `r≤N`) yield total exponent `σ_total=max(κ,γ−1)` for `γ>1`; at `γ=3` every individual channel has `σ_d=0<2`, yet `a²Σ_{r≤N}C_{7+r}S(r)≥1` for all `N`, i.e. total `σ=2` (critical, fails `(IB_η)` for every `η>0`). For `w=6,κ<1` the threshold is `γ<2` (base `σ=1`). Thus the C19 chain needs an explicit hypothesis `(H-OPE-unif)`: uniform-in-`d_C` channel constants (e.g. `C_{7+r}≤C L^{γr}` with `γ<3`, or a fixed finite dictionary with a remainder bound `O(a^η)` for `η<1`). This is a counterexample to the unqualified summability sentence, not to actual Wilson.
4. **Finite-state/weight audit.** prior reports Theorems 1-3 survive exact tests. Two precision repairs: (i) the non-atomic no-go argument uses metric balls `B_n` that need not be `F_j`-measurable; corrected statement: admissible weights are `w≤Cν(A_j)` on atoms, and on an **atomless sigma-field `F_j`** (every positive `F_j`-set splits) no positive admissible weight exists. Counterexample to the blanket wording: `F_j={∅,Ω}` on any probability space (including non-atomic) has `w≡1` admissible with `C=1`. (ii) Single-level atom-mass floor `m≤C p_min` does **not** imply the tower floor: explicit tower with terminal masses `(1/4,1/4,1/2)`, `F_1` masses `(1/2,1/2)` has `q_{1,N}=(1/4,1/2)`, `κ_N=3/8`; `m=1,C=2` satisfies `m≤Cp_min=1` but violates `m≤C min q=1/2`; normalized minimal constant is `max(1/κ_N,1/min q)=4`, and `C=1/κ_N=8/3` alone fails.
5. **Consumer-chain audit against primary Smith TeX (`sec01, sec06-sec10`).** (a) The minimal implication map is misstated when collapsed to one chain: **mass gap/spectral gap `Thm main-gap(c)` and coordinate clustering use only the terminal hypothesis `E`** (no `(I1)`/`(I2)`); **Wightman reconstruction `main-gap(b)`, Euclidean covariance `(a)` and full clustering `(d)` use `E+(SD)+(LF)+(FT)+(CAL)`, hence `I2`**; **`I1` is used only for the OPE/short-distance statement `main(c)`**. So Wightman needs `E+I2`, not `E+I1+I2`; `I1` is needed only on the route proving the `R_ν`-OPE/I2. (b) Standalone `Thm 11.5` (`s10:reconstruction-thm`) states only “Assume Hypothesis terminal”, but its proof invokes `(E1)` from `Prop 10.4`, which uses `Thm euclidean(ii)`/`F1,F3` (Ward `Thm 8.46`, hence `(FT)`/`I2`). The theorem statement omits `(SD),(LF),(FT),(CAL)`/`I2`; it must be read in the setting of `Thm main-gap` or those hypotheses added. (c) `Thm 8.46` (Ward/F3) is scalar-sector probes only; `s08:F3` is the stress tensor contact identity; `E1_scalar` is not independent of `I2`.
6. **Exact channel table re-certified.** `w=7`: `d_C=4→σ=3`, `5→σ=2` (critical), `6→β_N a L(1−a)/(L−1)≤2β_N a` (`σ=1`, log-free), `7→β_N a²N` (`σ=0+log`), `d≥8→β_N a²(1−a^p)/(L^p−1)`. `w=6`: `d=6→β_N aN` (`σ=1+log`, not `σ=2`), `d=7→β_N a(1−a)/(L−1)`. `d_C=0` unremoved gives `σ=7`. So exact subtraction of all `d_C≤5` is load-bearing; parity `w≥7` removes only the `d_C=6` log.
7. **`B_4` parity certificate reproduced exactly** on all 384 signed permutation matrices: `dim Λ²R⁴=6`, `V_4=Sym²(Λ²R⁴)` dim 21, `V_5=Λ²R⁴⊗(R⁴⊗Λ²R⁴/Λ³R⁴)` dim 120; invariants `(V_4)^{B4}=1,(V_5)^{B4}=0`; central signs `χ_{V4}(−I)=+21`, `χ_{V5}(−I)=−120`, `χ_{Λ²}(−I)=+6`; `Hom_{B4}(Sym^m R⁴⊗R⁴,V_4)=(0,3,0,12)` and `…,V_5)=(3,0,26,0)` for `m=0..3`; parity minima `7,6,7,6,7` for `m=0..4`. Parity does not exclude the even-dimensional `d_C=6` channel.
8. **Conditional mass-gap implication chain with all hypotheses typed.** `(H-I1-ext)+(H-OPE-ext)+(H-OPE-unif)+ exact d_C≤5 coincident subtraction + w≥6 + floor w_j≥c s_j^κ(log 1/s_j)^K, κ<1 (+ endpoint P≤K)` ⇒ `(IB_η)` for any `η∈(0,min(1,1−κ))` (with endpoint rule) ⇒ `(FT)` ⇒ `(I2)` ⇒ Ward/stress/F3 ⇒ (with `E`) `E1_scalar` on scalar `D_0` and scalar Wightman reconstruction on `H_0`; combined with `E` this gives `Thm main-gap(a),(b),(d)` and the spectral gap `main-gap(c)`. Actual Wilson `(H-I1-ext),(H-OPE-ext),(H-OPE-unif),(I1),(I2),E`, density floor and mass gap remain `OPEN`; no breakthrough actual-Wilson theorem.

---

## 1. Certified exact results and repairs

### 1.1 Channel summation and minimal subtraction (`PROVED` algebra; `checks.py` §A)
With `a=L^{-N}`, `s_j=aL^j=L^{j-N}`, `0≤j<N`, `q=d−w−κ`, the exact sum is
\[
S(q)=\sum_{j=0}^{N-1}s_j^q=\frac{1-a^q}{L^q-1}\quad(q\ne0),\qquad S(0)=N,
\]
valid for negative and fractional `q` (the earlier sign slip `L^m−1` for `q=−m<0` is avoided; both forms agree only after the correct orientation). The raw post-Ward pairing is `Raw=a^{w-7}S(d-w-κ)`, and uniformly
\[
\sigma(w,d,\kappa)=\max(7-w,\,7-d+\kappa),
\]
with critical log only at `d=w+κ`. After exactly subtracting all `d_C≤m`,
\[
\sup_{d≥m+1}\sigma(w,d,\kappa)=\max(7-w,\,6-m+\kappa),\qquad
\sigma_{\rm res}<2\iff w≥6\ \text{and}\ m>4+\kappa.
\]
Thus the unique minimal integer subtraction cutoff is `m_min(κ)=⌊4+κ⌋+1=⌊5+κ⌋` (`5` for `0≤κ<1`, `6` for `1≤κ<2`, `7` for `2≤κ<3`, …). Leaving `m_min−1` unsubtracted gives a critical `σ≥2` channel; unremoved `d_C=4,5` give `σ=3+κ,2+κ` independently of `w`; `d_C=0` gives `7+κ`. Exact identities were verified for integer and quarter-fractional `κ` on perfect-power `L` (`16`), plus direct-vs-closed on `L=3,16`, with the above threshold for all `w=4..9, κ∈{0,1/4,...,2}, m=3..9`.

### 1.2 Exact endpoint theorem and corrected finite-`N` bound (`PROVED`; `checks.py` §B)
Let `r=P−K`, `δ=1−η−κ`. The per-step ratio of the `d_C=6` lattice contribution to Smith's `(IB_η)` RHS is
\[
R_j(\eta)=\frac1{q_j}\,a s_j^{-(\eta+\kappa)}(1+\log(1/s_j))^{r}
=\frac1{q_j}\,a^\delta L^{-(1-\delta)j}(1+(N-j)\log L)^r,\qquad q_j≥1.
\]
**Theorem (exact window).** For `L≥2`, `N≥1`, `δ=1−η−κ`, and fixed `r∈R`:
- `δ>0`: `sup_j R_j ≤ a^δ max(1,(1+\log(1/a))^r)→0`.
- `δ=0`: `R_j ≤ max(1,(1+N\log L)^r)`; bounded as `a→0` **iff `r≤0`** (for `r<0`, `R_0→0`; for `r>0`, `R_0=(1+N\log L)^r→∞`).
- `δ<0`: diverges for every fixed `r` (at `j=0` if `r≥0`; at `j=1`, `a^δ L^{-(1-\delta)}(1+(N-1)\log L)^r≈a^{-|\delta|}N^r→∞` if `r<0`).

Proof: for `r≥0`, both `L^{-(1-\delta)j}≤1` and `(1+(N-j)\log L)^r≤(1+N\log L)^r`; for `r<0`, `(1+(N-j)\log L)^r≤1`, giving `R_j≤a^\delta`, while `j=0` gives `R_0=a^\delta(1+N\log L)^r`; `δ<0` as stated. Hence `κ<1` is necessary and sufficient for a nonempty window; the exact window is `(0,1−κ]` if `P≤K` and `(0,1−κ)` if `P>K` (intersected with Smith's `(0,1)`; for `κ=0, P=K` any `η<1` works).

**Counterexample to a prior report (4.3).** Take `L=27,N=2,j=1,δ=2/3,r=−5` (i.e. `η+κ=1/3`, `P=0,K=5`). Then
\[
\frac{R_1}{R_*} = L^{-(1-\delta)}\Bigl(\frac{1+N\log L}{1+(N-j)\log L}\Bigr)^{-r}
=27^{-1/3}\Bigl(\frac{1+2\log 27}{1+\log 27}\Bigr)^5>5.7>1,
\]
certified by exact rational bounds `ln 3∈[lower,upper]` from the positive series `ln3=2Σ_k (1/2)^{2k+1}/(2k+1)` with explicit remainder `(4/3)a_K`. The repaired bound replaces `(1+N\log L)^r` by `max(1,(1+N\log L)^r)`; the theorem's criterion and all downstream conclusions are unchanged. The `a^{-ε}` slack in Smith's `(FT1)` does not alter the criterion: `δ>0` absorbs any `ε<δ`, `δ=0` with `O(1)` bound is `≤C a^{-ε}` for every `ε>0`, and `δ<0` fails for `ε<|δ|`.

**Per-step vs summed example** re-certified exactly: `L=4,N=4,η=1/2,κ=0,P=K=0`, spike `A` only at `j=3`: `A_per=128`, `A_sum=1920`, ratio `15`.

### 1.3 Hidden `d_C`-uniformity counterexample (`COUNTEREXAMPLE` model; `checks.py` §C)
Let `w=7, κ<1, L=3`, subtract all `d_C≤7` and let channels `d=7+r` (`r=1,...,N`) have coefficients `C_{7+r}=L^{γr}`, with `N=log_L(1/a)` so the dictionary size grows with the cutoff. Each fixed channel has
\[
\sigma(7,7+r,\kappa)=\max(0,\kappa-r)=\kappa\quad\text{at }r=0,\quad 0\ \text{for }r≥1\ (\kappa<1),
\]
so every individual channel satisfies `σ_d<2`. The `r`-th term in the raw sum is `C_{7+r}S(r−κ)≈L^{γr}L^{-(r-κ)}=L^κ L^{(γ-1)r}` (`r>κ`). Therefore for `γ>1`,
\[
\mathrm{Raw}\asymp a^{-(\gamma-1)}\quad(\text{times constants}),\qquad
\sigma_{\rm total}=\gamma-1\ \ (\text{or }\max(\kappa,\gamma-1)\text{ if }\kappa>0).
\]
At `γ=3`: for every `N≥1`, the last term (`r=N`) alone gives
\[
a^2L^{3N}\frac{1-a^N}{L^N-1}=a^2L^{2N}\frac{1-a^N}{1-L^{-N}}
=\frac{1-a^N}{1-L^{-N}}\ge1
\]
(exact check; `>1` for `N≥2`), so the full sum is `≥1`. Hence `Raw≥a^{-2}`, `σ_total=2`, and the covariance is `β_N a² Raw≥β_N`, which is not `O(β_N a^η)` for any `η>0`; `(IB_η)` fails for every `η∈(0,1)`. At `γ=2`, `a·Raw` is bounded (`σ=1`), so `γ<3` is the sharp uniform-growth threshold for `w=7,κ<1`. For `w=6,κ<1` the base channel has `σ=1`, and the same construction gives `σ_total=γ`; the threshold is `γ<2` (so `w=6` after `d_C≤5` subtraction remains fragile to any growth `≥L^{2r}`). This shows that the phrase “D-summability over `d_C≥8` means no growth from higher channels” in a prior report §3.4 requires the extra hypothesis `(H-OPE-unif)` (uniform `C_d` with growth exponent below the threshold, or a fixed finite truncation dictionary with remainder bound `O(a^η)`, `η<1`). It is an obstruction to the stated summation argument, not a Wilson counterexample.

### 1.4 Finite-state weights, tower floor, and non-atomic repair (`PROVED`/`COUNTEREXAMPLE`; `checks.py` §E)
Theorem A1/A3/A4 and a prior report Theorems 1-2 pass exact checks: `C(w)=max_A max_{ω∈A}w(ω)/ν(A)`; `w` admissible iff `w≤Cν(A_j)`; unique maximal `w_*=ν(A_j)` has `C=1`; `q_{j,N}=E[p_N|F_j]=p_jCP_{j,N}` is the unique maximal tower-controlled martingale (`C=1`), with `p_j` a strict supermartingale under splitting. Sharp floor criteria:
- single level: `m≤C p_min` (normalized: `m≤1`, `m≤C p_min`, `Cκ_0≥1`);
- tower: `m≤C min_A q_{j,N}(A)`; normalized at every level: `m≤1`, `Cκ_N≥1`, `m≤C min_{j,A}q_{j,N}(A)`.

**Separation example (`COUNTEREXAMPLE` to atom-mass-only sufficiency).** On a depth-1/tower-2 tree with `F_1` atoms `A,B` of mass `1/2`, splitting `A` into two terminal atoms of mass `1/4` and leaving `B` unsplit: terminal masses `(1/4,1/4,1/2)`, `κ_N=1/16+1/16+1/4=3/8`, `q_{1,N}(A)=(1/16+1/16)/(1/2)=1/4`, `q_{1,N}(B)=1/2`. For `m=1,C=2`: `m≤C p_min=1` holds, but `m≤C min q=1/2` fails. The normalized minimal constant is `max(1/κ_N,1/min q)=max(8/3,4)=4`; `C=1/κ_N=8/3` satisfies `Cκ_N=1` yet fails the floor criterion, and `W≡1` attains `C=4` with terminal bound `1≤4·(1/4)`.

**Non-atomic correction.** A prior report §2.3(3) argues with metric balls `B_n→ω_0` that need not lie in `F_j`. The correct proof: on an atomless sigma-field `F_j` (every positive `F_j`-set contains smaller positive `F_j`-sets), if `w>0` and `{w>t}∈F_j` has positive measure, choose `B∈F_j`, `B⊂{w>t}`, `0<ν(B)<t/C`, set `h=ν(B)^{-1}1_B`, obtaining `ν|h|=1` and `w(ω)|E[h|F_j](ω)|≥t/ν(B)>C` on `B`. Conversely `F_j={∅,Ω}` on a non-atomic probability space admits `w≡1` with `C=1` (since `E[h|F_j]=ν(h)`), so “non-atomic probability space ⇒ every positive admissible weight is zero” is false without atomlessness of `F_j`.

### 1.5 `B_4` parity certificate (`PROVED` finite representation theory; `checks.py` §D)
Using all `384` signed permutation matrices and exact integer characters:
`dim Λ²=6`, `dim Λ³=4`, `dim Q=20` (`Q=R⁴⊗Λ²/Λ³`), `dim V_4=Sym²(Λ²)=21`, `dim V_5=Λ²⊗Q=120`.
`χ_{Λ²}(−I)=+6`, `χ_{V4}(−I)=+21`, `χ_{V5}(−I)=−120`.
Invariants: `⟨χ_{V4},1⟩=1`, `⟨χ_{V5},1⟩=0`.
Hom dimensions `Hom_{B4}(Sym^m R⁴⊗R⁴,V_4)` for `m=0,1,2,3`: `(0,3,0,12)`; for `V_5`: `(3,0,26,0)`.
Parity selection `w≡m+1 (mod 2)`, with first allowed weight `>5` equal to `(7,6,7,6,7)` for `m=0..4`. `Λ²R⁴` is an even-dimensional (dim 6) `B_4` representation with `χ(−I)=+6`, so central-inversion parity does not exclude a `d_C=6` channel; only the actual `R_ν`-frame OPE can decide its occurrence (part of `(H-OPE-ext)`, `OPEN`).

---

## 2. Consumer-chain audit against primary Smith TeX (`sec01`, `sec06`-`sec10`)

1. **Input map (`QUOTE`/`AUDIT`; sec01 Remark `s01:rem:inputs` table, lines 241-286):** `Thm main(a),(b),(e),(f)` and scalar short-distance law of `(c)` use no `(I1)/(I2)` beyond Balaban; `Thm main(c)` OPE uses `(I1)` only; `Thm main(d)` Ward/stress uses `(I2)` through `(FT)`; **`Thm main-gap(c)` (spectral gap) and coordinate clustering / translates use only the terminal hypothesis `E`**; **`Thm main-gap(a),(b),(d)` (Euclidean O(4) covariance, Wightman reconstruction, full clustering) use `E` plus `(SD),(LF),(FT),(CAL)`, hence `I2`**. In particular: (i) the campaign's single-chain slogan `I1→OPE→I2→Ward→E1→Wightman→mass gap` is sufficient for `I2`-based reconstruction but not minimal for the mass gap, which already follows from `E` alone (`main-gap(c)`); (ii) scalar Wightman reconstruction needs `E+I2` (plus standard OS axioms already proved), not an extra independent `E1` input beyond Ward/I2; (iii) `(I1)` enters only the general OPE statement `main(c)` and the route to the `R_ν`-OPE, not Ward or reconstruction directly.
2. **Statement omission in `Thm 11.5` (`s10:reconstruction-thm`, TeX lines 446-471):** its statement says only “Assume Hypothesis terminal, with a rate `m>0`”, but the proof uses `(E1)` from `Prop 10.4` (`s10:os-axioms`, line 194-198), which uses `Thm euclidean(ii)` (`s08`) and its `(F1),(F3)` (Ward `Thm 8.46`, `(SD)`, hence `(FT)`/`I2`). The theorem must be read with the additional conditions of `Thm main-gap` (as the intro table does), or its statement must add `(SD),(LF),(FT),(CAL)`/`I2`. This is a statement-fidelity erratum, not a new analytic gap.
3. **Ward/F3 and `I2`:** `Thm 8.46` (Ward identity/stress tensor) assumes `(I2)` via `Prop 8.35` `(FT)`; it is explicitly **scalar-sector probes only** (no frame-list Ward, no contact/dilation improvement uniqueness). `s08:F3` is the statement that the stress tensor `T=xA+yδD+zδS` satisfies the Ward identity with local contact `K` on scalar lists; `E1_scalar` uses this Ward/F3 plus `E`. `s06:thm:ope` itself is stated for a **fixed finite dictionary** `D` and truncation dimension `D≥4`, with coefficient bound `C` depending on the dictionary; it does not contain `R_ν` (`s07:rem:IB`, lines 2466-2468), confirming `(H-I1-ext)` and `(H-OPE-ext)` are genuine open inputs.
4. **`R_ν` power counting (rechecked; `checks.py` §F):** insertion carries `β_N a²/(2D)`; `a^{-7}R_ν` paired with a frame field of dimension `4` yields channel `d_C` contribution `β_N a² s_j^{d_C−7}` per step (`raw = a^{-7+?}=a^{0}` times `s_j^{d_C-7}` for `w=7`). `w=7,d_C=6` raw `=S(−1)=a^{−1}L(1−a)/(L−1)`, `σ=1`, log-free; `w=6,d_C=6` raw `=a^{−1}N`, `σ=1+log` (corrects any claim of `σ=2`). Smith's `rem:IB` requires a bound `C_π a^{-σ}(1+\log(1/a))^Q` with `σ<2` on the connected pairing after removal of `d_C≤5` channels; the channel sum with floor `κ` yields `σ=1+κ`, hence the threshold `κ<1` and window above.
5. **Matching/remainder caution:** Smith `Thm 7.43(a)` remainder is `C_{n,Ψ}\bar g(r)^n r^{-d_A-d_B}` with constant depending on the fixed dictionary and `n`; it does not itself provide uniform-in-`d_C` constants or an improved power after subtraction. Thus the actual proof of `(H-OPE-ext)` must supply both the `R_ν`-frame coincident subtraction and the uniformity/remainder control (`(H-OPE-unif)` or finite-dictionary remainder). This is the precise gap left open by C19.

---

## 3. Full conditional mass-gap implication chain (typed)

**Hypotheses (all named; actual Wilson truth `OPEN` except as noted):**
- `(A)`: Balaban trajectory/UV inputs and `E` (terminal fixed-box/mass-gap hypothesis `Hyp terminal`; `E` is open, not proved here).
- `(B)`: OS/continuum axioms already proved by Smith `Thm main(a),(b),(e),(f)`: temperedness `E0'`, reflection positivity `E2`, symmetry `E3`, translation+`B_4`, Hilbert space/Hamiltonian `Prop 10.4`.
- `(C)`: extended dictionary `(H-I1-ext)` containing `W_7=a^{-7}R_ν` and lower-mixing partners, with `(I1)`.
- `(D)`: `(H-OPE-ext)`: `R_ν`-frame OPE with singularities `r^{d_C−11}(\log)^P`, remainder, uniformity, exact coincident subtraction/identification of all `d_C≤5` channels (including `d_C=0` or its connectedness vanishing).
- `(E)`: `(H-OPE-unif)`: uniform-in-`d_C` coefficient bound (e.g. `C_{7+r}≤C L^{γr}` with `γ<3` for `w=7`, `γ<2` for `w=6`; or fixed finite dictionary with remainder `O(a^η)`, `η<1`).
- `(F)`: floor `w_j≥c s_j^κ(\log(1/s_j))^K`, `κ<1` (endpoint `η=1−κ` allowed iff `P≤K`).

**Implication (`PROVED-CONDITIONAL`):**
```
(A)+(B)+(C)+(D)+(E)+(F)
  ⇒ per-step channel sums: d_C=6 gives β_N a² s_j^{-1-κ}(log)^{P-K}; d_C≥7 bounded by β_N a² N/(...) / geometric/uniform sum
  ⇒ (IB_η) for every η∈(0,min(1,1-κ)) (endpoint rule above)
  ⇒ (FT) [Smith Prop 8.35; Prop 8.31 from IB]
  ⇒ (I2) ⇒ Ward/stress/F3 [Smith Thm 8.46; scalar-sector probes]
  ⇒ with (A): E1_scalar on scalar D_0 and scalar Wightman reconstruction on H_0 [Prop 10.4(E1), Thm 11.5 read with Thm main-gap conditions]
  ⇒ spectral gap on H and H_0, joint spectrum, exponential clustering [Thm main-gap(c),(d); necessity Thm rate].
```
**Constants:** `w=7` residual; exact `d_C≤5` subtraction; `σ_res=max(0,6−5+κ)=1+κ`; consumer window `η∈(0,1−κ)` (or endpoint) and `γ=1+η∈(1,2−κ]`; `d_C=6` raw constant `≤L/(L−1)≤2` for `L≥2`; `d_C=7` `a²N`; `d_C≥8` `a²C_L` with `C_L=Σ_{r≥1}1/(L^r−1)≤L/(L−1)²` **under `(E)`**; no uniformity assumptions hidden in `C_L`. For actual Wilson, all of `(A),(C),(D),(E),(F)` and exact subtraction are `OPEN`.

---

## 4. Files, reproducibility, labels

- `checks.py` → `checks.log`: **2663 PASS / 0 FAIL** (pure Python 3 stdlib; deterministic; no file reads). Sections: (§A) exact channel sums, `σ`, minimal subtraction including fractional `κ` and `w=6` log table; (§B) rational `ln 3` enclosure, finite-`N` counterexample to a prior report (4.3), corrected bound/endpoint cases, per-step vs summed exact example; (§C) `γ=3` hidden-uniformity counterexample and `γ` thresholds; (§D) exact `B_4` character certificate over 384 elements; (§E) finite-state WPD/tower floor separation and non-atomic trivial-`F_j` correction; (§F) external/internal threshold ordering and exponent identities.
- Limitations: checks are finite exact algebra/arithmetic/representation calculations; they do not prove any analytic input for actual 4D SU(2) Wilson.

**Final labels:** finite-state/WPD/tower classifications, channel sums, minimal-subtraction thresholds, corrected endpoint theorem, `B_4` character table, and counterexample arithmetic: `PROVED` / `COUNTEREXAMPLE` (model/finite). Conditional chain from `(A)-(F)` to `(IB_η)⇒(FT)⇒Ward/F3⇒E1_scalar⇒Wightman⇒gap`: `PROVED-CONDITIONAL` on named open inputs. Actual Wilson `(I1),(I2),(H-I1-ext),(H-OPE-ext),(H-OPE-unif)`, density floor, exact coincident subtraction, `E`, mass gap: `OPEN`. Clay problem: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
