# report - R1 Red-Team: Opening 30 (Literal L10 / E1 / L10-NF)

**Slot:** report (R1 Red-Team, Opening 30) · **Date:** 2026-12-23
**Labels:** `QUOTE` (verbatim with locator), `PROVED` (finite algebra/arithmetic here), `PROVED-CONDITIONAL` (explicit named hypotheses), `PROOF SKETCH WITH GAPS`, `NUMERICAL` (finite/float check only), `COUNTEREXAMPLE` (explicit model class only), `ERRATUM`, `OPEN`, `RED FLAG`.

---

## 0. Bottom line

1. **Unconditional literal L10 / `(E1)` / `(L10-NF)` for the actual 4D SU(2) Wilson block map remains `OPEN`.** Nothing here proves an actual-Wilson estimate, `B_eff≤B_L` or `B_eff=B_L`, `(O4c)/(LOC2)`, or a mass gap. Every actual-Wilson implication is `PROVED-CONDITIONAL` on the named Smith/Balaban readings plus the repaired step-homogeneity hypothesis `(SI+)`.
2. **Repaired Theorem T survives, but `(SI+)` must be stated more carefully than in report's short fallback.** report correctly found that `(SI)` alone does not make `c_{2,k}(R)` step-independent. Its proposed fallback "`|c_{2,k}(0)−c_2(0)|≤C/u_k`" is **insufficient** (`COUNTEREXAMPLE` in the exact local Gaussian class `M(θ,N_k,s)`, §3.1): one can have `c_{2,k}(R)=θ+N_kR+s` with `N_k` alternating around `N`, so `c_{2,k}(0)` is constant for every `k` while `B_eff(k)=θ+N_kR_*+s` alternates between `2/5` and `1/5` (reference `3/10`). **Repair `(SI++)`:** require `c_{2,k}≡c_2` exactly, or `sup_{R∈R_*+B_r}|c_{2,k}(R)−c_2(R)|≤C/u_k` **uniformly on the tube** (equivalently closeness of the constant, linear and quadratic functionals), not only at `R=0`. Under this repair no counterexample was found and the algebra of report Theorem T goes through.
3. **CFN normal form: proof-text gap, repairable (`PROVED` after repair).** report §2.1-2.2 defines the cohomology `a(δ)=−Σ_n[c(L^nδ)−B_eff]` for a **linear** operator `L∈End(E)`, while its `L_min` (L2) allows a general **nonlinear** contraction `F:B_r→B_r` and then asserts `(L1)+(L2)⇒(CFN)`. The general proof uses `a_F(δ)=−Σ_n[c(F^{∘n}(δ))−B_eff]`; `a_F(Fδ)−a_F(δ)=c(δ)−B_eff`; the same `C_a,Lip(a)` bounds hold. Independent exact checks confirm it (§3.2). No error in the final CFN formula after this wording repair.
4. **`L_min` ledger is incomplete as stated (`GAP/ERRATUM`).** report says "(L1) is `PROVED-CONDITIONAL` on `(B5′),(O4b+),(O4c)`" and "(L2) on `(F1-lin),(F2),(CH2),(SI)`", and that only `(L3)` is not derivable from structural bounds. But `(L1)` already contains the fixed step-independent function `c_2(R)` and `b_k≡A_L`; both need `(SI+)` step-homogeneity (and `b_k≡b` plus Smith Thm 4.24). report's `θ_k` model and the new `N_k` model refute `(L1)` from `(B5′),(O4b+),(O4c)` alone. **Repair `L_min+`:** list `(SI++)` (including the lock `b_k≡A_L`/`b_k≡b`) explicitly as its own input, uniform in k/history/torus/fixed L; keep the coefficient clause `(L3)` and the named readings separate. Do not call `L_min` "single-local-step/minimal" without this ledger.
5. **Saturated counterexample is consistent with exact `(SI+)` (`PROVED` in model class).** The report §4 model with `B_0=B_L−2`, `c_2(R)=B_0+ηR` is a **fixed** function (so `(SI+)` holds exactly, not only `(SI)`), `B_eff=c_2(R_*)=B_L`, yet pure-Wilson non-centered initial data has `c_{2,k}=B_L−2^{1−k}` and literal original-coordinate `(E1)` fails for every fixed `B`. Centered data restores it; the normal-form coordinate `v=u+a(δ)/u=−2δ` always removes the transient. Transient-vs-pointwise is a quantifier distinction: `k_*(u_0)=O(log u_0/|log ρ|)` grows with `u_0`, so fixed-step histories with `u_k→∞` as depth grows remain obstructed.
6. **Infinite-volume convention (`QUOTE` + clarification):** Smith explicitly defines the increments `β^B_{j+1}` as **infinite-volume** numbers, used on every torus; finite-torus second moments `β^{(T)}_{j+1}` differ (`sec03.tex:745-748,762-765,779-786`). The torus-uniform target `(E1)`/`(L10-A)` must state this convention. report §6(2)'s fixed-torus winding residual is a valid warning against substituting `β^{(T)}` for `β^B`, **not** a counterexample to Theorem T when `β^B` is the infinite-volume increment.
7. **Audit errata in earlier working reports (non-propagating):**
   - report still says the `M=32` pointwise threshold is `≈10^{40}` (`§0(5)(c)`/`§2.2`); the true root of `u^{-2}(1+\log u)^{32}≤A_L/4` is `log10 u=30.032` (`L=3`), `29.793` (`L=13`) (`NUMERICAL`, bisection; report/243 already corrected the same figure in report). At `10^{40}` the term is `1.016×10^{-17}`; at `10^{30}` it is `0.114>A_L/4`.
   - report §8 reports "transient layer `k_*=55`", contradicting its own §2.2 and `checks_output.txt` (`k_*(M=0)=4`, `k_*(M=32)=0` at `u_0=200`). Stale/unexplained number; use the checks output values.
   - report `checks.py` line 263 checks `cur[1..13]`, not `cur[14]`, so its "kills orders `x^1..x^{14}`" assertion omits the last coefficient; independently the `x^{14}` coefficient is indeed zero (and `d_1..d_{15}` kills `x^1..x^{16}` exactly, §3.5).
   - report §5.2 says the two-loop coefficient is invariant under "all static analytic reparametrizations `u=y+c_0+c_1/y+…`": verbatim this restricts to tangent-to-identity (`α=1`); under general `u=αy+…`, `A→A/α`, `B→B/α²`, while `B/A²` is invariant (`PROVED`, §3.5). Constant-shift-only check in `checks.py` did not test `c_1` terms; independent formal check does.
   - report §2 says `research/report.md` is the corrected/newer copy with the Smith cap and 61 PASS while the agent copy lacks it; actual files are the reverse: `the working archive` says **61 PASS** and includes `N_b≤g^{-1/8}` ("Smith's Lemma 4.13 cap"); `research/report.md` says **62 PASS** and lacks the cap (`ERRATUM`, matches report/244, not report). report also predates report's `(SI+)` gap and contains no `(SI+)` marker.
