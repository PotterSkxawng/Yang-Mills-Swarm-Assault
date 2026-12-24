# report - E1 Computation/Certification, Campaign C22: nonabelian BP_loc, sharp finite-group defects, and layered holonomy-sector separators

**Slot:** report (E1) · **Campaign C22** · **Date:** 2026-12-23
**Artifacts:** `group_lib.py`, `census.py` → `census.log`/`census.json`, `layered.py` → `layered.log`/`layered.json`, `audit_constants.py` → `audit_constants.log`, `bp_loc_checks.py` → `bp_loc_checks.log` (22 PASS/0 FAIL), `verify_theorem.py` → `verify_theorem.log` (84 PASS/0 FAIL). All pure Python 3 stdlib, exact integer/rational arithmetic (Decimal precision 70-80).

---

## 0. Headline results

1. **Nonabelian `BP_loc` completion (`PROVED`, within the constrained pure-link flat-refinement class).**
   For every finite group `G` (nonabelian included), every `n0>=2`, even `L0>=2n0+4`, `b=2^k`, the flat-constraint Haar-refinement measure `μ_G` of earlier working reports satisfies `BP_loc(n_k,1)` with `ε=(n0/L0)^4`. We close the nonabelian gauge-trivialization proof step that report had downgraded to `PROOF SKETCH WITH GAPS`: we give the exact nonabelian coarse-gauge lift lemma `c_b(h·U)=g·c_b(U)`, the disjoint-block-path factorization lemma, the contractible-support constancy lemma `F(V)=C`, and the `V_0` invariance/tower argument, plus exact finite certificates for S3 and Q8. Thus the reverse separator `(H2)_diag+BP_loc ⇏ E` is `PROVED` for every finite group `G`, with no remaining nonabelian gap.

2. **Sharp minimal finite-group defect theorem (`PROVED`).**
   For every finite group `G` with `|G|>=2`,
   `N_4(G):=|Hom(Z^4,G)| >= 8|G|`, with equality iff `G≅C_2`.
   For every **nonabelian** finite group `G`,
   `N_4(G) >= 21|G|`, with equality iff `G≅S_3`.
   Consequently the reverse-separator defect `D(G)=15 log(N_4(G)/|G|)` satisfies
   `D(G) >= 45 log 2 = 31.191623...` for all finite `|G|>=2`, and `D(G) >= 15 log 21 = 45.667837...` for all nonabelian `G`, both sharp. This strictly improves the report universal bound `15 log(5/2)=13.744361...` by a factor `3.32266` on the nonabelian class.

3. **Layered holonomy-sector theorem and exact phase boundary (`PROVED` + certified table).**
   Every conjugation-invariant union `S` of `G`-orbits of commuting 4-tuples defines a gauge-invariant layered flat Haar-refinement law `μ_{G,S}` with exact defect
   `D(S)=15 log(M_S/|G|)`, `M_S = Σ_{O⊂S}|O| =` number of commuting 4-tuples in `S`.
   Every such law satisfies `(H2)` with `(C_A,C_B,Γ)=(1,1,1)` and `BP_loc(n_k,1)` with `ε=(n0/L0)^4`; full `BP` and coarse `(H1)` fail whenever `S` contains at least two gauge orbits; and `E` holds iff `M_S/|G| <= exp(2/2055)`. For `|G|<=1027` this is the exact integer dichotomy `M_S<=|G|` (E holds) vs `M_S>=|G|+1` (E fails). Exact orbit-size subset-sum enumeration over 22 groups of orders 6-120 (including all nonabelian finite subgroups of SU(2): `Q_8, 2T, 2O, 2I`, products, and `S_3≀C_2`) gives for every group `M_hold=|G|` (D=0) and `M_fail=|G|+1` (D>D*=2/137), with 3-10 orbits needed to first fail. This is an exact nonabelian layered separator family with tunable holonomy-sector multiplicity.

