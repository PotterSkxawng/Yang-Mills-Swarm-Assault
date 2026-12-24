# report - X2 Adversarial Red-Team: nonabelian `BP_loc`, layered holonomy classification, and two-time trace-budget audit

**Slot:** report (Campaign C22, X2 Adversarial/Red-Team 2) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`; `ERRATUM`/`QUOTE` for audit items. Every separator below is a constrained pure-link model, **not** a finite-β 4D SU(2) Wilson Gibbs measure; actual Wilson bridges and Clay remain `OPEN`.

**Deliverables:** `REPORT.md`; `checks.py` → `checks.log` (**63 PASS / 0 FAIL**, pure Python 3 stdlib, Decimal precision 80, deterministic). Independent replication of C22 E1 (an earlier working report) and X1 (an earlier working report) is from scratch; cross-slot files are treated as data only.

---

## 0. Verdict at a glance

1. **Nonabelian `BP_loc` gap closed (`PROVED`, resolves report Open item #2 and audits report Lemma D).** For **every finite group** `G` (abelian or nonabelian), the flat-coarse Haar-refinement law on the fine 4-torus `Λ_{bL₀}` satisfies `BP_loc(n_k,1)` with `ε=(n₀/L₀)⁴`. No abelian holonomy label is needed: conditionally on the flat coarse connection, the fine constraints factor over disjoint coarse paths, and a contractible-support fine gauge transformation trivializes every flat coarse fibre over the support, making `F_f(V)=E[f|c_b=V]` independent of `V`. The earlier `PROOF SKETCH WITH GAPS` label in report/340 is lifted; report Lemma D is valid with the edge-factorization step made explicit.
2. **Complete layered holonomy-sector classification (`PROVED`).** For any finite `G` and any nonempty conjugation-invariant subset `S⊂Hom(Z⁴,G)` (union of `G`-conjugacy orbits), the layered flat-refinement measure `μ_{G,S}` has exact defect
   `D = 15 log(M_S/|G|)`,  `M_S = |S| = Σ_{orbits⊂S} |C|`,
   exact `(H2)` with `(C_{A,j},C_{B,j},Γ)=(1,1,1)`, and `BP_loc(n_k,1)` for every `S`. `(H1)` and full `BP` hold **iff** `S` is a single conjugacy orbit; iff so, `D=15 log(|C|/|G|)≤0<2/137`, so `E` holds automatically. Conversely, multi-orbit `S` fails `(H1)` and full `BP`; it fails `E` exactly when `M_S/|G|>e^{2/2055}`. Therefore **no layered holonomy-sector model satisfies `(H1)` while failing `E`**: this whole finite-group layered family cannot refute `(H1)+(H2)+BP_loc⇒E` (sharp positive obstruction), while it does refute `(H2)+BP_loc⇒E` in multi-orbit layers above threshold.
3. **Sharp universal finite-group defect bound (`PROVED`, sharpens report).** For every finite group of order `N≥2`, counting the `16` words in `{e,g}^4` for each `g≠e` (disjoint outside the all-`e` word) gives
   `c₄(G)=|Hom(Z⁴,G)| ≥ 1+15(N−1)=15N−14 ≥ 8N`,
   with equality `c₄=8N` only at `G=Z₂` (where `c₄=16`). Hence `D=15 log(c₄/|G|) ≥ 45 log 2=31.1916 >2/137` for every finite `|G|≥2`, improving report's crude `15 log(3/2)`. The nonabelian minimum `c₄/|G|=21` at `S₃/D₃` is **observed in the report 40-group census and independently spot-checked (`NUMERICAL`/conjecture), not proved universal**; only `≥8` is proved.
4. **Two-time trace-budget red-team (`PROVED` inequality; `COUNTEREXAMPLE` to a global max-formula).** For positive transfer spectrum with gap `E_j≥m`, shorter time `t*=αℓ₀` (`0<α<1`), `θ(t*)≤Θ`, Hölder gives the sharp lower bound `θ(2ℓ₀) ≥ q := x^β Θ^{-1/(1-α)}`, `β=(2-α)/(1-α)`, with equality for degenerate equal weights. Thus `b≤G(x):=2log(1+x)-log(1+q)` on `0<x≤X_max=min(Θ^{1/α}, Θe^{-c(1-α)})`, `c=mℓ₀`; the true maximum is at `X_max` or the unique stationary point `x^{β-1}[β+(β-2)x]=2Θ^{1/(1-α)}`. Endpoint thresholds branch at `c₀=log(1/x_s)=7.627544…`: trace branch `Θ_tr=x_s^α` for `c≤c₀`, gap branch `Θ_gap=x_m(c)e^{c(1-α)}` for `c≥c₀` (continuous at `c₀`, `x_m(c₀)=x_s`). **Counterexample to the global `max` threshold** used in `report/explore2.py` line 87: at `c=1, α=0.999`, `max(Θ_tr,Θ_gap)=5.971015e-4`, but the single-mode spectrum `w=11/20000=5.5e-4` has `Θ=w^α=5.541436e-4<max`, gap satisfied (`w<e^{-1}`), yet `b=f(w)=1.099395e-3>2/2055` and `D=15b=1.648…e-2 > 2/137`. The global `min` formula also fails on `c<c₀`; the branch rule above is required (plus interior stationary near `α→1`, `NUMERICAL`).
5. **Errata confirmed/produced.** Independently confirm report's discovery of the report `log Γ_∞` series erratum (missing `+log(1+a)`; at `a=1` unpatched sum `0.8688766527` vs correct `log Γ_∞=1.5620238332`, difference `log2`). New low-severity erratum: report table row `Z₅` prints `D=72.412725`; exact `45 log5=72.4247060595` (transposed digits; no proof affected). E1 layered/census arithmetic and major constants replicate on our checks; no mathematical error found in E1 theorems.

---

## 1. Nonabelian `BP_loc` theorem (`PROVED`)

### Setup

Let `G` be a finite group, `|G|=N≥2`; `L₀≥2n₀+4` even, `n₀≥2`, `b=2^k`, fine torus `Λ_M⁴` with `M=bL₀`, cube size `n_k=bn₀`. Let `c_b:G^{E_f}→G^{E_c}` be the straight-path block map (ordered product of the `b` disjoint fine path links on each coarse edge). Let `F={V∈G^{E_c}: V_p=e for every coarse plaquette p}` and
`dμ_G(U)=1{c_b(U)∈F} dHaar / Z₀`.
Write `Z(U)=[h(c_b(U))]` for the simultaneous-conjugacy class of the four coarse holonomies based at a fixed coarse vertex (a gauge-invariant finite label).

### Proof of `BP_loc(n_k,1)` with `ε=(n₀/L₀)⁴`

1. **Outside-cube measurability of `Z`.** A fine cube of side `n_k=bn₀` meets path links only in coarse base indices within `n₀+1` consecutive values per coordinate. Since `L₀≥2n₀+4`, a coarse point exists with all four coordinates outside these windows; the four coordinate coarse loops through it avoid the cube, so `Z` is measurable from fine links outside every cube translate. Thus `σ(Z)⊂σ(U_{outside V_x})` for every `x`.
2. **`P_x` and `K` preserve `V₀:=L²(σ(Z))^⊥`.** For `g∈V₀`, `P_xg=E[g|outside V_x]` is outside-measurable and the tower property gives `E[P_xg|Z]=E[E(g|outside)|Z]=E[g|Z]=0`. Hence `P_xg∈V₀` and `K=L_f^{-4}Σ_xP_x` preserves `V₀`; `K` is self-adjoint and `K1=1`.
3. **Local zero-mean gauge-invariant `f` lies in `V₀`.** Let `f` be supported in a fine box whose coarse projection `Q` is contractible. *Edge-factorization:* under product Haar on all fine links, the variables `c_b(U)_e` are independent uniform on `G` (disjoint coarse paths), and non-path fine links are independent Haar. Thus conditional on a coarse connection `V`, the fine law factorizes over coarse edges `e` in `Q`: the `b` fine links on edge `e` are independent uniform subject only to their ordered product being `V_e`. For every flat coarse `V`, contractibility gives single-valued `g:Q_vertices→G` with `V_e=g(x)V_e^{triv}g(y)^{-1}`. Splitting each coarse edge into its `b` fine links and applying the fine gauge transformation `U_e^fine ↦ h(x_i)^{-1} U h(x_{i+1})` with `h` equal to `g` at the coarse vertices of `Q` (piecewise constant along the path; extended trivially on other vertices) maps the conditional fibre `{c_b|_Q=V}` bijectively onto the trivial-connection fibre `{c_b|_Q=e}`, preserving conditional Haar measure. Since `f` is gauge invariant, `F_f(V):=E_μ[f|c_b=V]` takes a constant value `C` for every `V∈F`. Averaging over the coarse law gives `C=μ_G(f)`; hence for `μ_G(f)=0`, `F_f(V)=0` for every `V∈F`, so `E[f|Z]=E[F_f|Z]=0` and `f∈V₀`.
4. **Contraction on `V₀`.** For `g∈V₀`, `F_g=E[g|c_b]` is gauge invariant (hence `σ(Z)`-measurable) and `E[F_g|Z]=E[g|Z]=0`, so `F_g=0` μ-a.e. Therefore `μ_G(Var(g|c_b))=Var(g)=||g||²₂` and `E^c_{n₀}(F_g)=0`. The exact Haar-refinement split inequality `S(n_k,n₀;1,1)` (quoted v7 Thm 110, valid for every compact/finite `G`) gives
   `E'_{n_k}(g) ≥ Var(g)=||g||²₂`, i.e. `⟨g,(I−K)g⟩ ≥ (n_k/L_f)⁴||g||²₂ = (n₀/L₀)⁴||g||²₂`.
   By spectral theorem `||K^t g||₂ ≤ (1−ε)^t||g||₂` for all `t≥0`, `g∈V₀∩L²₀`, with `ε=(n₀/L₀)⁴`. Every zero-mean local gauge-invariant `f` lies in `V₀`, so `BP_loc(n_k,1)` holds. ∎