8. **External comparator audit (report integration, §4):** no external source closes or directly bounds `(E1)`, `(L10-NF)`, `B_eff`, or `(SI++)`. an external public claim October package (pin `319ecd5…`, Apache-2.0) is existence-only (no uniqueness, no gap; KITP 4th statement not an endorsement); Alpoge-Sussman is cite-only/no license; arhancanli's WIP reduction (no license, threshold 0.058, "mass gap NOT proved") and da Silva's seed (MIT, open) are different conditional reductions; Smith Zenodo 24094979 (CC-BY-4.0) is this same 9 Nov 2026 conditional paper, not a proof; Balaban 1982/1984-88 remains a conditional printed input; Shoal issues #8/#11 are verification/statement-fidelity references only. None changes `OPEN`.

---

## 1. Exact statements and quantifier audit

Pinned dictionary (`PROVED`/`QUOTE`, inherited): `G=SU(2)` fundamental, odd block factor `L≥13` (Smith; `L=3` illustrative only), `S_W=Σ_p(1−½ReTr U_p)`, `u_k=g_k^{-2}=β_W=4x`, `u_{k+1}=u_k−β^B_{k+1}`, `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=51/121`, `A_L=c_G log L`, `B_L=c_* log L`, `B_L/A_L=17/(11π²)`.