4. **Independent constant audit and one erratum (`PROVED` arithmetic).**
   All report threshold roots, the `M=1..1000,∞` table, `η*=exp(1/2055)-1=4.867364226148e-4`, `Γ_∞(11/2)=181.826416658128110359940237875`, `varpi_exact=2.7498754536867165876e-3`, the factor `329.292865...`, and literal FT-W witnesses A-D (`D=7.49393045990, 28.2232462192, 10.3598167615, 29.9483082281`) reproduce to every quoted digit. One minor erratum: the report §3.1 log-series for `Γ_∞(a)` omits the `r=0` factor `log(1+a)`; the correct formula is `log Γ_∞(a)=log(1+a)+Σ_{r>=1}(-1)^{r+1}a^r/[r(2^r-1)]` (`a<2`). At `a=1` the printed sum is `0.8688766527` vs true `1.5620238332` (difference `log 2`); the numerical `Γ_∞` computations used the direct product and are unaffected.

5. **Actual 4D SU(2) Wilson status unchanged (`OPEN`).** All new theorems live in the constrained pure-link class (singular flat-coarse constraint) or are finite-group algebra. Actual Wilson `E`, `(H2)_diag`, `BP_loc`, repaired `FT-W*`, `SC-W*`, and the Clay problem remain `OPEN`.

---

## 1. Nonabelian `BP_loc`: completed proof

### 1.1 Setup (quoted from earlier working reports)

Let `G` be finite, `|G|` its order, identity `e`; coarse torus `Λ_{L0}` (4D, `L0>=2n0+4` even, `n0>=2`, `V=L0^4`), block factor `b=2^k`, fine torus `Λ_{bL0}` (`L_f=bL0`, `n_k=bn0`). Let `c_b:G^{E_f}→G^{E_c}` be the straight-path block map: for each coarse edge, `c_b(U)_e` is the ordered product of the `b` fine links along a length-`b` straight path starting at the coarse base vertex; distinct coarse-edge paths are **disjoint** and cover only the block-grid links. Let `ℱ={V∈G^{E_c}: V|_p=e for all coarse plaquettes}` and
`dμ_G(U)=1{c_b(U)∈ℱ} dHaar(U)/Z_0`.
Let `Z(U)=[h(c_b(U))]∈Hom(Z^4,G)/G` be the conjugacy class of the four coarse holonomies based at a point (gauge-invariant global label).

### 1.2 Lemma 1 (disjoint-block-path factorization; `PROVED`)

Fix `V∈ℱ`. Under `Haar` conditioned on `c_b(U)=V`, the fine links on each coarse-edge path are independent, uniform over the `|G|` tuples `(u_1,...,u_b)` with `u_1...u_b=V_e`, and all fine links not on block paths are i.i.d. Haar independent of `V`. Consequently, for a set `E_f` of coarse edges, the conditional expectation `E_Haar[f|c_b=V]` of any function `f` depending only on fine links lying on paths in `E_f` plus off-path links depends on `V` only through the values `(V_e)_{e∈E_f}`. ∎

### 1.3 Lemma 2 (nonabelian coarse-gauge lift; `PROVED`)

Let `g:V(Λ_{L0})→G` be any coarse vertex gauge transformation, acting on coarse links by `(g·V)_e=g(x)V_e g(y)^{-1}`. Define `h` on fine vertices by: `h(bx)=g(x)` at coarse vertices; at an interior fine vertex of the straight path from coarse `x` in direction `μ`, set `h(v)` to any fixed value (e.g. `g(x)`); at fine vertices on no coarse path set `h(v)=e`. Then `h` is a fine gauge transformation and
`c_b(h·U)=g·c_b(U)` for every fine configuration `U`.
*Proof.* Along one coarse-edge path `v_0=bx,v_1,...,v_b=b(x+e_μ)`, the product telescopes nonabelianly:
`∏_{i=0}^{b-1} (h(v_i) U_{v_i} h(v_{i+1})^{-1}) = h(v_0)(∏U_{v_i})h(v_b)^{-1} = g(x) c_b(U)_e g(y)^{-1}`.
Interior vertices of distinct straight paths are disjoint (a fine vertex lies on a path only if all but at most one coordinate are multiples of `b`, and then the non-multiple coordinate selects a unique path). ∎
*Exact certificate:* `bp_loc_checks.py` verifies this identity exhaustively on the 2D torus `L0=2,b=2` for all `1296` coarse `S_3`-gauges and all `4096` coarse `Q_8`-gauges.