**Audit verdict.** This proves the non-abelian case with no extra hypothesis and no abelian holonomy label. report Lemma D's argument is correct once edge-factorization is stated; the report/340 downgrade to `PROOF SKETCH WITH GAPS` is now retired (`PROVED`). The same proof applies to every layered law `μ_{G,S}` below because step 3 is conditional on each flat `V` and step 4 uses only `S`-supported coarse law.

---

## 2. Layered finite-group holonomy classification (`PROVED`)

Let `S⊂Hom(Z⁴,G)` be nonempty and invariant under simultaneous conjugation by `G`; let `M_S=|S|`. Define `μ_{G,S}` to be the straight-path Haar refinement of the uniform law on flat coarse connections whose based holonomy tuple lies in `S` (equivalently weight `1{c_b(U)∈F_S}`).

**Theorem 2.1 (`PROVED`; constrained pure-link class).**
1. **Defect.** `|F_S|=|G|^{V−1}M_S` (`V=L₀⁴`), so
   `Z(S)=M_S|G|^{−3V−1}`, `Z(2S)=M_S|G|^{−48V−1}`, and
   `D=16 log Z(S)−log Z(2S)=15 log(M_S/|G|)`.
2. **Split and `BP_loc`.** `(H2)` holds with `(1,1,1)` (Haar refinement); `BP_loc(n_k,1)` holds with `ε=(n₀/L₀)⁴` by §1.
3. **`(H1)`/full `BP` classification.** If `S` is one conjugacy orbit, every coarse gauge-invariant function is constant on `S`, so full `BP(n_k,1)` and `(H1)` hold (single-orbit positive control). If `S` contains at least two orbits, the indicator `1{[h]=C}` of one orbit class is a nonconstant gauge-invariant function measurable outside every cube; hence `P_x f=f`, `E_n(f)=0<ϖ Var(f)` for every `ϖ>0`, so full `BP` and `(H1)` fail.
4. **`E` classification and obstruction.** `E` holds at this datum iff `15 log(M_S/|G|)≤2/137`, i.e. `M_S/|G|≤e^{2/2055}=1.0009737097…`. If `S` is a single orbit: the identity orbit has size `1`; any nonidentity tuple `h` has some coordinate `g≠e`, so `C_G(h)⊂C_G(g)` contains `⟨g⟩` of order `≥2`, giving `|S|≤N/2`. Thus `D≤−15log2<0` (and `D=−15logN` for `{e}`), so `E` always holds on single orbits. Hence **no `S` has `(H1)` and fails `E`**; every `E`-failing layered `S` is multi-orbit and fails `(H1)` by (3).

