# report - Exploitation Reserve (C22/C23): reduced non-flat separator, exact phase boundary, tower erratum, and boundary-layer certificates

**Slot:** report (Exploitation Reserve: Bridges/Lean/statement) · **Wave:** report
**Artifacts:** `REPORT.md`; `checks.py` → `checks.log` (**51 PASS / 0 FAIL**, pure Python 3 stdlib, exact `Fraction` / decimal display); `earlier report.lean` + `earlier report.lean` → `axioms.log` (5 kernel-checked rational theorems, imports only `Init`, no `sorry`/custom `axiom`/`native_decide`; all report `[propext, Classical.choice, Quot.sound]`).

**Scope labels:** `PROVED` (exact algebra/inequalities under displayed hypotheses), `CERTIFIED` (exact rational/interval computation), `ERRATUM`/`PROOF GAP REPAIRED`, `COUNTEREXAMPLE` (constrained pure-link/model class only), `OPEN` (actual 4D SU(2) Wilson). No result below is an actual finite-β 4D SU(2) Wilson theorem; Clay remains `OPEN`.

---

## 0. Verdict at a glance

1. **C22 bridge ledger reconciled (`PROVED` in constrained classes; actual Wilson `OPEN`).**
   - **report** (non-flat, single-defect-link separator) gives the missing `(H1)+(H2)_diag+BP_loc ⇏ E` separation, **after a repair we supply**: its stated construction assumes a *generating pair* `a,b` of `G`, which fails for groups of rank `>2` (e.g. `D8×D8`, rank 4); and the complement graph has cycle rank `3V` (`V=L0^4`), so the single-defect construction is impossible for groups of rank `>3V` at that `L0` (e.g. `D8^6145`, rank `12290>12288`, at `L0=8`). Replacing `a,b` by any generating set embedded on distinct chords of a spanning tree, under the exact condition `d(G)≤3L0^4` (automatic for every fixed `G` once `L0` is large), repairs the proof. The corrected theorem remains `PROVED` in the singular non-flat constrained pure-link class.
   - **report** (landed after the other C22 threads) proves `BP_loc(n_k,ϖ)` for the full-support latent-line forward separator with `ϖ=1−m²v>0`, upgrading it to `E+FVC+(H1)+RP+BP_loc ⇏ (H2)_diag`. Thus report/371/366's “forward-model `BP_loc` OPEN” and report's own line “`(H1)+(H2)+BP_loc⇒E` remains unrefuted” are **stale relative to each other**; combining report with repaired report separates both Wall-II bridge directions in constrained pure-link classes.
   - **report Theorem 3(6)** (independent layers `S_1,...,S_k` in a dyadic tower) is **not valid as stated** and lacks a coherent tower: block pushforward preserves flat layers (`c_*ρ_S=ρ_S`), so adjacent flat-layer compatibility forces `S_j=S_{j-1}` and removes the claimed independence; we give an exact `C_2` count counterexample and the corrected statement. **report Theorem 2's** proof also has a small omitted case (`k=3, z=2`); we supply the integrality proof; the theorem stands.

2. **Exact restricted-flat integer phase boundary (`PROVED` + `CERTIFIED`).** Let `q:=1/(exp(2/2055)−1)`. Exact rational Taylor bounds certify
   \[
   1027<q<1028,\qquad q=1027.00008110\ldots
   \]
   Consequently `D(n+1)=15\,\log(1+1/n)` satisfies
   `D(1027)=15 log(1028/1027) > 2/137` (excess `1.152297×10^{-9}`) while
   `D(1028)=15 log(1029/1028) < 2/137` (deficit `1.419286×10^{-5}`).
   Since `C_n` is abelian, all `G`-orbits on `Hom(Z^4,C_n)≅C_n^4` are singletons, so any subset of `M≤n^4` commuting tuples is a valid layer: `C_{1027}` with `M=1028` fails `E` and `C_{1028}` with `M=1029` holds `E`. This sharpens report's dihedral transition `1026(fail) ↔ 1030(hold)` to the exact integer boundary `1027 ↔ 1028`, and confirms report's `|G|≤1027` dichotomy with a certified razor-thin margin at `|G|=1027`.