### 1.4 Lemma 3 (contractible-support constancy; `PROVED`)

Let `f` be a gauge-invariant function supported on fine links in a fine box whose coarse-edge support `E_f={e: path(e) meets supp f}` is contained in a contractible coarse box (in particular any fine cube of side `n_k=bn0`, whose `E_f` lies in a coarse box of side `≤n0+2<L0` since `L0>=2n0+4`). Then there is a constant `C` with
`F_f(V):=E_Haar[f|c_b(U)=V]=C` for every `V∈ℱ`.
*Proof.* Pick any `V∈ℱ`. The restriction of the flat connection `V` to the contractible subgraph `E_f` is pure gauge: choose a spanning tree and define coarse vertex gauges `g` recursively so that `(g·V)_e=e` on all edges of a spanning tree; flatness around all cycles makes `(g·V)_e=e` on every `e∈E_f`. Extend `g` arbitrarily (e.g. identity) outside the spanning tree vertices. Lift to fine `h` by Lemma 2; gauge invariance of `f` and `Haar` invariance give `F_f(V)=F_f(g·V)`. Now `(g·V)_e=e` on `E_f`, so by Lemma 1 `F_f(g·V)=F_f(V^triv|E_f)=:C`, where `C` is the value for the trivial coarse connection (which lies in `ℱ`). This `C` is independent of `V`. ∎
*Exact certificate:* for `S_3` and `Q_8`, the conditional expectation of the gauge-invariant fine-plaquette character at a coarse corner is computed in exact `Fraction` arithmetic over all `|G|^2` pairs `(V_1,V_2)`: it is the single constant `1` for `S_3` and `0` for `Q_8` (all 36 resp. 64 pairs). Control: the gauge-noninvariant local function `1{u_1u_2=e}=1{V_1=e}` takes both values, showing gauge invariance is essential.

### 1.5 Theorem 1 (`PROVED` on quoted v7 Thm 110)

For every finite group `G`, the measure `μ_G` satisfies `BP_loc(n_k,1)` with `ε=(n_k/L_f)^4=(n0/L0)^4` (for `n0=2,L0=8`: `ε=1/256`).

*Proof.* Let `V_0={g∈L²(μ_G): E[g|Z]=0}`.
(a) `Z` is measurable from the fine links outside every fine cube of side `n_k=bn0` (report §2.5: a cube touches path base indices within `n0+1` consecutive values per coordinate; `L0>=2n0+4` leaves a coarse basepoint outside all forbidden windows, whose four noncontractible coarse loops use only outside paths). Hence for `g∈V_0`, `P_xg=E[g|outside V_x]` satisfies `E[P_xg|Z]=E[g|Z]=0`, so `P_x` and `K` preserve `V_0`.
(b) Every zero-mean local gauge-invariant `f` supported in a contractible fine box lies in `V_0`: by Lemma 3, `F_f(V)=C` for all `V∈ℱ`, hence `E_μ[f|Z]=E[F_f(V)|Z]=C`; averaging gives `C=μ_G(f)=0`, so `E[f|Z]=0`.
(c) For `g∈V_0`, `F_g(V)=E_μ[g|c_b=V]` is gauge-invariant (by gauge invariance of `g` and of `μ_G` and Lemma 2), hence a function of the holonomy class `Z(V)`. The tower property gives `F_g=E[F_g|Z]=E[g|Z]=0` `μ_G`-a.e.
(d) Applying the quoted exact split inequality `S(n_k,n0;1,1)` (v7 Thm 110, valid for compact `G`; `(H2)` constants `(1,1)`) to `g∈V_0`:
`E'_{n_k}(g) >= μ_G(Var(g|c_b)) + E^c_{n0}(F_g) = ||g||_2^2`,
because `F_g=0` and `μ_G(Var(g|c_b))=||g||_2^2`. Since `E'_{n_k}(g)=(L_f/n_k)^4 ⟨g,(I−K)g⟩`, we get `⟨g,(I−K)g⟩ >= (n_k/L_f)^4||g||_2^2` for all `g∈V_0`. Spectral decomposition of the self-adjoint contraction `K` yields `||K^t g||_2 <= (1−ε)^t||g||_2` for all `t>=0`, `g∈V_0∩L²_0`, with `ε=(n_k/L_f)^4=(n0/L0)^4`. Every zero-mean local `f` is in `V_0`, proving `BP_loc(n_k,1)`. ∎