**Examples replicated from scratch (`checks.py` §B).** `S₃` (`N=6`): `c₄=126`, 56 orbits with size counts `{1:1, 2:40, 3:15}`; every orbit `≤3=N/2`; subset sums attain `6` (hold) and `7` (fail). `D₄,Q₈` (`N=8`): `c₄=736`, 376 orbits `{1:16, 2:360}`; every orbit `≤4`; subset sums attain `8` and `9`. These match report `layered.log`/`census.log` for the checked groups. The full 40-group census/22-group layered table of report was read and spot-replicated, not exhaustively rerun here.

**Universal bound (`PROVED`).** For `N≥2`, the sets `{e,g}⁴` for `g≠e` each contribute `16−1=15` tuples with at least one `g`, disjoint across `g` (the unique nonidentity letter in a word over `{e,g}` identifies `g`), plus the all-`e` word: `c₄≥15N−14≥8N`. Thus `D≥15 log8=45 log2` for all finite groups, with equality at `Z₂`. The sharper nonabelian `c₄/|G|≥21` (equality `S₃,D₃`) is supported by the 40-group census in report (`NUMERICAL`), not proved here.

---

## 3. Two-time trace-budget audit (`PROVED` bound; `COUNTEREXAMPLE`; `NUMERICAL` interior)

