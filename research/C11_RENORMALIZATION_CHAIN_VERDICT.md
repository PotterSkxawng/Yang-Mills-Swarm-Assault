# Campaign C11 decisive verdict: O4c/LOC2, complex-B holomorphy, 23-pairing control, c2_infinity = B_L, and B_eff

## Integrator card

- **Exact claims / labels:**
  1. **Decisive chain verdict (`PROVED-CONDITIONAL` / `OPEN`):** every actual-4D-SU(2)-Wilson target in the renormalization chain remains **OPEN**. The assembled existence-side chain is `PROVED-CONDITIONAL` on named printed readings `(W),(H),(A),(TL),(B5′)` and the RG2 complex-`B` reading: `(LOC2*) ⇒ (O4c)` with exponential kernel and finite second moment; uniform `c₂^{(k)}`; with `(SI+)` and tail capacity contraction/weighted Dini, a single history-independent `c₂∞` and `B_eff=c₂∞`; exact shooting `e_N−c_Gγ₂log N=((B_eff−B_L)/A_L)log N+O_h(1)`. The literal printed inputs first fail at `(A)`: the added-family extension is explicitly absent from printed `(B5)` (`sec03.tex:248-251`, Lemma `added` `:370`), then `(W),(H),(TL)` readings and `(B5′)`.
  2. **Sharp C11-L1 constants (`PROVED-CONDITIONAL` on `(LOC2*)`; finite algebra/constants `PROVED`):** kernel bound at rate `δ₀` with explicit polynomial prefactor
     `C₅^poly(x)=c₂|B(x)|²S₄(δ₀/2)²+c₄|B(x)|⁴S₄(δ₀/4)⁴+c₆|B(x)|⁶S₄(δ₀/6)⁶`, `c₂=4A₀²+9A₀³`, `c₄=27A₀³+48A₀⁴`, `c₆=375A₀⁵`, `S₄(γ)=((1+e^{−γ})/(1−e^{−γ}))⁴`; pure exponential at every `δ<δ₀` with `C₅^{(2)}(δ)=Σ_n c_n S₄(δ₀/n)^n K_n(δ₀−δ)`, `K_n(ε)=max(1,e^{4ε}(n/(eε))^{4n})`; torus comparison at every `κ<min(κ₀,δ₀/4)` with sharp ceiling `min(κ₀,δ₀/4)`. Old fixed `κ_V=min(κ₀/2,3δ₀/16)` (and stale `min(κ₀/2,δ₀/16)`) is **retired as “sharp”** and remains only a valid conservative fallback.
  3. **C11-L2 complex-`B` holomorphy (`PROVED-CONDITIONAL` OCR reading; strict print-only `OPEN`):** RG2 Lemmas 1-2 plus Smith B3(b) support joint holomorphy on the printed domain; no page-image line lock at `(A1-C)` was added this wave.
  4. **C11-L3 finite combinatorics (`PROVED`, exact finite/algebra/Gaussian model class):** 23 connected pairings (`1+3+1+3+15`), 463 ordered monomials (`4+27+9+48+375`), 271 Wick-weighted (`4+27+9/2+48+375/2`), ≤6 legs, `p₀=24` sharp at fixed rate; row-sum `|z₂|≤15A₀⁵D` sharp and simultaneously saturated; `N_b` linear in row-sum class; log exponents `20` vs `32`; `M=20` supersedes `M=32` under row-sum; sharper lower witness `N_chain(D)` ratio→`6!=720`, leading coefficient `1/(6!)³`.
  5. **C11-L4 corrected residual logic and compensation (`PROVED` algebra; `COUNTEREXAMPLE` in analytic and finite-local model classes; actual Wilson `OPEN`):** with `Δ₀=c₂⁰−B_L` and `Δ_fb=L(V∞)+Q(V∞,V∞)`, `B_eff−B_L=Δ₀+Δ_fb`; equality holds iff the **single scalar** condition `(M0) Δ₀+Δ_fb=0` (containment `(M≤) Δ₀+Δ_fb≤0`). The inherited “iff `(R1)&(R3)`” is **false as an equivalence**; `(R1)&(R3)` is sufficient, not necessary. Exact six-row truth table; affine compensation `B₀=B_L−1/40` gives `B_eff=B_L` with both `(R1),(R3)` false; pinned single-plaquette + Gaussian-determinant cancellation locus has exactly two positive roots `τ₁≈0.2370469982449098`, `τ₂≈3.242119668421757` where `c₂^pure=1507/6144>B_L` and feedback is nonzero yet `B_eff=B_L`. Minimal missing lemma is `(M0)`/`(M≤)`, not two independent zero lemmas. History independence splits into H1 (pointwise), H2 (log-slope, `Σc_j=∞` sufficient finite-dim), H3 (strong history-uniform `O_h(1)`, needs capacity contraction/weighted Dini; `(SI+)` alone insufficient via CE-2).
  6. **C11-L5 infinite-dimensional obstruction (`PROVED` finite-dim; `PROVED`/`COUNTEREXAMPLE` abstract ℓ² class; actual Wilson `OPEN`):** repaired CE-1 gives deficit `Θ((log j)^{−α})`, weighted residual `−Θ((log N)^{1−α})→−∞`; CE-2 gives `Θ(1/log log j)`, residual `+Θ(log N/log log N)→+∞` even with `B_eff=B_L`, `c₂(j)↓B_L`. Capacity contraction `∃a,ρ<1: ‖M₀ᵃ‖≤ρ` or weighted-Dini decay is necessary; exclusion of eigenvalue `1` alone is insufficient.
  7. **C11-L6 determinant-tail/ladder (`PROVED`/`COUNTEREXAMPLE` finite-local model class, exact rationals; actual 4D pinned determinant `OPEN`):** discrepancy resolved: right-trivialized single plaquette `L_G=−6155/12288`, `Q_G=361/2048` is the stated determinant object; ordinary-coordinate Hessian `L_G^ord=−4015/9216`, `Q_G^ord=625/4608` is a different object, not a seed erratum. Two-plaquette ladder exact tail `L_G^(2)=−526394487606440275/15040469158768204722`, `Q_G^(2)=−1719934005744627665/360971259810436913328` (nonzero shared-link interaction). Scalar cascade `B_eff(λ)=c₂⁰+L_G/(1−λ)+Q_G/(1−λ)²`, `c₂⁰=6725/18432`, straddles `B_L(13)`: single `B_eff(1/2)=157/2304<149/1000<B_L<3/20<21779/18432=B_eff(3/4)`; ladder `B_eff^(2)(3/4)≈0.148624602375<149/1000<B_L<3/20<B_eff^(2)(1/2)≈0.275798559377`. Prior pinned 2×2 straddle `887/6144<149/1000<B_L<3/20<521/2048` re-verified.
  8. **C11-L7 model/testbed separators (`PROVED`/`COUNTEREXAMPLE` in stated classes; actual Wilson separator `OPEN`):** 2D low-temperature Ising scaling `D∞=3log2≈2.07944>2/137` (gapped yet E fails); constant spectator `D_N=15log g`, `g=2` gives `15log2≈10.3972>2/137` with all C11 outputs unchanged, `g=1` gives `0≤2/137`.
  9. **C11-L8 consumer bridge (`PROVED` graph/algebra; E-GATE/H2-GATE and actual Wilson `OPEN`):** 10-row scope-typed contract; no C11 node reaches E, mass gap, H2, UV/Wall2/OPE; scope DAG acyclic (38 nodes/38 edges). `E-GATE` constants: `C*=1708/25`, `q=3416/3425`, `1−q=9/3425`, `δ_j≤(25/1708)q^{2^j}`, `δ₁` bound `6832/469225=0.0145601790…`, gap floor `m≥ℓ₀⁻¹log(3425/3416)≈0.002631195787/ℓ₀>9/(3425ℓ₀)` with `9/3425<log(3425/3416)<9/3425+(9/3425)²/(2(1−9/3425))`. H2 correction: unqualified `C_A^min=1/λ_⊥` is false; exact threshold `C_A^*=1/α_*`, `α_*=sup{α∈(0,λ_⊥):S_H(α)>0}`, `S_H(α)=L_HH−L_HV(L_VV−αI)⁻¹L_VH`, frontier `C_B^min=t/S_H(α)` nonincreasing in `C_A`. Example `L=[[2,1],[1,2]], T_c=diag(3,0)` gives `α_*=3/2`, `C_A^*=2/3>1/2`, frontier `6,3,9/4` at `C_A=3/4,1,2`; counterexample `L'=[[1,1],[1,1]], T_c=diag(3,0)` has `λ_⊥=1` but is infeasible for all finite `C_A,C_B`. Consumer contract uses `(M0)/(M≤)`, not `(R1)&(R3)` conjunction.
  10. **Reproducibility (`CERTIFIED-REPRODUCED`, exact checks):** 17 pinned prior-wave campaign-layer targets rerun in isolated sandboxes under `python3 -I -B`: 748 PASS/0 FAIL, deterministic over two runs, 47-file SHA-256 lockfile stable; 55 fresh-code re-derivations PASS/0 FAIL; 5/5 script/input/pin corruptions detected. Reproducibility does not upgrade any mathematical label or actual-Wilson OPEN status.