| Statement | Exact content (with locations / repairs) | Actual-Wilson status |
|---|---|---|
| `(E1)` original-coordinate pointwise | `β^B_{j+1}=A_L+B_L/u_j+r_{j+1}`, `|r_{j+1}|≤C_*u_j^{-2}(1+\log u_j)^M` for every admitted step/history and depth; `β^B` is the **infinite-volume** increment (`sec03.tex:762-765`). | `OPEN`; `COUNTEREXAMPLE` in exact block-map class if Gaussian-orbit transient feedback nonzero (report §5.1; report §4) |
| `(NF1)-(NF4)` / `(NF1′)-(NF4)` | One fixed tuple of data independent of step `k`, depth `N`, history, and torus bounds; `(NF1′) β^B_{k+1}=A_L+[B_eff+ℓ(δ_k)+Q(δ_k,δ_k)]/u_k+r_k`, `|r_k|≤C_r u_k^{-2}(1+\log u_k)^{32}`; `(NF2) δ_{k+1}=Lδ_k+Ψ_k(δ_k)`, `Lip(L)≤ρ<1`, `‖Ψ_k‖_*≤C_ψ/u_k`; `(NF3) ρr+C_ψ/U_*≤r`; `(NF4) (|B_eff|+‖ℓ‖r+‖Q‖r²)/U_*+C_rU_*^{-2}(1+\log U_*)^{32}≤A_L/2`. Initial data must satisfy **`δ_0=R_0−R_*^G∈B_r`** (not `R_0∈B_r`; report); pure Wilson `R_0=0` is safe once `r>‖R_*^G‖_*`. For the proof of `(NF1′)` need uniform-in-`R` `(O4c)`/norm control on `R_*^G+B_r` so `ℓ_0,Q_0` are bounded (report). | `OPEN`; `PROVED-CONDITIONAL` on named inputs + `(SI++)` |
| `(SI)` original (report §3.1) | `G_k≡G` (k/depth/torus/history), `b_k≡b`, `L` step-homogeneous. With Smith Thm 4.24 cumulative `|B_n−c_Gn\log L|≤E` and `b_k≡b`, letting `n→∞` gives `b=A_L`. | `OPEN` as printed line; insufficient alone (report) |
| `(SI+)` report | add `c_{2,k}≡c_2` step-homogeneity; its fallback `|c_{2,k}(0)−c_2(0)|≤C/u_k` at `R=0` is **not sufficient** (new §3.1 counterexample) | `OPEN`; repair to `(SI++)` |
| **`(SI++)` (this report)** | (i) `G_k≡G` independent of k/depth/history/**torus**, `L` step-homogeneous, `b_k≡b` (⇒ `b=A_L`); (ii) `c_{2,k}≡c_2` as functionals on the fixed localized tail space and tube `R_*+B_r`, **or** `sup_{R∈R_*+B_r}|c_{2,k}(R)−c_2(R)| ≤ C/u_k` for a fixed `c_2` and fixed-to-data `C` (uniform-in-`R` closeness of constant, linear, quadratic parts); (iii) increments are Smith's **infinite-volume** `β^B`, not finite-torus `β^{(T)}`. | `OPEN`; under `(SI++)` (plus report Theorem T's other named inputs) the conditional closure is repaired, no counterexample found |

**Quantifier checklist.**
- `U_*`, `r`, `ρ`, `C_r`, `C_ψ`, `B_eff`, `ℓ,Q`, `E` are fixed before `h,N,δ_0`; `h_†(data)` fixed before `∀h≥h_† ∀N`; `δ_0∈B_r` fixed before `N`; `C_h^†` may depend on `h,δ_0,data` but not `N`.
- `(NF1′)-(NF4)` quantify over every admitted step with `u_k≥U_*` and every tube tail `δ_k∈B_r`, not merely along one orbit (report checklist).
- `(L10-A)`/`(E1)` use the infinite-volume increment; `(T1)` containment needs only `B_eff≤B_L`; `(T2)` two-sided normal-form window needs `B_eff=B_L` in coordinate `v`; `(T3)` literal pointwise original-coordinate `(E1)` additionally needs `c_2(R_k^G)≡B` on the Gaussian orbit (report/243; report Prop. 4.2).
- Scheme normalization: `B_eff` alone shifts under admissible log/scale changes; `B_eff−B_L` is invariant under `u→u+a\log u+O(1)` and `B/A²` under scaling. State `B_eff,B_L` in the pinned `u=1/g²=4x` convention.

---

## 2. What was audited and how

1. Re-derived the conditional Theorem T algebra (tail decomposition, adapted norm, quadratic coefficient, nonlinear cohomology, CFN normal form, Fatou barrier, transient criterion) from earlier working reports/report.
2. Audited the late-landing report report (`the working archive` + `checks.py` + `checks_output.txt`) line-by-line: CFN constants, L_min minimality, saturated counterexample, formal Fatou coordinate, scheme invariance, volume/saturation claims, and its checks.
3. Audited report's verdict card against files on disk and against report/244; confirmed stale copy-direction claim and missing `(SI+)`.
4. Checked the torus/infinite-volume definition directly in Smith `sec03.tex` around lines 742-792.
5. Integrated report's verified external survey (with licenses/credit) for external comparator claims; did not re-fetch or treat any external claim as proof.
6. Wrote independent stdlib checks (`checks.py`, 43 PASS) covering constants, locators, copy drift, nonlinear-F cohomology/CFN, new fallback counterexample, saturated model, thresholds, formal Fatou coefficients, and formal scheme transformations.

---

## 3. Findings and exact checks

### 3.1 NEW: weakened `(SI+)` fallback fails - `COUNTEREXAMPLE` in local Gaussian class `M(θ,N_k,s)`

Use the exact local Gaussian model of report §2 (background `a_x,b_x`, independent Gaussian `φ_x`, `e=e_1+e_2`):
```
r_x(A;R) = 1 + (θ + N_k R) a_x + b_{x+e},    t_x(A;R) = s a_x b_{x+e},
W_{A,1} = Σ_x r_x φ_x,    W_{A,2} = Σ_x t_x φ_x².
```
Exact Gaussian integration gives (`checks.py` §3 verifies mixed derivatives `A_1=θ+N_kR+s`, `A_2=s`, `A_3=0`):
```
c_{2,k}(R) = θ + N_k R + s,      β^B_{k+1} = A_L + [θ+N_k R_k+s]/u_k + s/u_k².
```
Choose `θ=0`, `s=1/20`, `R_*=1`, `R_k→R_*` by `R_{k+1}=R_k/2+R_*/2`, and alternating `N_k=7/20` (even), `3/20` (odd). Compare with the fixed reference `c_2(R)=0+R/4+1/20`.
- `c_{2,k}(0)=1/20=c_2(0)` for **every** `k`, so the report fallback `|c_{2,k}(0)−c_2(0)|=0` passes with `C=0`.
- But `B_eff(k)=c_{2,k}(R_*)=2/5` (even) and `1/5` (odd), `c_2(R_*)=3/10`; no fixed `B_eff`/`c(δ)` exists. At `u=10^{100}`, a gap `≥1/10` gives `log10` ratio `23.35` against `u^{-2}(1+\log u)^{32}` (`M=32`), so `(E1)`/`(NF1′)` fails for every fixed `B` along parity-fixed exact-shooting histories.
- All structural constants in report §2.3 remain uniform on the compact window: with `r_0=1/8`, `|R−R_*|≤2`, `|N_k|≤0.35`, `|θ|=0`, `|s|=1/20`, `|r_x|≤1.1906<A_0=10`, first-derivative bound `≤0.35<A_0e^{-1}=3.6788`, kernel supported at `e`, `(O4a),(O4b+),(O4c),(LOC2)` uniform; `(SI)` data `G_k,b_k,L` are constant.
- Uniform-in-`R` gap: `sup_{R∈[−1,3]}|c_{2,k}(R)−c_2(R)|=|N_k−1/4|·3=3/10` for both parities, not `O(1/u_k)`.

**Conclusion.** `(SI+)` must require uniform-in-`R` closeness `c_{2,k}→c_2` (or exact equality) on the whole tube `R_*+B_r`; closeness only at `R=0` is insufficient. If `sup_{R∈R_*+B_r}|c_{2,k}(R)−c_2(R)|≤C/u_k`, the step-dependent difference in `β^B` is `O(u_k^{-2})`, absorbed into `r_k` (M≥0). `COUNTEREXAMPLE` is model-class only, not 4D Wilson.

### 3.2 CFN normal form and nonlinear `F`

- report §2.1 defines `a(δ)=−Σ[c(L^nδ)−B_eff]` using a linear `L`; `L_min` (L2) only assumes a nonlinear contraction `F(0)=0, Lip(F)≤ρ`. **Repair:** use `a_F(δ)=−Σ_{n≥0}[c(F^{∘n}(δ))−B_eff]`. Then `|a_F(δ)|≤(‖ℓ‖r+‖Q‖r²)/(1−ρ)`, `Lip(a_F)≤L_c/(1−ρ)`, `a_F(Fδ)−a_F(δ)=c(δ)−B_eff`; with `Ψ_k`, `a_F(Fδ+Ψ_k)=a_F(Fδ)+O(Lip(a_F)‖Ψ_k‖)`, so the `(2.3)` computation is unchanged.
- Independent checks (`checks.py` §2): exact rational finite-`F` identity for `F(x)=x/2+x²/10`, `c(x)=17/3+13x/10+7x²/10`, at `N=6,10` (`tail=1.036e-3,6.476e-5`); infinite-sum identity to `<1e-13`; nonlinear-F orbit with perturbation `Ψ_k=0.02/u_k` gives `max v²|e_k|=0.1152`, bounded; `k_*(200)=6` (with `r=0.1` and our chosen bound; report's exact scan gives `k_*=4` for its `M=0` convention/parameters) and `k_*(10^{12})=39`, i.e. grows as `log u_0/|log ρ|`.
- The near-identity coordinate `v=u+a_F(δ)/u` is bi-Lipschitz on the tube; `v_{k+1}=v_k−A_L−B_eff/v_k+e_k` with `|e_k|≤C v_k^{-2}(1+\log v_k)^{32}`; exact equivalence `[uniform second-order estimate in v with B_L] ⇔ B_eff=B_L` holds (subtract (2.3) at fixed early `k`, `v_k→∞` along exact shooting). Confirmed; no new error.

### 3.3 `L_min` ledger and minimal actual-Wilson residual package

report §3's `L_min` is logically sufficient **if** `(L1)` is read as assuming a fixed step-independent `c_2(R)` and `b_k≡A_L`; but its discharge discussion says `(L1)` follows from `(B5′),(O4b+),(O4c)` and attributes `(SI)` only to `(L2)`, and says only `(L3)` is not derivable from structural bounds. That is wrong after report:
- `(L1)`'s fixed `c_2(R)` requires `(SI+)`/`(SI++)`; report's `θ_k` model (`B_eff=3/10` vs `4/5`, checked in `checks.py` §3) and the new `N_k` model (`2/5` vs `1/5`) have uniform `(B5′),(O4b+),(O4c),(LOC2)` but no fixed `c_2`.
- `(L1)`'s `b_k≡A_L` requires `b_k≡b` (or directly step-independence) plus Smith Thm 4.24; the alternating-`b_j=A_L±δ` sequence has bounded partial sums `{0,δ}` but nonconstant `b_j` (`checks.py` §4), so cumulative Thm 4.24 alone does not imply it.
- Minimality checks that survive: dropping the order of `(L1)` leaves Smith's `O(u^{-1}\log^{20}u)` which does not dominate `u^{-2}(1+\log u)^M` (ratio `10^{141.3}` for `M=0`, `10^{65.6}` for `M=32` at `u=10^{100}`; verified earlier working reports); dropping `(L2)` is refuted in model class by `q_t=1` (evaluate at `‖δ‖=r`: `r(1−ρ)≤C_ψ/u` contradiction; independent gap check `0.2 vs ≤0.1` at `u=10^3`); dropping `(L3)` is refuted by `M(θ,N,s)` with free `B_eff`.
- **Repaired minimal package (`L_min+`, `OPEN` actual Wilson):**
  1. named readings `(B1)-(B3)(d),(B5′),(LOC2*)` readings `(W),(H),(A),(TL)`, `(F1-lin),(CH2)` (and `(A1)-(A3)` for the unlocalized `(O4b+)` route; localized `(LL1)` removes `N_b` gates per report);
  2. **`(SI++)`**: step/torus-homogeneous Gaussian birth and coefficient functionals on the infinite-volume increments (`G_k≡G`, `L` homogeneous, `b_k≡b` ⇒ `b=A_L`, `c_{2,k}≡c_2` or uniform-on-tube `O(1/u_k)` closeness);
  3. one-step quadratic/localized expansion `(L1)` with fixed `c_2`, uniform tube closure/contraction `(L2)`;
  4. coefficient sign/equality `(L3)` `B_eff≤B_L` (containment) or `B_eff=B_L` (two-sided normal form); plus transient condition `c_2(R_k^G)≡B` for literal original-coordinate `(E1)`.
  No clause follows from the others (report Theorem A1/A2, report, report/242).

### 3.4 Saturated counterexample under exact `(SI++)`; transient vs pointwise

Take the exact block-map class (`PROVED` algebra; model class only):
```
R_{k+1}=λR_k+G,  λ=1/2, G=1, R_0=0;   c_2(R)=B_0+ηR, η=1, B_0=B_L−2;
β_{k+1}=A_L+c_2(R_k)/u_k;   u_{k+1}=u_k−β_{k+1}.
```
Here `R_*=2`, `B_eff=c_2(R_*)=B_L`, and `c_2` is one fixed function for all `k` (`(SI++)` exact). `R_k=2−2^{1−k}`, `δ_k=R_k−R_*=−2^{1−k}`, `c_{2,k}=B_L−2^{1−k}`; early values `B_L−2,B_L−1,B_L−1/2,B_L−1/4`. With `ℓ(δ)=ηδ`, `a(δ)=−2δ`, `v=u−2δ/u`; normal-form residual `|e_k|v_k²` bounded (`≤~1` in independent orbit checks), yet for every fixed `B`, at any fixed early step `k` with `c_{2,k}≠B`, the physical-coordinate residual ratio `|c_{2,k}−B|u_k/(1+\log u_k)^{32}` diverges along exact-shooting `u_k→∞`. Centered `R_0=R_*` gives `c_{2,k}≡B_L` and literal `(E1)` with `B=B_L,M=0`. The averaged bound is `≤4/h` (not `2/h`; corrected report prose), and the normal-form theorem still yields the two-sided window for `B_eff=B_L`.

**Quantifier reconciliation:** For fixed `u_0,δ_0`, the transient is absorbed into the `M=32` remainder after `k_*(u_0)=O(log u_0/|log ρ|)`; this does **not** imply uniform-in-history `(E1)` with a constant independent of `u_0`, because fixed early steps of exact-shooting histories have `u_0→∞` and `k_*(u_0)→∞`. Thus "CFN normal form centered at large k for each fixed orbit" and "literal pointwise `(E1)` fails uniformly over histories" are consistent.

### 3.5 Formal Fatou coordinate, threshold, and scheme repairs

- **Formal Fatou coordinate (`PROVED` exact rational, independent):** for `f(u)=u−1−1/u`, `x=1/u`, `g=1/(1−x−x²)`, `Φ(u)=u−log u+Σ_{n≥1}d_n u^{-n}`. Independent series arithmetic cancels `x^1..x^{16}` exactly with `d_1..d_{15}`:
  `d_1=−3/2`, `d_2=5/6`, `d_3=−17/36`, `d_4=73/240`, `d_5=−553/1800`, `d_6=2207/7560`, `d_7=−983/7056`, `d_8=15457/120960`, `d_9=−538483/1360800`, `d_10=202753/2772000`, `d_11=79585393/109771200`, `d_12=92717375/62270208`, `d_13=−69783266803/23610787200`, `d_14=−2303406209119/190702512000`, `d_15=2111321688391/817296480000`. Coefficients do not decay geometrically in tested range (`d_13≈−2.96`, `d_14≈−12.08`); `d_1..d_4` match report. report's `N=14` code actually zeros `cur[14]` at its last iteration but its assertion checks only `cur[1..13]`; independent check confirms `cur[1..14]=0` and extends to `x^{16}`.
- **Threshold:** `M=32` pointwise root of `u^{-2}(1+\log u)^{32}=A_L/4` is `log10 u=30.0322` (`L=3`), `29.7934` (`L=13`); visibility root `log10 u=70.8956` (unit transient). report's `10^{40}` wording is stale/conservative; correct in downstream text. `T2`/`T3`/`T4` thresholds from report are proof-route envelopes, not Wilson dynamics.
- **Scheme invariance:** exact formal Laurent-series check (`checks.py` §6) for `u=y+2−3/(5y)+7/(11y²)` and `u=y−4/3+5/(7y)−1/(2y²)`: transformed `A,B` unchanged (`d0=−A`, `d1=−B`); `C` affects only `y^{-2}`. For `u=4y+1+2/y+3/y²`: `A→A/4`, `B→B/16`, `B/A²` invariant. Thus "all static analytic reparametrizations" in report must be restricted to tangent-to-identity (`α=1`), or state scaling law. `B_eff−B_L` invariance under `u→u+a\log u+O(1)` (report) is consistent.

### 3.6 Infinite-volume torus convention (`QUOTE`)

`sec03.tex` lines 745-748: "The increments are defined in infinite volume; finite tori enter through the limit in Theorem ... (B3)(d)." Lines 762-765: "The coefficients `β^B_{j+1}` are the infinite-volume numbers of (B3)(d), defined ... through the limit `T↗Z⁴` and used with this value on every torus." Lines 779-786: "On a torus the kernels `Π^{(T)}` of (B3)(d) have second moments `β^{(T)}_{j+1}` that differ from `β^B_{j+1}`, but no term `(β^{(T)}_{j+1}−β^B_{j+1})cA` is ever formed: the subtraction uses the infinite-volume coefficient..." Therefore the torus-uniform phrasing of `(L10-A)`/`(E1)` must mean: `β^B` infinite-volume, bounds uniform in torus; a fixed-torus residual `(β^{(T)}−B_L)/u` is `O(1/u)` and violates `M=32` if substituted, as report §6(2) checks (ratios `10^{21}-10^{23}` at `u=10^{100}` for `T=1..8`). Label `QUOTE`/`PROVED` interpretation; no Theorem T gap under the source convention.

---

## 4. External comparator audit (from report verified survey)

All external claims below are `FACT` metadata or `CLAIMED` as indicated; none is used as a proof input. Raw evidence is in `the working archive` (manifest `raw/_manifest.jsonl`); our checks do not duplicate fetches.

| Source (credit / license) | What it establishes / claims | Bearing on Opening 30 |
|---|---|---|
| an external public claim October package, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0); Shoal issues #8 (V-2), #11 (V-5) | Lean-checked Wightman QFT construction from 4D Wilson lattice for compact simple G; README/KITP: **no unique infinite-volume limit, no mass gap**; committee 4th statement (Nov 25) release not endorsement; Shoal reruns verified build/axioms standard, Alpoge build ~9h54m, subsequential/one observable | Existence/statement-fidelity reference only; does **not** provide `(SI++)`, `B_eff`, `(E1)`, `(L10-NF)`, or mass gap; cite credit, do not conflate with L10 |
| an external public claim November 15 informal `continuum-yang-mills-theory.pdf` (repo `yang-mills-group/an external public claim-informal-20261115`); KITP statements 3/4 | Informal continuum construction; 1,147 pp; no mass gap/uniqueness; not a substitute for printed estimates | Comparator only; no `B_eff` or `(SI++)` input |
| `arhancanli/yang-mills-mass-gap` (created Dec 22, pushed Dec 23; **license None → cite only**) | WIP conditional reduction relative to an external public claim Nov 15; threshold **0.058**; Lean step-a threshold 1/46; small box 2×4³ up to b≤0.91; explicit **"mass gap NOT proved"**, internal AI referees only; claimed obstructions (coupling non-uniformity `D(n)≥0.35n²`, Higgs phase `D≥2.30`, θ=π `D≥4log(4/3)`, odd charge ≥0.34); transport/σ<4.03 open | Different conditional reduction (one-box/defect, not L10 two-loop step); no usable input for `(SI++)`/`B_eff`; cite only if mentioned, never copy |
| `da Silva Jr` Zenodo `25508176` (MIT) | Lean 4 reduction to seed `D_ret(L)≤0.058` for some even L≥256; seed OPEN; standard axioms; SYLforge says 4D YM gap remains open | Independent conditional seed; not `(L10-NF)`; no input |
| Alexander Thomas Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, 9 Nov 2026; Zenodo `24094979` (CC-BY-4.0; updated Dec 4) | Local extracted text `the working archive` is the 9 Nov source quoted by report; conditional mass gap on Hypothesis 10.16 / box defect `≤2/137`; named inputs; Lean companion; not peer-reviewed as final proof | **Conditional source for `(B1)-(B3)` and newer Lemmas**; `b_k` torus/depth-independence printed, but `b_k≡b`/`c_{2,k}≡c_2` (`(SI++)`) not printed; no print check here |
| Balaban 1982/1984-88 (DOIs verified in report: `10.1007/BF01215753`, `BF01215223`, `BF01239022`, `BF01229381`, `BF01229380`); Balaban-Imbrie-Jaffe 1985 | RG background and printed theorems consumed via Smith; no independent print copy checked here | Supporting conditional input only; no new L10 estimate |
| Shoal `shoal/yang-mills-mass-gap` (https://shoal.club/shoal/yang-mills-mass-gap; issues #8/#11) | Verification/statement-fidelity map, isolated rerun, frozen-file hashes, bannable-token checklist; explicitly not a proof and free-field control shows statement alone not YM-specific | Verification-protocol reference only; no mathematical input |
| Alpoge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment` (**license None; cite only, do not copy**); `hairer/humanise-yang-mills` PR #339 (CC-BY-4.0); `scottnarmstrong/yang-mills-informalization` (Apache-2.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0) | Existence/Lean/strong-coupling/statement-fidelity artifacts; none supplies weak-coupling gap or L10 estimate; Alpoge is subsequential/SU(2)/one observable, no gap | Background/comparator only; respect licenses |
| Goldstein-Guevara `marikgoldstein/qed3-mass-gap` (Apache-2.0; Hexagon 2611.00321v2/2611.00369v2 CC-BY-4.0); `balaban-lean` (Apache-2.0) | Rigorous/Lean 3D abelian Higgs (scalar QED3) mass gap, not pure 4D YM | Lower-dimensional method/Lean template only; no 4D L10 input |
| Francescato 3D SU(2) Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0); an external public claim Haldane (Sept 24); Grover arXiv:2611.07400 | Purity-bootstrap/one-box 3D/stat-mech results; 3D not 4D; AI-generated unrefereed where applicable | Comparator constants/methods only; no `B_eff` |
| rStation 20 papers (AI-generated, no explicit licence → cite only, do not copy); Yi Yu Zenodo `25530047` (no licence; certified SU(3) plaquette bounds β=6; no continuum/gap) | Strong-coupling/LSI/purity claims (e.g. β_W<9/56) and rational certificates; unverified here | No weak-coupling L10 input; certificate packaging only |
| Piazza-Shen arXiv:2610.35286 (2D SU(N) LSI all β); Shen arXiv:2611.39042; Nissim arXiv:2510.22788; Misumi arXiv:2612.00849; Meurice arXiv:2612.06189; Adhikari-Cao Ann. Probab. 2025; Pei Zenodo 24122261; Cohen "One phase or many?" | Adjacent 2D/large-N/anisotropic/twisted/TRG/one-phase results; none is 4D weak-coupling pure YM | Context only; no `(E1)` input |
| `NEXTGEN_SWARM_W37.md` / report lead-list triage | 50 repos + 25 papers triaged; speculative/full-claim flood (Wirkung, umpolungfish, Raw/FujoJTOP, Eriksson etc.) no independent verification | Treat as `CLAIMED`/NO-BEARING; never cite as proof; credit only where noted |