Pinned notation: normalized positive transfer spectrum, simple vacuum `1`, energies `E_j≥m>0`, `θ(t)=Σe^{−tE_j}`. Let `b=2log(1+θ(ℓ₀))−log(1+θ(2ℓ₀))`. Suppose `t*=αℓ₀` (`0<α<1`) and `θ(t*)≤Θ`; put `c=mℓ₀`.

**Lemma 3.1 (Hölder envelope, `PROVED`).** Set `w_j=e^{−E_jℓ₀}`, `x=Σw_j=θ(ℓ₀)`, `Θ≥Σw_j^α=θ(t*)`. With `β=(2−α)/(1−α)`,
`q(x):=x^β Θ^{−1/(1−α)} ≤ Σw_j² = θ(2ℓ₀)`.
*Proof.* `w = (w^α)^{1/(2−α)} (w²)^{(1−α)/(2−α)}`? Precisely Hölder with `p=2−α` and `q=(2−α)/(1−α)` gives `x=Σw ≤ (Σw^α)^{1/(2−α)}(Σw²)^{(1−α)/(2−α)} ≤ Θ^{1/(2−α)}(Σw²)^{(1−α)/(2−α)}`; raising to `(2−α)/(1−α)` yields the claim. Equality iff all nonzero `w_j` are equal. ∎

Also `x≤Θ^{1/α}` (Lyapunov) and `x≤Θe^{−c(1−α)}` (using `w_j≤e^{−mℓ₀}`), so `0<x≤X_max:=min(Θ^{1/α}, Θe^{−c(1−α)})`. Therefore `b≤G(x):=2log(1+x)−log(1+q(x))` on `(0,X_max]`. Since `G'(x)` has the sign of `2x−q(x)[β+(β−2)x]`, `G` increases up to the unique root `x_int` of `x^{β−1}[β+(β−2)x]=2Θ^{1/(1−α)}` and then decreases; the sharp envelope is `B*(α,Θ,c)=max_{0<x≤X_max}G(x)=max{G(X_max),G(min(X_max,x_int))}`.