- **Scope:** actual 4D SU(2) Yang-Mills Wilson theory remains `OPEN`; all finite, combinatorial, exact-rational, abstract-ℓ² and finite-local-model results are labelled as such and never presented as actual 4D Wilson theorems. No mass gap, existence, continuum or Clay-level claim.
- **Constants:** `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `γ₂=51/121`, `B_L/A_L=17/(11π²)`, `A_L(13)=0.952906917895…`, `B_L(13)=0.149213105997…`, `149/1000<B_L(13)<3/20`, `A_L(3)=0.408146557323…`, `B_L(3)=0.063910560808…`; `δ₀=12ln2≈8.3177661667`, `S₄(δ₀/2)=(65/63)⁴`, `S₄(δ₀/4)=(9/7)⁴`, `S₄(δ₀/6)=(5/3)⁴`; `C₅_old≈7.91451484625×10⁷`, `C₅^{(2)}(δ₀/2)≈3.3132058952×10⁸`, `C₅^{(2)}(3δ₀/4)≈1.3570707607×10¹²`; residual constants above; `c₂^pure=1507/6144`, `L_q=−167/384`, `Q_q=1/8`, `c₂(1/4)=887/6144`, `c₂(1)=−397/6144`, `c₂(7/2)=521/2048`, vertex `τ_v=167/96`, minimum `c₂(τ_v)=−9805/73728`; `K=[[2,1/2],[1/2,3]]`, `F=[[1/2,1/8],[1/8,1/4]]`, `‖F‖∞=5/8`, `ℓ((I−F)⁻¹)=400/529`; E-GATE/H2 constants above.
- **Files:** `REPORT.md`; `verdict_checks.py` → `verdict_checks.log` (`SUMMARY PASS=69 FAIL=0 TOTAL=69`, pure Python 3 stdlib, deterministic, reads only the workspace Smith source for line-lock checks and accepted-wave evidence summaries for audit); `CLAIM.md`; campaign live `LEDGER.md`, `LANES.md`, `DIRECTIVES.md`, `DOSSIER.md`.
- **One-line public summary:** The existence-side renormalization chain is adjudicated: conditional on named printed readings it closes `(LOC2*)⇒(O4c)` with doubled kernel/torus rate ceilings, reduces `B_eff=B_L` to one scalar compensation identity (not two independent zeroes), refutes the naive H2 boundary, and confirms by exact model tests, abstract ℓ² obstructions and a pinned clean rerun that every actual 4D SU(2) Wilson target-uniform `(O4c)`, complex-`B` print lock, actual `(M0)/(M≤)`, history independence and 4D pinned `B_eff`-remains open.
- **Opening exploited → result → ledger status change:** prior-wave conditional chain, CE-1/CE-2 obstruction, combinatorial census, pinned testbed and consumer DAG; plus late sharp-rate reports and this wave’s residual-logic, determinant-tail, consumer-scope and reproducibility reports → corrected single-scalar residual criterion with exact affine/pinned compensation counterexamples; sharpened `(LOC2*)⇒(O4c)` constants and line-locked failing clause `(A)`; exact two-plaquette ladder determinant tail and cascade straddles; H2 exact Schur threshold with counterexample; isolated 748-check rerun manifest → every C11-L1..L8 row moves from launch `OPEN` to its scoped verdict; actual 4D Wilson rows remain `OPEN`.

---

## 1. Live verdict card and ledger status changes

| Ledger item | Exact target | Scoped verdict | Evidence | Residual / next decisive test |
|---|---|---|---|---|
| C11-L1 | Actual-Wilson O4c/LOC2 uniform-in-background with `(W),(H),(A),(TL)` verified | `PROVED-CONDITIONAL` for `(LOC2*)⇒(O4c)` and `(W),(H),(A),(TL),(B5′)⇒(LOC2*)`; sharp kernel rate `δ₀` (polynomial prefactor) / any `δ<δ₀` pure exponential; torus any `κ<min(κ₀,δ₀/4)` ceiling sharp; old fixed `κ_V` retired as “sharp”; actual Wilson `OPEN` first at `(A)` `sec03.tex:248-251`, then `(W),(H),(TL)` readings and `(B5′)` | sharp-rate reports (62/38 PASS), consumer-scope report (47/0), Chief verdict checks (§2) | line proofs/counterexamples for `(W),(H),(A),(TL),(B5′)`; uniform ball reading; complex-`B` print lock |
| C11-L2 | Complex-B holomorphy from primary sources and line-level print lock | `PROVED-CONDITIONAL` on OCR reading of RG2 Lemmas 1-2 + Smith B3(b); strict print-only `OPEN` at `(A1-C)` | prior-wave chain/print audits; reproducibility rerun | page-image/line lock |
| C11-L3 | 23-pairing/463-monomial Wick/tree localization, `N_b` bounds, `p0=24` sharpness | `PROVED` (finite algebra/combinatorics/Gaussian model class) | prior-wave combinatorics/testbed reports; reproducibility rerun | none in finite class; no actual-Wilson closure by itself |
| C11-L4 | Actual-Wilson `c₂∞=B_L`, history independence, `B_eff=B_L` or exact residual | actual Wilson `OPEN`; `PROVED` residual algebra: equality iff single scalar `(M0) Δ₀+Δ_fb=0` (`(M≤)` for containment); `(R1)&(R3)` sufficient not necessary; six-row truth table; affine compensation and pinned two-root cancellation locus `COUNTEREXAMPLE` in model classes; history H1/H2/H3 separation | residual-logic report (47 PASS), Chief exact/symbolic/interval checks (§3) | actual `M₀,R_G`, `(SI+)`, capacity contraction/weighted Dini, actual `(M0)/(M≤)` evaluation |
| C11-L5 | Total contraction/neutral modes/capacity contraction; infinite-dimensional cascade obstruction | finite-dim `Σc_j=∞` `PROVED`; infinite-dim capacity-contraction necessity `PROVED`/`COUNTEREXAMPLE` abstract ℓ² (repaired CE-1 + CE-2); actual Wilson tail `OPEN` | prior-wave red-team/CE checks; reproducibility rerun | actual-Wilson capacity contraction/weighted-Dini decay; neutral/Jordan exclusion |
| C11-L6 | Pinned Balaban Gaussian-determinant `B_eff` exact computation | actual 4D pinned determinant `OPEN`; `PROVED`/`COUNTEREXAMPLE` finite/local model class: right-trivialized vs ordinary-coordinate single-plaquette discrepancy resolved; exact two-plaquette ladder tail nonzero; scalar cascade straddles `B_L` on single and ladder coefficients; prior 2×2 pinned straddle re-verified | determinant-tail report (13/0 algebra checks, exact logs), Chief exact checks (§4) | exact 4D pinned Balaban determinant or obstruction |
| C11-L7 | 2D/3D/testbed non-Wilson laws and separators | `OPEN` for actual-Wilson separator theorem; `PROVED`/`COUNTEREXAMPLE` in stated model classes: 2D Ising `3log2>2/137`, spectator `g=2` `15log2>2/137`, `g=1` `0≤2/137` | consumer-scope report; reproducibility rerun | actual-Wilson separator theorem |
| C11-L8 | Bridge to C10/C12/C13/C14/E | `PROVED` graph/algebra: three-gate factorization, no C11→E/mass-gap/H2/UV/Wall2/OPE path; exact E-GATE constants and gap floor; exact H2 threshold `C_A^*=1/α_*`, frontier `C_B^min(C_A)`, counterexample to `1/λ_⊥`; actual E/H2 `OPEN` | consumer-scope report (47/0, 10-row contract), Chief exact checks (§5) | actual-Wilson E-GATE, H2-GATE, uniform `α_*>0`, summability `log⁺C_B,j^min` |

---

## 2. Certified constants and sharp O4c/LOC2 package

All enclosures use exact rational interval arithmetic (`fractions.Fraction`) with explicit series tail bounds; no floating-point value decides a predicate. `verdict_checks.py` logs **69 PASS / 0 FAIL**.

- **`π`:** Machin `π=16atan(1/5)−4atan(1/239)`, alternating remainder bound; bracket width `<10⁻²⁵`.
- **`log 2, log 3, log 13`:** `ln((1+y)/(1−y))=2Σ y^{2k+1}/(2k+1)` with positive geometric remainder; widths `<10⁻⁵⁰`, `<10⁻⁴⁰`, `<10⁻³⁰`. **`e`:** factorial series with tail, width `<10⁻¹⁰⁰`.
- **Derived values:** `A_L(13)∈[0.952906917895,0.952906917896]`, `B_L(13)∈[0.149213105997,0.149213105998]`, `A_L(3)∈[0.408146557323,0.408146557324]`, `B_L(3)∈[0.063910560808,0.063910560809]`; `γ₂=c_*/c_G²=51/121` exact; `B_L/A_L=17/(11π²)` interval; certified straddle `149/1000<B_L(13)<3/20`.
- **Sharp rate package (Δ₀ = `δ₀ = 12ln2` sample `≈8.317766166719`):** exact rational values `e^{−δ₀/2}=1/64`, `e^{−δ₀/4}=1/8`, `e^{−δ₀/6}=1/4`, so `S₄(δ₀/2)=(65/63)⁴`, `S₄(δ₀/4)=(9/7)⁴`, `S₄(δ₀/6)=(5/3)⁴`; `c₂=13, c₄=75, c₆=375` at `A₀=1` and `C₅` grouping verified at rational `(A₀,S)` samples.
- **Exact `C₅_old` (polynomial-free rate `δ₀/2`):** `13(65/63)⁸+75(9/7)¹⁶+375(5/3)²⁴ = 79145148.4625…`; check `7.91451484×10⁷ < C₅_old < 7.91451485×10⁷`.
- **Absorption `K_n(ε)=max(1,e^{4ε}(n/(eε))^{4n})`:** verified exact rational bound `((D+4)/4)^{4n}2^{−mD} ≤ K_n^{upper}(m ln2)` for `n=2,4,6`, `m=1,2,3`, `D≤60`; certified `C₅^{(2)}(δ₀/2)∈[331320589.52,331320589.52]` (inside `(3.31320588×10⁸,3.31320591×10⁸)`) and `C₅^{(2)}(3δ₀/4)≈1.3570707607×10¹²`. Note: at equal rate `δ₀/2`, old polynomial-free `C₅_old` has the smaller constant than the absorbed formula; the gain is the rate ceiling.
- **Rate dominance:** for every positive `κ₀,δ₀`, each old fixed rate `min(κ₀/2,δ₀/16)`, `min(κ₀/2,3δ₀/32)`, `min(κ₀/2,δ₀/8)`, `min(κ₀/2,3δ₀/16)` is strictly below `min(κ₀,δ₀/4)` because `κ₀/2<κ₀` and every old `δ₀`-term is `<δ₀/4`; checked symbolically and on a 36-point rational grid. Sample `κ₀=δ₀=1`: stale `1/16 <` old quoted `3/16 <` admissible `(1−1/5)(1/4)=1/5 <` ceiling `1/4`.
- **Source lock for first failing clause `(A)`:** `sec03.tex:248-251` states that applying the second stage to the fluctuation action plus a further family of activities “is not part of the printed statement”; Lemma `added` (`Added families in the second stage of (B5)`) is at `sec03.tex:370`; printed torus comparison at `sec03.tex:985` gives `κ_V=min{δ₀/4, κ/(16M), δ₁/8}`. This is a proof-reading gap in the literal printed inputs, not a mathematical counterexample to actual Wilson.

---

## 3. C11-L4 corrected residual logic, compensation witnesses, and history hierarchy

**Setting and exact criterion.** Under the conditional bundle `(O4c)`/localized Lipschitz `c₂^loc`, TAIL with capacity contraction `(A-cap)` or weighted Dini `(A-W)`, and `(SI+)`, let `V∞=(I−M₀)⁻¹R_G`, `c₂^loc(V)=c₂⁰+L(V)+Q(V,V)`, `Δ₀:=c₂⁰−B_L`, `Δ_fb:=L(V∞)+Q(V∞,V∞)`. Then
```
B_eff − B_L = Δ₀ + Δ_fb.
```
Equality `B_eff=B_L` is equivalent to the single scalar equation **(M0)** `Δ₀+Δ_fb=0`; containment `B_eff≤B_L` is equivalent to **(M≤)** `Δ₀+Δ_fb≤0`.

**Erratum (accepted).** The inherited claim “`B_eff=B_L` iff `(R1) c₂⁰=B_L` and `(R3) L(V∞)+Q(V∞,V∞)=0`” is false as an equivalence. `(R1)&(R3)` implies `(M0)` but is strictly stronger: `(R1)&(M0)⇔(R3)` and `(R3)&(M0)⇔(R1)`; neither `(R1)` nor `(R3)` follows from `(M0)`. The inequality statement `(M≤)` was already correct.

**Exact affine witness (`COUNTEREXAMPLE` in analytic RG model class).** For
```
u'=u−A−(B₀+ℓR)/u,   R'=λR+μ,   c₂(R)=B₀+ℓR,
λ=1/2, μ=1/50, ℓ=5/8,
```
`R*=1/25`, `ℓR*=1/40`, `B_eff(B₀)=B₀+1/40`. At `B₀=B_L−1/40`, `B_eff=B_L` identically in `Q(B_L)` while `Δ₀=−1/40≠0` and `Δ_fb=+1/40≠0`: both `(R1),(R3)` fail and equality holds. The full truth table is realized exactly:

| Row | Model / data | `Δ₀` | `Δ_fb` | `(R1)` | `(R3)` | `B_eff−B_L` |
|---|---|---:|---:|---|---|---|
| TT | `M=0,R_G=1,B₀=B_L,ℓ=1,Q=−1` | `0` | `0` | true | true | `0` |
| TF | affine `B₀=B_L,ℓ=5/8,μ=1/50` | `0` | `+1/40` | true | false | `+1/40>0` |
| FT | `M=0,R_G=0,B₀=1/10` | `1/10−B_L<0` | `0` | false | true | `1/10−B_L<0` |
| FF-eq | affine `B₀=B_L−1/40` | `−1/40` | `+1/40` | false | false | `0` |
| FF-eq-Q | `M=0,R_G=1,B₀=B_L−3/8,ℓ=1/4,Q=1/8` | `−3/8` | `+3/8` | false | false | `0` |
| FF-ineq | affine `B₀=1/5` | `1/5−B_L>0` | `+1/40` | false | false | `>0` |

In particular, pure-Wilson matching `(R1)` alone (`B₀=B_L`) gives `B_eff=B_L+1/40>B_L`, so it is not sufficient for containment; compensation cannot be excluded without feedback control. Both `Q=0` and genuinely quadratic `Q≠0` compensation occur.

**Pinned single-plaquette + Gaussian-determinant cancellation locus (`PROVED` exact rational algebra + interval IVT; `COUNTEREXAMPLE` finite-local model class).** With exact one-plaquette coefficients `c₂(τ)=1507/6144−(167/384)τ+(1/8)τ²`, pinned cascade `F=[[1/2,1/8],[1/8,1/4]]`, `‖F‖∞=5/8<1`, `ℓ((I−F)⁻¹)=400/529`, `τ*=400g/529`, the equation `c₂(τ*)=B_L(13)` is a convex quadratic with exactly two positive roots:
```
τ₁ ∈ (0,1/4),  τ₁ ≈ 0.237046998244909793954…
τ₂ ∈ (1,7/2),  τ₂ ≈ 3.242119668421756872713…
τ± = 167/96 ± 4√D,   D=(167/384)²−(1/2)(1507/6144−B_L(13)) ≈ 0.141100964891 > 0.
```
Vertex `τ_v=167/96`, minimum `c₂(τ_v)=−9805/73728<0<B_L`. Both roots lie in the negative-feedback region `(0,167/48)` (since `τ₂<167/48≈3.47917`). Certified signs: `c₂(0)=1507/6144>3/20>B_L`, `c₂(1/4)=887/6144<149/1000<B_L`, `c₂(1)=−397/6144<B_L`, `c₂(7/2)=521/2048>3/20>B_L`. At each root `Δ₀=c₂^pure−B_L=+0.09606684191877…>0` (`(R1)` fails) and `Δ_fb=B_L−c₂^pure=−0.09606684191877…≠0` (`(R3)` fails), while `Δ₀+Δ_fb=0`. This lifts compensation to the pinned exact testbed, but remains finite/local, not a 4D Wilson theorem.

**Minimal missing lemma and history-independence hierarchy.** For actual Wilson the equality/containment branch has one scalar missing lemma `(M0)` (or `(M≤)`), not a conjunction of independent zeroes; if a two-clause split is desired one must independently prove `(R1)` or `(R3)` first. History independence splits into three levels:
- **H1 (pointwise coefficient limit):** `c₂^loc(V_j)→c₂^loc(V∞)` under TAIL with `(A-cap)/(A-W)` and localized Lipschitz `c₂^loc`.
- **H2 (logarithmic slope/ratio independence):** under `(SI+)`, finite-dimensional total contraction `Σc_j=∞` is sufficient for the logarithmic-slope limit; `Σc_j<∞` leaves a history-dependent slope.
- **H3 (strong history-uniform `O_h(1)` shooting residual):** requires capacity contraction `‖M₀ᵃ‖≤ρ<1` or weighted-Dini decay; `(SI+)` alone is insufficient (CE-2 is step-homogeneous with fixed linear `L` yet history-dependent and has `B_eff=B_L`, `c₂(j)→B_L` pointwise while the weighted residual diverges `+Θ(log N/log log N)`). Spectral exclusion of eigenvalue `1` is insufficient in infinite dimension (repaired CE-1).

---

## 4. C11-L6 determinant-tail discrepancy and two-plaquette ladder (finite-local model)

**Discrepancy resolution.** The stated right-trivialized Gaussian determinant `O_G(V)=−½log det(H₂(V)+m²I)` with `V=U_A e^{iB}` has single-plaquette tail `L_G=−6155/12288`, `Q_G=361/2048` (the prior seed value). An independent clean-room implementation reproduces it. The other value `L_G=−4015/9216`, `Q_G=625/4608` is reproduced exactly as the determinant tail of the ordinary-coordinate Hessian `H_ord(B)=∂²_B S(U_A e^{iB})` - a different object; the working discrepancy was a wrong-object extraction, not an erratum to the seed. Exact algebra checks log `13 PASS/0 FAIL`; both values are retained with their object labels.

**Two-plaquette ladder.** For the 7-link ladder with plaquettes `(0⁺,3⁺,5⁻,2⁻)` and `(1⁺,4⁺,6⁻,3⁻)` sharing link 3, backgrounds `A₀` on link 0 and `A₁` on link 6, gauge-fixed mass regulator `m²=1`, coherent multiplicative convention `U=U_A e^{iB}`:
```
L_G^(2) = −526394487606440275 / 15040469158768204722 ≈ −0.03499854173761368
Q_G^(2) = −1719934005744627665 / 360971259810436913328 ≈ −0.004764739460553858
```
Nonzero cross-plaquette mixed jet; a disconnected pair is block-diagonal with zero mixed `A₀A₁` coefficient, so this is a shared-link interaction and the tail is not a sum of local single-plaquette tails.

**Determinant cascade straddle.** With `c₂⁰=6725/18432` and scalar cascade `B_eff(λ)=c₂⁰+L_G/(1−λ)+Q_G/(1−λ)²`:
- single plaquette: `B_eff(1/2)=157/2304≈0.068142` (shift `−1823/6144`) and `B_eff(3/4)=21779/18432≈1.181586` (shift `+2509/3072`), giving
  `157/2304 < 149/1000 < B_L(13) < 3/20 < 21779/18432`;
- ladder: `B_eff^(2)(3/4)=6867098874646427235455/46204321255735924905984≈0.148624602375` (near-miss gap `0.000375398<1/1000` below `149/1000`) and `B_eff^(2)(1/2)=12743085239324144378495/46204321255735924905984≈0.275798559377`, giving
  `B_eff^(2)(3/4) < 149/1000 < B_L(13) < 3/20 < B_eff^(2)(1/2)`.

No structural identity fixes the sign of `B_eff−B_L`; determinant-generated feedback straddles the certified `B_L` bracket on both single and ladder pinned coefficients. All statements are finite-dimensional gauge-fixed local SU(2) plaquette/ladder model results with `m²=1`; actual 4D pinned Balaban Gaussian-determinant `B_eff` remains `OPEN`.

---

## 5. C11-L8 consumer scope, E-GATE separation, and H2 correction

**Scope-typed theorem sheet and contract.** The consumer contract has 10 rows (`SCOPE-O4C`, `SCOPE-COMPLEXB`, `SCOPE-WICK`, `SCOPE-C2`, `SCOPE-HIST`, `SCOPE-CFN`, `SCOPE-DET`, `SCOPE-TESTBED`, `BRIDGE-E-GATE`, `BRIDGE-H2`), all actual-Wilson statuses `OPEN` or `NOT_CLAIMED`; no row promotes a model/testbed/conditional statement to actual Wilson `PROVED`. Scope DAG acyclic (38 nodes, 38 edges); no C11 node reaches `E_GATE`, `MASS_GAP`, `H2_GATE`, `UV_OS_TRANSFER`, `WALL2_ALPHA` or `OPE_WARD`; `E_GATE→E_LEMMA_1075→E_PROP_1076→MASS_GAP` intact; `O4C` does not reach `BEFF_EQ_BL/BEFF_LE_BL`; `LOC2_STAR` reaches `BEFF` only via `BEFF_ID`.

**E-GATE→mass-gap constants (`PROVED` deterministic implication; `E-GATE` `OPEN`).** If `D_N(h;ℓ₀)≤2/137` for all `N≥K`, then with `C*=1708/25`:
`q=C*(2/137)=3416/3425<1`, `1−q=9/3425`, `C*⁻¹q=2/137`, `δ_j≤C*⁻¹q^{2^j}`, at `j=1` bound `25/1708·q²=6832/469225≈0.0145601790`, and gap floor
`m ≥ ℓ₀⁻¹log(3425/3416) ≈ 0.002631195787/ℓ₀ > 9/(3425ℓ₀)`, with certified rational bounds `9/3425 < log(3425/3416) < 9/3425+(9/3425)²/(2(1−9/3425))`. One-cutoff split `3/274+1/274=2/137`, `C*(3/274)=2562/3425`, `C*(1/274)=854/3425`.

**Separations (`COUNTEREXAMPLE` in stated model classes).** A constant spectator factor `g>1` gives `D_N=15log g` for every `N,S`: `g=2` gives `15log2=10.397207708…>2/137` while all coupling-recursion, `B_eff`, CFN and `(O4c)` data are unchanged; `g=1` gives `D_N=0≤2/137`. 2D low-temperature Ising scaling gives `D∞=3log2=2.079441542…>2/137` (gapped yet E fails). Hence C11 outputs do not imply E-GATE, E-GATE does not determine tuning, and mass gap alone does not imply E.

**H2 exact feasible boundary (`PROVED` algebra; `H2-GATE` `OPEN`).** For `α=1/C_A∈(0,λ_⊥)`, define `S_H(α)=L_HH−L_HV(L_VV−αI)⁻¹L_VH`. H2 holds for some `C_B` iff `S_H(α)` is positive semidefinite (with kernel condition on `T_c`); when `S_H(α)>0`, `C_B≥λ_max(S_H(α)^{-1/2}T_cS_H(α)^{-1/2})`. The unqualified claim `C_A^min=1/λ_⊥` is false in general: exact counterexample `L'=[[1,1],[1,1]]`, `T_c=diag(3,0)` has `λ_⊥=1` but `S_H(α)=α/(α−1)<0` for all `α∈(0,1)`, so it is infeasible for all finite `C_A,C_B`. The exact threshold is `C_A^*=1/α_*`, `α_*=sup{α∈(0,λ_⊥):S_H(α)>0}`; for `L=[[2,1],[1,2]]`, `T_c=diag(3,0)`, `S_H(α)=2−1/(2−α)`, `α_*=3/2`, `C_A^*=2/3>1/2`, and `C_B^min=t/S_H(α)` takes `6,3,9/4` at `C_A=3/4,1,2` (nonincreasing on feasible interval). Tower criterion: uniform positive `α_*` (equivalently uniform finite `C_A`) and `Σ_j log⁺C_B,j^min<∞`.