**External conclusion:** `OPEN` status unchanged. No external estimate computes `B_eff`, proves `B_eff≤B_L`/`=B_L`, proves `(SI++)`, or closes literal L10; all external conditional reductions leave their own open seeds.

---

## 5. Verdict table

| # | Claim | Verdict |
|---|---|---|
| V1 | report Theorem T with `(SI)` alone | **False as stated** (`COUNTEREXAMPLE` report `θ_k` model; accepted) |
| V2 | Theorem T with report `(SI+)` + fallback at `R=0` | **False as stated**; new `M(θ,N_k,s)` `COUNTEREXAMPLE` (§3.1) |
| V3 | Theorem T with `(SI++)` (uniform-on-tube `c_{2,k}→c_2`, `G_k≡G`, `b_k≡b`, `L` homogeneous, infinite-volume increments) | **`PROVED-CONDITIONAL`** on named inputs; no counterexample found |
| V4 | CFN normal form with nonlinear contraction `F` | **`PROVED`** after replacing `L^n` by `F^n`; CFN equivalence `B_eff=B_L` **`PROVED-CONDITIONAL`** |
| V5 | `L_min` as stated/minimal ledger | **GAP/ERRATUM**: hides `(SI++)`/lock inside L1; repaired `L_min+` given §3.3 |
| V6 | Saturated `B_eff=B_L`, fixed `c_2`, literal `(E1)` fails for every fixed B | **`COUNTEREXAMPLE`** model class + **`PROVED`** algebra; exact `(SI++)` satisfied |
| V7 | Literal pointwise `(E1)` for actual Wilson | **`OPEN`** (needs `c_2(R_k^G)≡B` transient condition); `T1/T2/T3` split stands |
| V8 | Torus-uniform target / finite-torus moments | **Clarified**: Smith `β^B` infinite-volume (`QUOTE`); finite-torus `β^{(T)}` must not replace it; no theorem gap under source convention |
| V9 | Formal Fatou coordinate kills `x^1..x^16` with `d_1..d_15`; report `N=14` check skipped index 14 (but `x^14` zero true) | **`PROVED`** independent exact rational check; check-code note |
| V10 | Two-loop coefficient invariant under tangent-to-identity static reparametrizations; scales as `B/α²`, `A/α` | **`PROVED`** exact formal series; wording repair |
| V11 | Stale `10^{40}` threshold and `k_*=55` in report; reversed report copy claim in report | **`ERRATUM`** confirmed; non-propagating |
| V12 | External comparator claims (an external public claim, Shoal, Alpoge, arhancanli, da Silva, Smith, Balaban, rStation, etc.) | **`CLAIMED`/background only**; none yields `(SI++)`, `B_eff`, `(E1)`, or gap |
| V13 | Unconditional literal L10 / actual-Wilson `(E1)` / `(L10-NF)` / mass gap | **`OPEN`** |