**Endpoint branch theorem (`PROVED`).** Let `x_s` solve `f(x_s):=2log(1+x_s)−log(1+x_s²)=2/2055` (`x_s=4.86854994185484…e−4`), `c₀:=log(1/x_s)=7.627544232431…`, and let `x_m(c)` solve `2log(1+x)−log(1+xe^{−c})=2/2055`.
- If `0≤c≤c₀`, the trace bound is the binding endpoint at threshold; the endpoint threshold is `Θ_tr=x_s^α` (and `Θ_tr≤e^{−αc}`).
- If `c≥c₀` (and `Θ≤1`), the gap bound is binding; the endpoint threshold is `Θ_gap=x_m(c)e^{c(1−α)}`.
- At `c=c₀`, `x_m(c₀)=x_s` and `Θ_tr=Θ_gap=x_s^α=e^{−αc₀}`; continuity holds.

**Counterexample to the global `max` formula (`COUNTEREXAMPLE`, exact Decimal).** Take `c=1`, `α=999/1000`. Then `Θ_tr=x_s^α=4.905827007388e−4`, `Θ_gap=x_m(1)e^{1/1000}=5.971015202445e−4`, `max=5.971015e−4`. Take the single-mode spectrum `w=11/20000=0.00055` (`E=log(1/w)/ℓ₀`), so `θ(t*)=w^α=5.541436064119e−4`, `θ(ℓ₀)=w`, `θ(2ℓ₀)=w²`. Constraints: `w=5.5e−4<e^{−1}` (gap satisfied), `θ(t*)=5.541436e−4<max` (candidate max budget passes). Yet
`b=f(w)=2log(1+w)−log(1+w²)=1.099395110917e−3 > 2/2055=9.732360097e−4`,
`D=15b=1.649092666375e−2 > 2/137=1.459854014599e−2`.
So any criterion using `max(Θ_tr,Θ_gap)` accepts data violating `E`; the correct endpoint threshold here is `Θ_tr` because `c=1<c₀`. Conversely the global `min` fails at `c=7.6<c₀, α=0.5`: `Θ_tr=2.206479e−2 > Θ_gap=2.176314e−2`, but `Θ_gap` is infeasible (at `Θ=Θ_gap`, `X_max=Θ^{2}=4.734e−4<x_s` gives `G<TARGET`) while `Θ_tr` saturates `G(x_s)=TARGET`. Thus neither global `min` nor `max` is correct; the `c≤c₀`/`c≥c₀` branch rule is exact for endpoint maxima.

**Interior caveat (`NUMERICAL`).** For `α` close to `1` and `c` small, `x_int<X_max` at the endpoint threshold can lower the true threshold slightly; e.g. `α=0.9999, c=0`: true root `4.8719991e−4` vs `x_s^α=4.8722649e−4` (relative `5.46e−5`). The exact statement remains `B*≤2/2055` with the stationary equation; no closed endpoint-only formula is exact in that corner. This is also the phenomenon probed numerically in `report/explore2.py`; the counterexample above shows why its line-87 `max` candidate cannot be used as a theorem.

---

## 4. Red-team audit ledger and errata