---

## 6. Errata, adjudications, and lane control

- **Accepted erratum (C11-L4):** `(R1)&(R3)` reclassified as a sufficient split; equality is the single scalar `(M0) Δ₀+Δ_fb=0`; `(M≤)` unchanged. Exact affine and pinned compensation witnesses refute the old equivalence in their stated model classes. Actual Wilson `(M0)/(M≤)` remains `OPEN`.
- **Accepted erratum (C11-L8/H2):** exact threshold `C_A^*=1/α_*`, counterexample `L'=[[1,1],[1,1]]` to `C_A^min=1/λ_⊥`, frontier `C_B^min(C_A)` nonincreasing; earlier unqualified H2 boundary retired.
- **Chief ruling (C11-L1 constant currency):** canonical conditional rates are kernel polynomial-exponential at `δ₀` / pure exponential at every `δ<δ₀`, and torus every `κ<min(κ₀,δ₀/4)` with ceiling sharp; old fixed `κ_V=min(κ₀/2,3δ₀/16)` and stale `min(κ₀/2,δ₀/16)` retired as “sharp” (valid fallbacks only). At equal rate `δ₀/2`, old polynomial-free `C₅_old` has the smaller constant; the improvement is the rate ceiling, not equal-rate pointwise domination.
- **Accepted determinant-tail adjudication (C11-L6):** right-trivialized `(−6155/12288, 361/2048)` is the stated object; ordinary-coordinate `(−4015/9216, 625/4608)` is a different object; exact two-plaquette ladder tail computed; cascade straddles on single and ladder coefficients; finite/local only, actual 4D pinned determinant `OPEN`.
- **Accepted reproducibility certification:** isolated rerun of 17 prior-wave campaign-layer targets (748 PASS/0 FAIL, deterministic, 47-file lockfile) + 55 fresh-code re-derivations PASS + 5/5 tamper detections; does not upgrade any mathematical label.
- **Inherited accepted errata:** CE-1 printed-data repair `R_G=(I−M)V∞=Σ2^{−n}a_ne_n` restoring `δ_j=Θ((log j)^{−α})`; scheme covariance `A'=A,B'=B,C'=C+Bc₀−Ac₁`; `(SI+)` alone does not imply history independence; `p₀=24` sharp at fixed rate; `N_b³` pointwise vs `N_b¹` row-sum; `M=20` supersedes `M=32` under row-sum.
- **Lane control and rejected work.** Accepted this wave: determinant-tail/ladder computation, residual-logic/compensation synthesis, consumer scope/constant-currency/H2 correction, isolated reproducibility manifest. The deputy ledger audit was still running at snapshot; no pending correction blocks the accepted rows. Rejected: seed restatements without a new theorem/counterexample/certified table/source-line lock, reruns without corruption control, finite/model/abstract-class results claiming actual-Wilson closure, duplicate `κ_V` or print-lock derivations, and any claim of unconditional actual-Wilson `(O4c)/(LOC2*)` without `(W),(H),(A),(TL),(B5′)`.