3. **FT-W trace-branch boundary layer (`PROVED` bounds).** In the trace-cap regime `mℓ0≤−log x*`, the exact threshold `Θ_true(α)` obeys
   \[
   \eta_*^{\alpha}\le \Theta_{\rm true}(\alpha)\le x_*^{\alpha},
   \qquad
   \frac{x_*^\alpha-\Theta_{\rm true}(\alpha)}{x_*^\alpha}
   \le 1-\left(\frac{\eta_*}{x_*}\right)^\alpha\le 1-\frac{\eta_*}{x_*}=0.000243558\ldots<2.44\times10^{-4},
   \]
   sharpening report's “bounded well below `10^{-3}`”. At `α=0.9999`, certified rational bracket `x*∈(4868549/10^{10},4868550/10^{10})` proves `β x_*(1+x_*)>2(1+x_*^2)` (`+2.87` margin), i.e. `G'_{Θ}(x*)<0`, rigorously verifying the interior-maximizer counterexample to the endpoint rule.

4. **Lean / reproducibility.** Init-only Lean core `earlier report` kernel-checks the rational Taylor bounds establishing `q` bracketing, the `D(1027)>2/137>D(1028)` alternating-log certificates, and the `α=0.9999` derivative-sign inequality. All declarations use only standard axioms; no `native_decide`. `checks.py` independently reproduces all arithmetic and small-group/spectral certificates (51 PASS / 0 FAIL).

---

## 1. Exact restricted-flat phase boundary

Let `x_0=2/2055`. For `0≤x≤1`,
\[
e^{x_0}-1=\sum_{k\ge1}\frac{x_0^k}{k!},\qquad
S_N=\sum_{k=1}^N\frac{x_0^k}{k!}\le e^{x_0}-1
\le S_N+\frac{x_0^{N+1}}{(N+1)!}\frac{1}{1-x_0/(N+2)}.
\]
At `N=3`, exact `Fraction` arithmetic gives
\[
e^{x_0}-1 < S_3+\frac{x_0^4/24}{1-x_0/5}< \frac1{1027}
\quad\text{(margin }1/1027-\text{upper}=7.671\times10^{-11}\text{)},
\]
and trivially `e^{x_0}-1 ≥ x_0 > 1/1028`. Hence
`1027 < q=1/(e^{x_0}-1) < 1028`; more precisely `q>1/hi_3=1027.0000809058...` (true value `1027.000081103...`).

For `log(1+1/n)` use the alternating series
`log(1+u)=Σ_{k≥1}(-1)^{k+1}u^k/k` (`0<u<1`): even partial sums are lower bounds and odd partial sums upper bounds, with error `<u^{N+1}/(N+1)`.
- `n=1027`: `u−u²/2+u³/3−u⁴/4 > 2/2055` (exact rational; `D−2/137>1.152297×10^{-9}`);
- `n=1028`: `u−u²/2+u³/3 < 2/2055` (`D−2/137<−1.419286×10^{-5}`);
- `n=1026`: `u−u²/2 > 2/2055`.

For any `n≥2`, `Hom(Z^4,C_n)≅C_n^4` has `n^4` elements; since `C_n` is abelian, simultaneous conjugation is trivial, so every `G`-orbit of commuting tuples is a singleton and any subset `S` of size `M≤n^4` is conjugation-invariant. The flat layer law `μ_{C_n,S}` has `D=15 log(M/n)` (report Theorem 3(1); report restricted-`Ω` theorem). Thus `C_{1027}` with `M=1028` and `C_{1028}` with `M=1029` realize the exact integer transition. `earlier report.lean` kernel-checks the rational inequalities `exp_upper_lt_inv1027`, `exp_lower_gt_inv1028`, `d1027_fail`, `d1028_hold`.

*Relation to inherited claims.* report's `D_{2m}` (`m` odd) family jumps from `m=513` (`|G|=1026`) to `m=515` (`|G|=1030`); cyclic groups supply the missing `|G|=1027` fail and `|G|=1028` hold steps. report's statement `|G|≤1027` is correct; at `|G|=1027` the failure margin is only `1.15×10^{-9}` in `D`, so exact rational certification is essential.

---

## 2. report non-flat separator: proof gap and repair

### 2.1 The gap (`PROOF GAP` in stated generality)

report §2.1 chooses “a generating pair `a,b` of `G`”, with one direction-1 link set to `a` and one direction-2 link to `b` on loops avoiding the defect link `e0`. The stabilizer argument requires the holonomy group of `V0` on `Λ_{L0}\setminus\{e0\}` to equal `G` (or at least have centralizer `Z(G)`). Two obstructions:
1. **Rank > 2:** `D8×D8` has abelianization `(C2)^4`, hence `d(G)=4`; exhaustive subgroup closure over all `64^2` pairs confirms no pair generates it (max generated order `16`). Thus the literal “generating pair” clause covers only 2-generated groups.
2. **Cycle-rank ceiling:** the graph `Λ_{L0}\setminus\{e0\}` has `V=L0^4` vertices, `4V−1` links and cycle rank `3V`. Every connection on it has holonomy group generated by at most `3V` closed-loop holonomies. Since `d(D8^m)=2m` (abelianization `(C2)^{2m}`), for `L0=8`, `V=4096`, `D8^{6145}` has `d=12290>12288=3V`; no connection on that complement can even have holonomy group `G`. (The same mismatch occurs at any fixed `L0` for sufficiently large `m`.)

### 2.2 Corrected theorem (`PROVED`, constrained non-flat pure-link class)

**Theorem 2.1.** Let `G` be a finite nonabelian group with `d(G)≤3L0^4` (for fixed `G` this holds for all sufficiently large even `L0≥2n0+4`), `z=|Z(G)|`, `n0≥2`, `b=2^k`. Let `H⊆G` have `m=|H|>z e^{2/2055}`. Then there is a gauge-invariant pure-link probability law `μ` on the fine 4-torus `Λ_{bL0}` with:
1. coarse `(H1)` `BP(n0,1)`;
2. exact dyadic `(H2)` with `(C_A,C_B,Γ)=(1,1,1)`;
3. full `BP(n_j,1)` at every dyadic level and `BP_loc(n_k,1)` with `ε=(n0/L0)^4`;
4. exact defect `D=15\,\log(|H|/z)>2/137`, so `E` fails.

**Proof repair.** Pick a spanning tree `T` of `Λ_{L0}\setminus\{e0\}` and `r=d(G)≤3V` chords whose fundamental loops have holonomies generating `G`: write `g_1,...,g_r` for a generating set, choose distinct chords `c_1,...,c_r` and set `V0(c_i)=g_i`, all other links `e`. Let `V_h` be `V0` with `e0` changed to `h∈H`; let `O_h=G^V·V_h`, `O=∪_{h∈H}O_h`, `ρ=uniform(O)`, `μ=R_b(ρ)`. Gauge transformations preserving `V_h` centralize the holonomy group `G`, hence are constant central; the complement graph is connected, so stabilizer `=Z(G)` and `|O_h|=|G|^V/z`. Distinct `h` give distinct orbits (restriction to `e≠e0` gives central constant `g`, then `h=h'`). Hence
`Z(S)=|H||G|^{-3V}/z`, `Z(2S)=|H||G|^{-48V}/z`, `D=15 log(|H|/z)`. Coarse `BP(n0,1)` is unchanged: every cube containing `e0` sees outside `W=complement` with `V_h|_W=V0|_W` independent of `h`; the gauge maps from `V0|_W` to any attainable `w` form a common torsor (modulo the common constant central stabilizer), so the conditional law of `h` given `w` is uniform on `H`; `n0^4` cubes contain `e0`, giving `E_{n0}(f)≥Var_ρ(f)`. The exact split `S(1,1)` for Haar refinements (v7 Thm 110) and induction `E'≥Var(f|c)+E^c(F_f)≥Var(f)` yield `BP(n_j,1)`, and `BP⇒BP_loc` yields (3). ∎