| ID | Target | Finding | Label / action |
|---|---|---|---|
| **R1** | report §4.1, report §6 | Nonabelian `BP_loc(n_k,1)` left `PROOF SKETCH WITH GAPS`; report Lemma D omitted the explicit edge-factorization argument. | **Resolved `PROVED`** §1; update ledger and consumer constants; no proof hypothesis added. |
| **R2** | report layered.py/census.py | Spot-replicated `Z₂,Z₃,S₃,D₄,Q₈,A₄,S₄` `(c₂,c₃,c₄)` and `S₃,D₄,Q₈` orbit-size decompositions; all match. The claimed "new universal `45log2`" bound was not proved there. | Arithmetic OK; universal bound now **PROVED** §2 (`c₄≥15N−14≥8N`); nonabelian sharp `21` remains `NUMERICAL`. |
| **R3** | report §3.1 `log Γ_∞` series | Formula `Σ_{r≥1}(−1)^{r+1}a^r/[r(2^r−1)]` misses `+log(1+a)`; at `a=1` unpatched sum `0.8688766527` vs `log Γ_∞=1.5620238332` (difference `log2`). | **ERRATUM confirmed** (first flagged report `audit_constants.py`); corrected identity `logΓ_∞=log(1+a)+Σ_{r≥1}(−1)^{r+1}a^r/[r(2^r−1)]`. |
| **R4** | report §4 table, row `Z₅` | `D=72.412725` printed; exact `45 log5=72.4247060595`. Other rows checked (`Z₂, Z₃, S₃, Q₈, S₄`) match. | **ERRATUM low**; replace digit string; no proof/numeric threshold affected. |
| **R5** | `report/explore2.py` line 87 (`max` threshold) | Global `max(Θ_tr,Θ_gap)` is false on `c<c₀` (e.g. `c=1,α=.999`); explicit single-mode counterexample violates `E`. Global `min` also false on `c<c₀`; interior stationary lowers threshold near `α→1`. | **COUNTEREXAMPLE** §3; use branch rule + stationary max. |
| **R6** | Actual 4D SU(2) Wilson `SC-W*/FT-W*` | No actual-Wilson hypothesis is proved or refuted; all new models are constrained pure-link classes (flat coarse constraint / layered holonomy support, no temporal plaquettes). | `OPEN` unchanged. |

---

## 5. Consumer bridge and scope

- **block-averaging route finite-group reverse/forward separators:** with §1, the nonabelian `BP_loc` input in the report Theorem 1 and report/340 finite-group reverse separators is unconditional (`PROVED`) for every finite `G`, including `Q₈,2T,2O,2I,S₃,S₄,A₅` and products. The report Theorem 2 single-class classification extends to arbitrary conjugation-invariant unions `S` by §2, with exact threshold `M_S/|G|≤e^{2/2055}`; this is a sharp obstruction showing the flat-refinement/layered family cannot separate `(H1)+(H2)+BP_loc` from `E` (any `(H1)` member has `D≤0`).
- **mass-gap route / `FT-W*` trace budget:** §3 gives the exact two-time envelope and branch criterion for `FT-W*` budgets. Consumer-facing constants: `x_s=4.86854994185484e−4`, `c₀=7.6275442324`, `2/2055=9.7323600973e−4`; for `c≤c₀` use `Θ_tr=x_s^α`, for `c≥c₀` use `Θ_gap=x_m(c)e^{c(1−α)}`, then additionally check the stationary point; never use only a global `max`/`min`. For actual Wilson, `α,Θ,m,c` along Smith's tuning remain `OPEN`.
- **Credit/scope:** E1 report group library/census/layered computations and constants audit are credited as the source of the 40-group/22-group tables; X1 report exploratory scripts are credited for the trace-budget parameter question. All new theorems live in constrained pure-link/finite-spectrum classes; **no actual finite-β 4D SU(2) Wilson input, bridge, or Clay mass-gap claim is made.**

## 6. Reproducibility

`cd working archive/report && python3 checks.py > checks.log` (exit 0; **63 PASS / 0 FAIL**). Sections: A finite groups and `c₂,c₃,c₄` plus universal bounds and `Z₅` erratum; B layer orbit decompositions and single-orbit `D≤0`; C Decimal `x_s,η*,c₀`, branch continuity, single-mode counterexample to `max`, Hölder rational tests; D `Γ_∞` series erratum. Public submission uses `release-process/submit_public.py --wave report --slot report` (see `submission.log`); `public repository` untouched.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