**Resolution of report status:** report §4.1 and §7(2) called the nonabelian extension `PROOF SKETCH WITH GAPS`; report §2.5 already had the proof for all finite `G`. Our Lemmas 1-3 fill and audit every nonabelian step; the only quoted external input is v7 Thm 110, already used in report Lemma C. Hence `BP_loc` for finite nonabelian `G` is `PROVED` in the constrained pure-link class.

---

## 2. Sharp minimal finite-group defect theorem

### 2.1 Definitions and class-sum identity

For finite `H`, let `N_d(H)=|Hom(Z^d,H)|` = number of ordered commuting `d`-tuples, `k(H)` = number of conjugacy classes, and `κ(H):=N_3(H)/|H|`.

**Lemma A (`PROVED`).** `N_4(G)=Σ_{g∈G}N_3(C_G(g))` and
`N_4(G)/|G| = Σ_{[g]} κ(C_G(g))` (sum over conjugacy classes `[g]` of `G`).
*Proof.* Split a commuting 4-tuple by its first entry `g`; the remaining three entries are a commuting triple in `C_G(g)`. Average using `|[g]|=|G|/|C_G(g)|`. ∎
Also `κ(H)=Σ_{[h]⊂H} k(C_H(h))` (split commuting triples by one coordinate), and for abelian `H` of order `m`, `κ(H)=m^2`.

**Lemma B (`PROVED`).** If `H` is nonabelian then `κ(H)>=8`, with equality iff `H≅S_3`.
*Proof.* If `k(H)>=4`, each nontrivial centralizer has `k>=2`, so `κ(H)>=k(H)+2(k(H)-1)=3k(H)-2>=10`. If `k(H)=3`, write the two noncentral class sizes as `|H|/c_1,|H|/c_2` (`c_i>=2`); from `1/c_1+1/c_2=1−1/|H|` one gets `min(c_1,c_2)=2`, then `c_2=2|H|/(|H|−2)`, forcing `|H|=6` (no nonabelian order 4/5; for `|H|>=7`, `c_2<2`), so `H≅S_3` and `κ(S_3)=k(S_3)+k(C_2)+k(C_3)=3+2+3=8`. ∎

### 2.2 Theorem 2 (`PROVED`, sharp)

1. For every finite group with `|G|>=2`: `N_4(G)>=8|G|`, with equality iff `G≅C_2`.
2. For every nonabelian finite group: `N_4(G)>=21|G|`, with equality iff `G≅S_3`.

*Proof.* (1) Abelian: `N_4=|G|^4`, so `N_4/|G|=|G|^3>=8`, equality iff `|G|=2`. Nonabelian follows from (2).
(2) Use Lemma A and `κ(H)>=4` for every nontrivial `H` (`=4` iff `H≅C_2`; nontrivial abelian of order `>=3` has `κ>=9`, nonabelian has `κ>=8` by Lemma B).
*Case Z(G)≠{e}.* Let `z=|Z(G)|>=2`. There are `z` central singleton classes, each contributing `κ(G)>=8`, and `k−z>=1` noncentral classes each contributing `>=4` (their centralizers are proper nontrivial). If `k=3,z=2`, then `k(G)=3` would force `G≅S_3` by the proof of Lemma B, contradicting nontrivial center. Hence either `z>=3` or `k−z>=2`: total `>=24` (for `z=2,k−z>=2`: `16+8=24`; `z>=3,k−z>=1`: `24+4=28`).
*Case Z(G)={e}.* The identity class contributes `κ(G)>=8`. If `k=3`, the proof of Lemma B gives `G≅S_3`, and the exact sum is `κ(S_3)+κ(C_2)+κ(C_3)=8+4+9=21`. If `k>=4`, there are `k−1>=3` noncentral classes. A class with centralizer `C_2` has size `|G|/2`; two such classes plus the identity would exceed `|G|`, so at most one noncentral class has contribution `4`. All other noncentral classes have contribution `>=8`. Total `>=8+4+8(k−2)>=28` for `k>=4`. Hence `N_4/|G|>=21`, equality only `S_3`. ∎