**Threshold witness for every finite nonabelian `G`.** Since `|G|/z≥4` (if `G/Z(G)` were cyclic then `G` would be abelian), the choice `m=\lfloor z e^{2/2055}\rfloor+1` satisfies `z<m≤2z≤|G|` (as `e^{2/2055}<2`) and gives `D>2/137`. Minimal witnesses: `m=2` for centerless `G` (`S3`: `D=10.397`), `m=3` for `Q8,D8` (`D=15log(3/2)=6.082`). Thus the repaired theorem genuinely closes the `(H1)+(H2)_diag+BP_loc ⇒ E` row of the constrained pure-link bridge ledger as `COUNTEREXAMPLE`; actual Wilson RP/local-Gibbs strength is untouched.

---

## 3. report audit: multi-layer erratum and Theorem 2 proof repair

### 3.1 `ERRATUM` - report Theorem 3(6) independent layers

For a finite group `G`, let `ρ_S(L)` be the uniform flat layer law on the 4-torus side `L` with holonomy tuple in a conjugation-invariant set `S⊂Hom(Z^4,G)` of size `M_S`. Its flat count is `|F_S(L)|=|G|^{L^4-1}M_S`. The side-2 straight block map sends flat connections to flat connections with the **same** holonomy tuple, and
\[
\frac{|F_S(2L)|}{|F_S(L)|}=|G|^{15L^4}
\]
is constant independent of `S`; hence `c_{2*}\rho_S(2L)=\rho_S(L)`. For a consistent tower `c_{2*}\rho_{S_j}=\rho_{S_{j-1}}` this forces `S_j=S_{j-1}` for every `j`. Similarly for one-step Haar refinements `μ^{(j)}=R(\rho_{S_j})`, the pushforward is `ρ_{S_j}`, not `R(\rho_{S_{j-1}})`. Therefore independently chosen flat layers do not define a `(H2)` tower, and the top defect cannot depend only on an independently selected `S_k`. Explicit `G=C_2` count: at `L=2`, `S_1={trivial tuple}` has `|F_{S_1}(2)|=2^{15}`, while `S_2=all 16 tuples` has `|F_{S_2}(2)|=16\cdot2^{15}` and `|F_{S_2}(4)|=16\cdot2^{255}=2^{240}|F_{S_2}(2)|`; `c_{2*}ρ_{S_2}=ρ_{S_2}≠ρ_{S_1}`. **Corrected statement:** a dyadic tower with flat-layer constraints carries a single common layer `S` at every level, with `(H2)(1,1,1)`, `BP_loc`, and `D=15log(M_S/|G|)`; varying layers requires a specified non-flat coupling, not independent constraints.