---

## 7. Reproducibility and limits

Run from the report directory: `python3 verdict_checks.py` → `verdict_checks.log`, **SUMMARY PASS=69 FAIL=0 TOTAL=69** (pure Python 3 stdlib, deterministic). Checks cover: certified `π,log 2,log 3,log 13,e,A_L,B_L,γ₂` enclosures and straddle; sharp rate constants `S₄` rationals, `C₅` grouping, exact `C₅_old`, `K_n` absorption, `C₅^{(2)}` certified bands, strict rate dominance symbolically/on grid/sample; Smith source-line locks (`sec03.tex:248-251,370,985`); corrected residual logic symbolic `Q(B_L)` checks, six-row truth table, affine compensation and `(R1)`-only overshoot; pinned parabola signs, vertex `−9805/73728`, discriminant, both certified root brackets in `(0,167/48)`; pinned `K/F/(I−F)⁻¹/ℓ=400/529` and straddle; determinant-tail discrepancy values and exact single/ladder cascade straddles; E-GATE constants/log bracket/separators; H2 `S_H` threshold/frontier/counterexample and 10-row contract scope; reproducibility manifest audit; and three corruption/negative controls (shifted `B_L` bracket trips straddle; dropping `e^{4ε}=2^{4m}` from `K_n` makes absorption fail; fake old rate `1/2` violates sharp domination). Finite sums and decimal illustrations are `NUMERICAL`; all deciding comparisons are exact rational/interval.