**Corollary (`PROVED`).** `D(G)=15 log(N_4(G)/|G|) >= 45 log 2 = 31.1916231251975389...` for all finite `|G|>=2` (equality `C_2`), and `D(G)>=15 log 21 = 45.6678365658513449...` for all nonabelian finite `G` (equality `S_3`). Since `D*=2/137=0.01459854...`, every finite-group flat separator fails `E` by a factor `>=3128.25` (nonabelian) resp. `>=2136.6` over threshold. This sharpens report's proved `N_4>=4|G|−3` bound (`D>=15log(5/2)=13.7443609781...`) by `3.32265986` in D.

### 2.3 Exact certified census (`census.log`, `census.json`; 84-check `verify_theorem.log`)

40 nonabelian groups and 9 abelian controls were constructed independently (permutation, dihedral, dicyclic, matrix `SL(2,3)`, `GL(2,3)`, `SL(2,5)`, exact `Q(√2)` quaternion model of `2O`, Frobenius, Heisenberg, extraspecial, products, wreath product), group axioms and associativity checked, and `N_2,N_3,N_4` enumerated exactly. Selected rows:

| G | order | Z | k | N2 | N3 | N4 | N4/|G| | D4 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| C2 | 2 | 2 | 2 | 4 | 8 | 16 | 8 | 31.191623 |
| S3 | 6 | 1 | 3 | 18 | 48 | 126 | 21 | 45.667837 |
| D4 / Q8 | 8 | 2 | 5 | 40 | 176 | 736 | 92 | 67.826829 |
| A4 | 12 | 1 | 4 | 48 | 168 | 576 | 48 | 58.068015 |
| S4 | 24 | 1 | 5 | 120 | 504 | 2016 | 84 | 66.462252 |
| SL(2,3)=2T | 24 | 2 | 7 | 168 | 1008 | 5856 | 244 | 82.457523 |
| 2O | 48 | 2 | 8 | 384 | 2688 | 18816 | 392 | 89.568928 |
| SL(2,5)=2I | 120 | 2 | 9 | 1080 | 8880 | 76320 | 636 | 96.827978 |
| Heis3 | 27 | 3 | 11 | 297 | 2835 | 26001 | 963 | 103.050801 |
| S3×S3 | 36 | 1 | 9 | 324 | 2304 | 15876 | 441 | 91.335673 |
| S3≀C2 | 72 | 2 | 9 | 648 | 4320 | 27216 | 378 | 89.023413 |

All 40 nonabelian rows satisfy `N_4>=21|G|`; equality occurs exactly at `S3` (and its alias `D3`). All rows satisfy `N_4>=8|G|`; equality exactly at `C2`. Extensions of report's SU(2)-subgroup table: `Q_8: N_4=736 (D=67.826829)`, `2T: 5856 (82.457523)`, `2O: 18816 (89.568928)`, `2I: 76320 (96.827978)`; dicyclic `Dic_n` for `n=2..8` gives `N_4=736,2016,5056,11200,22176,40096,67456` and `D=67.8268,76.8595,86.3361,94.9191,102.431,109.002,114.802`.

---

## 3. Layered holonomy-sector theorem (nonabelian layered systems)

### 3.1 Theorem 3 (`PROVED` in constrained pure-link class)

Let `G` be any finite group, `L0>=2n0+4` even, `b=2^k`, and let `ℋ=Hom(Z^4,G)` be the set of commuting 4-tuples with `G` acting by simultaneous conjugation. Let `S⊂ℋ` be a nonempty conjugation-invariant subset (union of `G`-orbits), and let `M_S=|S|`. Let `ρ_S` be uniform on flat coarse connections whose holonomy tuple lies in `S`, and let `μ_{G,S}` be its straight-path Haar refinement along `c_b`. Then:

1. `|Flat_S(L0)|=|G|^{V-1}M_S`, and the exact flat defect is
   `D(S)=16 log Z(S)−log Z(2S)=15 log(M_S/|G|)`.
2. `μ_{G,S}` satisfies `(H2)` exactly at every dyadic step with `(C_A,C_B,Γ)=(1,1,1)`.
3. `μ_{G,S}` satisfies `BP_loc(n_k,1)` with `ε=(n0/L0)^4`.
4. If `S` contains at least two `G`-orbits, full `BP` and coarse `(H1)` fail for every `ϖ>0`.
5. `E` holds iff `M_S/|G| <= exp(2/2055)`; for `|G|<=1027` this is exactly `M_S<=|G|`.
6. A multi-layer dyadic tower with independently chosen layers `S_1,...,S_k` (gauge-invariant unions of holonomy orbits at each level) satisfies `(H2)` exactly `(1,1,1)` at every step and top-level `BP_loc(n_k,1)` with `ε=(n0/L0)^4`; its top-level defect is `15 log(M_{S_k}/|G|)`.

*Proof.* (1) Each gauge orbit of a holonomy tuple with centralizer `C_i` contributes `|G|^V/|C_i|` flat connections; since `[G:C_i]` is the size of its tuple orbit in `ℋ`, summing gives `|G|^V Σ_i 1/|C_i|=|G|^{V-1}Σ_i[G:C_i]=|G|^{V-1}M_S`. Dividing by `|G|^{4V}` gives `Z_S(S)=M_S|G|^{-3V-1}`; for the doubled torus `V'=16V`, `Z_S(2S)=M_S|G|^{-48V-1}`; subtract. (2) Haar refinement composition + quoted v7 Thm 110 `S(n_j,n_{j-1};1,1)` for compact `G`. (3) Repeat Theorem 1: Lemma 3 constancy holds for every flat `V` hence for `V∈S`; `Z`-measurability and `V_0` argument only use that `ρ_S` is gauge-invariant; step (c) gives `F_g` gauge-invariant on `S` and vanishes on support. (4) A gauge-invariant function of the holonomy class separating two orbits in `S` is nonconstant, measurable from outside every fine cube, and `P_x f=f`, so `E_{n_k}(f)=0`; same on coarse law for `(H1)`. (5) Identified from (1) and earlier working reports flat-class `E` criterion `D<=2/137`; the integer statement uses `|G|(e^{2/2055}−1)<1` for `|G|<=1027`. (6) Immediate from (2),(3) since the quoted split inequality is independent of the coarse law, and the top-level defect formula depends only on `S_k`. ∎

### 3.2 Exact orbit-size census and phase boundary (`layered.log`, `layered.json`)

For each group the 4-tuple conjugacy orbits were enumerated exactly; `M_S` is the subset sum of orbit sizes. Exact subset-sum DP gives maximal E-holding `M_hold` and minimal E-failing `M_fail`:

| group | \|G\| | #orbits | M=N4 | size-1 orbits | M_hold | M_fail | min orbits to fail |
|---|---:|---:|---:|---:|---:|---:|---:|
| S3 | 6 | 56 | 126 | 1 | 6 | 7 | 3 |
| D4, Q8 | 8 | 376 | 736 | 16 | 8 | 9 | 5 |
| A4 | 12 | 166 | 576 | 1 | 12 | 13 | 4 |
| D5 | 10 | 328 | 700 | 1 | 10 | 11 | 3 |
| D6, Dic3, S3×C2 | 12 | 896 | 2016 | 16 | 12 | 13 | 5 |
| D7 | 14 | 1216 | 2506 | 1 | 14 | 15 | 3 |
| D8, Dic4 | 16 | 2296 | 5056 | 16 | 16 | 17 | 5 |
| F5_4 | 20 | 412 | 1900 | 1 | 20 | 21 | 5 |
| F7_3 | 21 | 881 | 2961 | 1 | 21 | 22 | 4 |
| S4, 2T | 24 | 331 / 1416 | 2016 / 5856 | 1 / 16 | 24 | 25 | 4 / 5 |
| Heis3 | 27 | 8721 | 26001 | 81 | 27 | 28 | 10 |
| ES32 | 32 | 14416 | 54016 | 16 | 32 | 33 | 9 |
| S3×S3 | 36 | 3136 | 15876 | 1 | 36 | 37 | 5 |
| 2O | 48 | 2816 | 18816 | 16 | 48 | 49 | 5 |
| A5 | 60 | 438 | 5820 | 1 | 60 | 61 | 4 |
| S3≀C2 | 72 | 2436 | 27216 | 1 | 72 | 73 | 5 |
| 2I | 120 | 5768 | 76320 | 16 | 120 | 121 | 5 |