### 3.2 Proof repair - report Lemma B / Theorem 2 `k=3` case (`PROVED`)

report Lemma B's `k(H)=3` argument implicitly assumes `Z(H)=1`; Theorem 2's case `Z(G)≠{e}` cites it to exclude `(z,k)=(2,3)`. Repair:
- If `k(H)=3` and `z=|Z(H)|≥2`, then `z=2` (else abelian) leaves one noncentral class of size `|H|−2`; its centralizer must have order `|H|/(|H|−2)`, an integer `≥2`, forcing `|H|≤4`; no nonabelian group has order `≤4`. Thus `Z(H)=1`.
- With `z=1`, the two noncentral class centralizer sizes `c_1,c_2≥2` satisfy `1/c_1+1/c_2=1−1/|H|`; `c_1=2` and `c_2=2|H|/(|H|−2)` is integral only at `|H|=6`, giving `S_3` and `κ(S_3)=3+2+3=8`.
- Then `(z,k)=(2,3)` is impossible, and the remaining bounds in Theorem 2 give `N_4(G)≥21|G|` nonabelian, equality only `S_3`, and `N_4≥8|G|` equality only `C_2`. Independent class-sum census here reproduces `N_4(S_3)=126`, `N_4(Q_8)=N_4(D_8)=736`, `N_4(A_4)=576`, `N_4(S_4)=2016`.

---

## 4. report reconciliation and exact toy certificate