**Limits.** Everything established here is exact algebra/combinatorics, finite-local model computation, abstract-ℓ² Banach-tail obstruction, exact-arithmetic reproducibility audit, or a conditional implication from named unproved readings. No unconditional actual 4D SU(2) Wilson `(O4c)`, `(LOC2*)`, complex-`B` page-image print lock, `c₂∞=B_L`, history independence, `B_eff=B_L`/`≤B_L`, pinned 4D Balaban determinant, mass gap, existence or Clay-level result is claimed.

---

## 8. Open items and next-wave target

1. Line-by-line proof or sharp counterexample for `(W),(H),(A),(TL),(B5′)` actual Wilson; first failing lemma is `(A)` added-family extension absent from printed `(B5)` (`sec03.tex:248-251`), then `(W),(H),(TL)` readings.
2. Page-image/line lock of RG2 complex-`B` holomorphy / `(A1-C)`.
3. Actual `(SI+)`, actual `M₀,R_G`, and tail capacity contraction or weighted-Dini decay; `(SI+)` alone insufficient (CE-2).
4. Actual evaluation/bound of the single scalar `(M0) Δ₀+Δ_fb=0` or `(M≤) Δ₀+Δ_fb≤0`; pure-Wilson `(R1)` alone insufficient in the model class.
5. Exact 4D pinned Balaban Gaussian-determinant `B_eff` computation or obstruction; all current determinant values are finite/local model only.
6. Actual-Wilson 2D/3D/testbed separator theorems; current separators are model/testbed.
7. Actual-Wilson E-GATE, H2-GATE, uniform positive `α_*`, and summability of `log⁺C_B,j^min`.
8. Next wave should attack `(A)/(B5′)` source proof or obstruction, page-image print lock, and actual covariance/tail `(M0)/(M≤)` computation with certified covariance jet; reject any finite/model/conditional result promoted to actual 4D Wilson.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