---

## 6. Reproducibility

From `[redacted]/yang-mills/the working archive`:
```
python3 checks.py
```
Result: **SUMMARY PASS=43 FAIL=0** (saved in `checks_output.txt`). Sections:
1. Constants, Smith infinite-volume locators (`sec03.tex` lines 745/780-781), copy drift (`research/report` 62/lacks cap vs agent 61/includes cap; `research/L10_E1` missing paired-data clause; report no `(SI+)`); 11 checks.
2. Nonlinear-F cohomology exact/float, nonlinear-F CFN orbit, `k_*(u_0)` growth; 7 checks.
3. New `(SI+)`-fallback counterexample `M(θ,N_k,s)` exact values, uniform-in-R gap, structural bounds, exact bivariate mixed derivatives; report `θ_k` values; saturated exact-`(SI++)` model; 12 checks.
4. Alternating `b_j`, `q_t=1` gap, T1 roots `30.032/29.793`, stale `10^{40}`, T5 root `70.896`, report ledger/stale wording checks; 7 checks.
5. Independent formal Fatou cancellation through `x^{16}` (d_1..d_15) and report N=14 replication; 3 checks.
6. Exact formal series transformation for tangent-to-identity and scaling; 3 checks.

**Limits.** All gauge statements are conditional on named Smith/Balaban readings; no unconditional actual-Wilson `(E1)`, `(L10-NF)`, `(SI++)`, `(O4c)`, `B_eff≤B_L`/`=B_L`, or mass-gap claim. Counterexamples are finite/local Gaussian/block-map classes, not 4D Wilson counterexamples. No new print verification, no Lean build, no external source treated as proof, no shared/public file edited.