In every row `M_hold=|G|` gives `D=0` and `M_fail=|G|+1` gives `D=15 log(1+1/|G|)>2/137` (verified in exact Decimal; `D_hold<=D*<D_fail` asserted in `layered.py`). Thus each group admits a maximal E-passing layered law with multiple holonomy orbits (so `(H1)`/full `BP` fail, while `(H2)` exact and `BP_loc` hold, and `D=0`), and adding holonomy sectors to `M=|G|+1` crosses the exact E threshold. Single-orbit layers `S=O` have `M_S<=|G|` (`D=−15 log|C_i|<=0`) and are the only layers with coarse `(H1)`. This makes holonomy-sector multiplicity - not abelianness - the exact control parameter; no layer with `>=2` orbits can satisfy `(H1)`, so `(H1)+(H2)+BP_loc ⇒ E` is not touched.

---

## 4. Constant audit and errata

- `D*=2/137=0.01459854014598540145985401459854...`; `D*/15=2/2055`; `η*=e^{1/2055}−1=0.000486736422614800602995819997902...`; `30 log(1+η*)−2/137=3.9e-79` (rounding).
- Per-torus thresholds `w=8,4,2,1`: `9.132425171e-4, 1.828157642e-3, 3.663036489e-3, 7.353207196e-3` - match report quoted digits.
- Uniform `x_unif(M)` roots of `15 g_M(x)=2/137` (M=1,2,4,7,8,16,64,1000) match report to all quoted digits (our 22-digit values in `audit_constants.log`; closed-form roots verified to `<=3.4e-78` residual).
- `Γ_∞(11/2)=∏_{r>=0}(1+5.5·2^{-r})=181.826416658128110359940237875...` (`J=320`, tail `<=5.15e-96`); `exp(11)=59874.141715197818...`; factor `329.292865226...`; `varpi_exact=1/(2Γ_∞)=0.0027498754536867165876...`; naive `0.5e^{-11}=8.350850395e-6`. All agree with report's reported precision.
- Literal FT-W witnesses A-D: independent Decimal recomputation gives `D_A=7.4939304599020976`, `D_B=28.223246219171099`, `D_C=10.359816761483249`, `D_D=29.948308228111023`; exact identity `b_B=g_7(7/e)` verified; repaired filter values `15 g_1(e^{-1/2})=9.523384...`, `30log(1+e^{-1/2})=14.222310...` reject witness A.
- **Erratum report (minor, report §3.1):** printed `log Γ_∞(a)=Σ_{r>=1}(-1)^{r+1}a^r/[r(2^r−1)]` (`a<2`) is missing the `r=0` factor `log(1+a)`. Correct:
  `log Γ_∞(a)=log(1+a)+Σ_{r>=1}(-1)^{r+1}a^r/[r(2^r−1)]` for `|a|<2`.
  At `a=1`: printed sum `0.8688766526585...`, true `1.5620238332185...`, difference `log2`. The direct numerical `Γ_∞(5.5)` product and downstream `varpi` values are unaffected because they used the product, not this series.
- report's `N_4>=4|G|−3` (hence `15log(5/2)`) is valid but superseded by Theorem 2 (`N_4>=8|G|`, nonabelian `>=21|G|`); no contradiction, strict improvement.

