# earlier report - Nonabelian Q8 (SU(2) subgroup) counterexample to `(UCA*) ⇒ (CF)_SN`, weighted character-norm theorem, and exact budget audit

**Slot:** earlier report (exploitation reserve, C07/C08 constructive RG/polymer/strong coupling). **Workdir:** `the working archive report/`.
**Scope:** finite-group single-site model class (0-dimensional terminal-density model) and exact finite-group norm algebra only. No actual 4D SU(2) Wilson estimate is claimed; `E`, `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, and the mass gap remain `OPEN`.

## 0. Result card

1. **Nonabelian counterexample (`COUNTEREXAMPLE`, exact rational certificate).** Extend earlier report's abelian `Z_7` obstruction to the **nonabelian quaternion group `Q_8 ⊂ SU(2)`** (order 8; its unique 2D irrep is the fundamental SU(2) spin-1/2 restriction). Take the conjugation-invariant class function `φ` with values `(-1, 1, -1, 0, 1)` on classes `({1}, {-1}, {±i}, {±j}, {±k})`. Then `φ` has sup-norm 1, mean 0, and **exact character-basis `ℓ¹` norm `3/2`** (coefficients: trivial `0`, `χ_{+1,-1}=-1/2`, `χ_{-1,-1}=+1/2`, `χ_2=-1/2`, other two 1D `0`). Put `f_± = 1 ± ε φ`, `ε=1/20`, `a=5/2`, `θ*=5/8=a/4`. Both `f_±` are positive normalized class functions, and one common activity family `w_N = ± ε φ` relative to Haar `g_0=1` satisfies the KP clause of `(UCA*)`: `e^{5/2} sup|w_N| = e^{5/2}/20 < 5/8` (certified by `e<2.72` and `2.72^5 < 625/4`). Yet for **every** fixed positive reference `g`, every `a>0` and `(θ_0,θ_W)` with `θ_0+θ_W ≤ θ* ≤ a/4`, both parities cannot satisfy unweighted character-basis `(CF)_SN`: subtracting `W_+ - W_- = -log(f_+/f_-) = -L φ` (exact because `φ∈{-1,0,1}`, so `φ^{2k+1}=φ`, and `mean φ=0`) with `L=log(21/19) > 1/10` gives character `ℓ¹` norm `L·(3/2) > 3/20`, while the two `(CF)_SN` bounds and `θ_W ≤ θ* ≤ a/4` force `≤ (a/2)e^{-a} = (5/4)e^{-5/2} < 3/20` (since `e^{5/2} > 25/3`, certified by `(27/10)^5 > 625/9`). Contradiction. Thus `(UCA*) ⇏ (CF)_SN` already for a **gauge-invariant nonabelian class-function** model on a finite subgroup of SU(2).
2. **Weighted character-norm theorem (`PROVED`, exact Hilbert-Schmidt contraction).** For a finite group `G` with `m` irreps and class functions `f = Σ_ρ a_ρ χ_ρ`, `a_ρ = (1/|G|)Σ_g f(g)\bar χ_ρ(g)`, define `‖f‖_{CF,w} := Σ_{ρ≠1} w_ρ |a_ρ|` (`w_ρ ≥ 0`). Then
   `‖f‖_{CF,w} ≤ (Σ_{ρ≠1} w_ρ²)^{1/2} ‖f‖_2 ≤ (Σ_{ρ≠1} w_ρ²)^{1/2} ‖f‖_∞`,
   with Plancherel `‖f‖_2² = Σ_ρ |a_ρ|²`. In particular the **normalized weights `w_ρ = (m-1)^{-1/2}`** give exact contraction constant 1 (`≤ ‖f‖_∞`), and any weights with `Σ w_ρ² ≤ 1` make `(UCA*) ⇒` weighted `(CF)_SN` at the same KP budget. Unweighted weights `w_ρ=1` give constant `√(m-1)`, which grows with `m` and exceeds 1 for `Q_8` (`m-1=4`, `√(m-1)=2`; explicit `φ` attains `1.5`), matching the failure. This identifies the exact norm normalization that repairs the one-way arrow, while leaving actual Wilson `(CF)_SN` `OPEN`.
3. **Audit of inherited claims.** earlier report's `Z_7` result is correct and now has a nonabelian class-function analogue; earlier report's suggestion to "extend to a nonabelian finite group" is completed here with exact arithmetic. No conflict with earlier report/133: keep only `(REF)_KP + (CF)_SN ⇒ (UCA*) ⇒ E`, or define `(CF)_SN` using the weighted norm above. The rank-2 `X/ψ` counterexample and the `2/137`, `1/8192`, `1/4097` constants are unchanged and not used here beyond scope guards.

## 1. Proof details

### 1.1 Q8 character table and φ
`Q_8` has 5 conjugacy classes with sizes `(1,1,2,2,2)`, four 1D characters `χ_{a,b}` (`a,b=±1`, values `(1,1,a,b,ab)`) and one 2D character `χ_2` with values `(2,-2,0,0,0)`; `Σ_ρ d_ρ²=4·1+4=8`. Orthogonality is checked exactly in `checks.py` (all 10 pairs). `φ` is a class function, hence invariant under conjugation (gauge-invariant one-link density). Its character coefficients `a_ρ=(1/8)Σ_C |C| φ_C χ_ρ(C)` are exact:
`a_{++}=0`, `a_{+,-}=-1/2`, `a_{-,+}=0`, `a_{-,-}=1/2`, `a_2=-1/2`, so `Σ_{ρ≠1}|a_ρ|=3/2` and `mean(φ)=0`. Plancherel `Σ|a_ρ|² = mean(φ²) = 4/8=1/2` is checked.

### 1.2 `(UCA*)` clauses and contradiction
`f_±=1±(1/20)φ` satisfy `min f_±=19/20>0`, `(1/8)Σ_g f_±=1`. `w_±=±(1/20)φ`, `sup|w_±|=1/20`. With `a=5/2`, `θ*=5/8=a/4`, the KP norm is `e^{5/2}/20 ≤ (25/2)/20=5/8` (exact rational bounds `e<2.72`, `(2.72)^5<625/4`). Under `(CF)_SN` for a fixed reference `g`, put `W_±=-log(f_±/g)`. On one site the connected character cumulants are the nontrivial character coefficients, so `e^a Σ_{ρ≠1}|a_ρ(W_±)| ≤ θ_W`. Since `W_+-W_- = -log((1+εφ)/(1-εφ)) = -L φ` with `L=log(21/19)` (the series is finite modulo `φ^{2k+1}=φ`), and `L > 2(1/20 + (1/20)^3/3 + (1/20)^5/5) > 1/10`:
`3/20 < L·(3/2) = Σ_{ρ≠1}|a_ρ(W_+)-a_ρ(W_-)| ≤ (θ_W+θ_W)e^{-a} ≤ (a/2)e^{-a} = (5/4)e^{-5/2} < 3/20`,
using `e^{5/2}>25/3` (square: `e^5>(27/10)^5=143.489...>625/9=69.444...`). Contradiction. The argument is independent of the reference `g` and of `θ_0`; it holds for every `a>0` satisfying the budget, hence proves the failure of the implication at the fixed feasible `a=5/2` (and generally whenever the same inequalities hold).

### 1.3 Weighted contraction proof
Characters are orthonormal in `L²(G)`, giving `f=Σ_ρ a_ρ χ_ρ`, `‖f‖_2²=Σ|a_ρ|²` and `|a_ρ|≤?`; Cauchy-Schwarz:
`Σ_{ρ≠1} w_ρ|a_ρ| ≤ (Σ w_ρ²)^{1/2}(Σ_{ρ≠1}|a_ρ|²)^{1/2} ≤ (Σ w_ρ²)^{1/2}‖f‖_2 ≤ (Σ w_ρ²)^{1/2}‖f‖_∞`.
For `w_ρ=(m-1)^{-1/2}`, `Σ w_ρ²=1`, so the exact sup-norm bound is `‖f‖_{CF,w}≤‖f‖_∞`; with KP smallness `sup|w_N|≤e^{-a}θ*` this makes the weighted arrow fit the same budget. (This is a finite-group class-function theorem; for SU(2) truncations the number of irreps diverges, so the weights vanish as `m^{-1/2}` in any uniform version.)

## 2. Red-team / exact checks
`python3 the working archive report/checks.py > the working archive report/checks.log` → `SUMMARY: PASS=38 FAIL=0` (pure stdlib; no external files). Verifies: Q8 orthogonality all pairs; `sup φ=1`, `mean φ=0`; exact coefficients summing by `3/2`; Plancherel; positivity/normalization of `f_±`; rational bounds `e<2.72`, `e>2.7`, `(2.72)^5<625/4`, `(2.7)^5>625/9`; `log(21/19)>1/10`; `3/20<lower`; exact upper equals `3/20` and is strict via `e^{5/2}>25/3`; weighted-contraction sanity. Independent float cross-check of `log(21/19)` included. **No gap located.**

## 3. Consumer bridge and limits
- **C08/C16/C17:** strengthens earlier report/136: replace any statement that the norm failure is an abelian-only artifact; the `Q_8⊂SU(2)` class-function model is genuinely nonabelian and gauge-invariant. Keep `(UCA*) ⇏ (CF)_SN` for unweighted character norms; the safe non-circular chain remains `(REF)_KP + (CF)_SN ⇒ (UCA*) ⇒ E` (`PROVED-CONDITIONAL` on standard KP/Mayer). Weighted norm `w_ρ=(m-1)^{-1/2}` is the explicit repaired contraction norm for finite groups.
- **C07:** unaffected; the C07 weighted seam multi-sheet tail and `(FC≤16)`/support-count blockers remain `OPEN`; no arrow from this finite-group norm result to actual Wilson `E` or to the first-strip ceiling.
- **External credits:** internal only earlier report (`Z_7` counterexample, `checks.py` norms), earlier report/136 (C08 synthesis/state map), earlier report/106 (definition of `(CF)_SN`), earlier report/119 (C07 scope boundaries). No external files or unlicensed material used.

**Final labels:** Q8 nonabelian counterexample, exact character coefficients/l1=3/2, rational feasibility/contradiction bounds: `COUNTEREXAMPLE` / `PROVED` finite exact. Weighted character-norm contraction theorem: `PROVED` finite-group class-function algebra. Actual 4D SU(2) Wilson `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `(UPT)`, `E`, mass gap, C07 weighted seam tail: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