---

## 7. OPEN items

1. **Actual-Wilson `(SI++)`**: print/derive `G_k≡G`, `L` step/torus homogeneity, `b_k≡b` (⇒ `b=A_L`), and `c_{2,k}≡c_2` (or uniform-on-tube `O(1/u_k)` closeness) on infinite-volume increments. `OPEN` statement lock; rescaling invariance suggests but does not prove.
2. **Actual-Wilson localized one-step order-`g^4`/kernel package** with no `N_b^6`/`N_b≤g^{-1/8}` gates (`(LL1-local)`); `(LOC2*)` readings `(W),(H),(A),(TL)`; `(F1-lin),(F2),(CH2)` and `(A1)-(A3)` readings. `PROOF SKETCH WITH GAPS`/`OPEN` at print level.
3. **Coefficient** `B_eff=c_2(R_*^G)`: compute or prove `B_eff≤B_L` (containment) or `B_eff=B_L` (two-sided normal form); independent of structural package by `M(θ,N,s)`/`C2_ATTRACTOR`. `OPEN`.
4. **Literal pointwise `(E1)`**: decide whether the pure-Wilson Gaussian-orbit transient `c_2(R_*^G−L^kR_*^G)` is constant (`OPEN`); otherwise use normal-form `(NF1′)-(NF4)`/averaged bound. `OPEN`.
5. **Block-scale uniformity**: fixed `L` theorem is uniform in depth/tower/torus/history; no all-`L` uniform bound without `L`-uniform constants; `T3/T4` gates apply only to unlocalized `N_b` route. `OPEN` if an all-`L` claim is wanted.