report Theorem 1 proves `BP_loc(n',ϖ)` for the full-support latent-line model with `ϖ=1−m²v>0` (`m=1/(2G_max) ⇒ ϖ≥3/4`), hence upgrades report's forward separator to
`E+FVC+(H1)+RP+rank-one+BP_loc ⇏ (H2)_diag` for every finite `G≠1`. Our independent exact-rational check on the `L=2`, two-line, `m=1/2` toy confirms `K` preserves `H_0`, `P_x` commutes with `P_Σ`, and on `H_0` the matrix `(I−K)−(3/16)I` is positive definite (exact LDL pivots; min pivot `0.003255`), certifying the claimed gap bound `(1−m²v)p_hit=3/16`. The line-factor contraction argument (2.1) requires `f_hit` with zero product-Haar conditional mean (it is false for arbitrary `f∈H_0` fixed by `P_x`), which is indeed the object used. Combining this with repaired report: both constrained Wall-II bridge directions now fail in explicit pure-link classes; neither statement addresses actual 4D SU(2) Wilson Gibbs measures.

---

## 5. FT-W trace-branch boundary layer (`PROVED`)

Define `x*=0.000486854994…` by `f(x*)=2log(1+x*)−log(1+x*^2)=2/2055`, `η*=e^{1/2055}−1=0.000486736422…`. In the trace-cap regime `mℓ0≤−log x*=7.6275…`, `X_max=Θ^{1/α}` at the threshold. For `Θ≤η*^α`, every `x≤X_max` has `G_Θ(x)≤2log(1+x)≤2/2055`; for `Θ≥x*^α`, choosing admissible `x=x*` gives `q=x*^β Θ^{-1/(1-α)}≤x*^2`, hence `G_Θ(x*)≥f(x*)=2/2055`. Therefore `η*^α≤Θ_true(α)≤x*^α`; the relative interval width is at most
`1−(η*/x*)^α≤1−η*/x*=0.000243558<2.44×10^{-4}` (using `x*≥4868549/10^{10}` and `η*≤η_high` certified by rational Taylor bounds). This proves uniformly that report's boundary-layer correction is below `2.44×10^{-4}` relative (and exact endpoints are attained only in the respective limiting/non-interior cases). For `α=0.9999`, `β=10001`; using `x*` rational bracket, `β x_*(1+x_*)−2(1+x_*^2)>2.87>0`, so `G'(x*)<0` at `Θ=x*^α`, proving strictly `Θ_true<x*^α` and validating the interior-maximizer counterexample without floating-point trust.

---

## 6. Reproducibility and files

- `checks.py` → `checks.log`: **51 PASS / 0 FAIL**, pure stdlib; sections (1) rational Taylor/alternating certificates for `q∈(1027,1028)`, `D(1026..1028)`, cyclic realization; (2) C2 flat-layer pushforward counts and tower obstruction; (3) k=3 integrality repair plus independent class-sum census for `S3,Q8,D8,A4,S4`; (4) generating-rank/cycle-rank counterexamples (`D8×D8`, `D8^6145`), defect witnesses, cube incidence; (5) exact rational latent-line toy `H_0` invariance and exact LDL positive-definiteness of `(I−K)−(3/16)I`; (6) `x*`,`η*` rational brackets, uniform boundary width, `α=0.9999` derivative certificate.
- `earlier report.lean` (5 kernel-checked rational inequalities) + `earlier report.lean` → `axioms.log`; imports `Init` only, no `sorry`/custom axiom/`native_decide`.
- Public submission via `release-process/submit_public.py --wave report --slot report` (report plus public-safe Lean/check extras); `public repository` untouched.

**Final label ledger.** `PROVED`: exact rational boundary theorem and cyclic realization; corrected non-flat separator (with rank condition); report Lemma B/Theorem 2 repair; uniform FT-W boundary bound and derivative certificate; report audit/toy spectral bound. `ERRATUM`/`COUNTEREXAMPLE`: report Theorem 3(6) independent-layer tower (constrained class); report generating-pair/cycle-rank gap in stated generality; stale OPEN labels reconciled. `OPEN`: actual 4D SU(2) Wilson `SC-W*`, `FT-W*`, `E`, `(H2)_diag`, `BP_loc`, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