---

## 5. Red-team audit, consumer bridge, and status

- **Quantifier audit of Theorem 1:** cube complement measurability of `Z` requires `L0>=2n0+4` (used `n0+1<L0` and outside basepoint existence; checked arithmetically for `n0=2..7`). Contractibility of `E_f` requires coarse support side `<=n0+2<L0`; holds. Split inequality is quoted for compact groups; finite `G` included. No circular use of `(H1)`: the proof uses only `(H2)` constants `(1,1)` plus local gauge invariance, not coarse `BP`. `V_0` preserves under `P_x` because `Z` is outside-measurable; `F_g` gauge-invariant because `g` and `μ_G` are gauge-invariant and the nonabelian lift (Lemma 2) is exact. Finite checks catch any sign/ordering error in the lift and in the local plaquette constancy (all 36/64 products pairs, exact Fractions).
- **Consumer bridge to Walls I/II:** Reverse separator `(H2)_diag+BP_loc ⇏ E` is now unconditional in the constrained pure-link class for every finite group including nonabelian SU(2)-valued groups (`Q_8,2T,2O,2I`) with sharp minimal defect `D>=45log2` (all finite) and `D>=15log21` (nonabelian). Layered Theorem 3 gives an exact tunable family with `(H2)` exact `(1,1,1)`, `BP_loc(n_k,1)`, `D(S)=15log(M_S/|G|)`, and exact threshold `M_S=|G|` vs `|G|+1`. It does **not** refute `(H1)+(H2)+BP_loc ⇒ E` (multi-orbit layers fail `(H1)`; single-orbit layers hold `(H1)` and have `D<=0`), and does not touch actual Wilson. Repaired `FT-W*` and `SC-W*` hypotheses (report) remain `OPEN` for actual Wilson; their audited constants are correct (minor Γ series erratum above). Self-adjoint split algebra and `H2` still quoted from v7 Thm 110.
- **Exact labels:** Proved theorems: Theorem 1 (nonabelian `BP_loc`, conditional only on quoted v7 Thm 110 split inequality), Theorem 2 (sharp minimal defect), Theorem 3 (layered holonomy-sector exact defect/criterion), Lemmas A-B; exact finite enumeration/audit (`NUMERICAL` no-exact rational certificates). Counterexample/separation: all flat-refinement/layered laws are `COUNTEREXAMPLE` in the constrained pure-link class only. Actual 4D SU(2) Wilson mass-gap route `E`/FVC, mass-gap routeI `(H2)_diag`/`BP_loc`, repaired `FT-W*`, `SC-W*`, and Clay mass gap: `OPEN`. External credits: report, earlier working reports framework and constants treated as data; v7 Thm 110 quoted as in those reports. No external unlicensed material used or copied.

---

## 6. Files and reproducibility

- `group_lib.py` - exact group multiplication tables (permutation/dihedral/dicyclic/matrix/quaternion/Frobenius/Heisenberg/extraspecial/wreath), centralizer/commuting-tuple stats, exact commuting-4-tuple orbit enumeration.
- `census.py` → `census.log`, `census.json` - 49-group exact census (9 abelian controls + 40 nonabelian), `N_2,N_3,N_4`, defects; checks all group axioms and identities.
- `layered.py` → `layered.log`, `layered.json` - exact orbit-size subsets and `M_hold/M_fail` for 22 nonabelian/layered groups; asserts exact threshold inequalities.
- `audit_constants.py` → `audit_constants.log` - 70-80 digit audit of thresholds, roots, `Γ_∞`, FT-W witnesses, new bounds, SU(2) subgroup table; flags Γ-series erratum.
- `bp_loc_checks.py` → `bp_loc_checks.log` - 22 PASS/0 FAIL: exhaustive lift lemma for S3/Q8, exact local plaquette expectation independence across all product pairs, gauge-noninvariant control, exponent/contractibility arithmetic.
- `verify_theorem.py` → `verify_theorem.log` - 84 PASS/0 FAIL: rechecks census inequalities, equality classifications, layered thresholds and erratum from saved JSON.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