---

## 8. Credits / licenses

- Shoal, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 (V-2), #11 (V-5); verification/statement-fidelity context only.
- an external public claim, 2026 Yang-Mills Lean construction package, archived in `yang-mills-group/YM` at commit `319ecd5274241200b27bb5b143a59133fd670ea6` (submission folder `submissions/openai-20261028/submission`), Apache-2.0; related `an external public claim-YM-20261028` (`3456e5e`); KITP Yang-Mills Working Group statements 3 (Nov 9, 2026) and 4 (Nov 25, 2026).
- L. Alpöge and E. Sussman, `ethanwsussman/Yang--Mills-LLM-experiment` (cite only; no licence file; do not copy files).
- M. Goldstein and A. Guevara, `marikgoldstein/qed3-mass-gap` and Hexagon `2611.00321v2`, `2611.00369v2` (Apache-2.0/CC-BY-4.0); S. Armstrong, `scottnarmstrong/balaban-lean` (Apache-2.0), `yang-mills-informalization` (Apache-2.0); `hairer/humanise-yang-mills` (CC-BY-4.0); `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0); `ColinBundschu/mass-gap` (Apache-2.0); `AIdevsmartdata/yang-mills-lean-statement` (Apache-2.0).
- A. Francescato, Hexagon `2612.00919v3`, `2612.03348v2` (CC-BY-4.0); P. M. Aronow & P. Lopatto, Hexagon `2610.00512v1` (CC-BY-4.0); T. Grover arXiv:2611.07400; an external public claim, "The periodic spin-one Haldane gap" (Sept 24, 2026); Y. Meurice arXiv:2612.06189; H. Shen arXiv:2611.39042; J. Piazza & H. Shen arXiv:2610.35286; R. Nissim arXiv:2510.22788; T. Misumi arXiv:2612.00849.
- rStation papers <https://rstation.ai/problems/yang_mills/papers> (AI-generated; no explicit licence found; cite only, do not copy); arhancanli/yang-mills-mass-gap (no licence; AI-assisted, internal AI referees only; cite only); Yi Yu Zenodo 25530047 (no licence; cite only); da Silva Jr Zenodo 25508176 (MIT); SYLforge; Rémondière Zenodo 24287758 (CC-BY-4.0); Maloney Zenodo 24628312 (CC-BY-4.0); George Zenodo 23227070 (CC-BY-4.0); Cohen, "One phase or many?" (Nov 27, 2026).
- Alexander Thomas Smith, *Construction of four-dimensional quantum Yang-Mills theory, with a conditional mass gap and a formal companion in Lean*, 9 Nov 2026; Zenodo `24094979` (CC-BY-4.0); local extracted source `the working archive` / `paper_src/gen/sec03.tex`. Balaban 1982/1984-88 DOIs as listed in report.
- Submission handled only through `the release process/submit_public.py --wave report --slot report`; no edit to `the public repository`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
