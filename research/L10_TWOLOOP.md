# L10_TWOLOOP - Balaban L10: the missing two-loop coupling-flow computation

**Working dir / outputs:** `[internal archive]`

**Labels (strict):** `QUOTE` = verbatim from a cited target with locator; `PROVED` = algebra/arithmetic proved here; `PROVED-CONDITIONAL` = proved from explicitly named hypotheses; `PROOF SKETCH WITH GAPS` = plausible route with named unproved steps; `NUMERICAL` = validated rational-enclosure number (not gauge-theory evidence); `CONJECTURE` = unproved target.

---

## 0. Bottom line

1. **Fixed setting used throughout.** `G=SU(2)`, fundamental representation, periodic 4-torus, Wilson action `S_W(U)=Σ_p(1-½ Re Tr U_p)`, effective action `S_k=u_k S_W+R_k`, Smith/Balaban inverse coupling `u_k=g_k^{-2}=β_W` (`β_W=4/g^2` for SU(2)), recursion `u_{k+1}=u_k−β^B_{k+1}` (Smith `sec03.tex:105-119`). Block factor pinned to **`L=3`** (odd; the general formula uses `t=log L`; Smith's standing assumption is odd `L≥13`, and the `L=13` numbers are tabulated).
2. **Universal two-loop coefficient (`PROVED` algebra; classical input).** With continuum coupling in `S=(1/(4g²))∫F^aF^a`,
   `β0=11N/(48π²)`, `β1=17N²/(384π⁴)`; for SU(2): `β0=11/(24π²)`, `β1=17/(96π⁴)`.
   In the inverse coupling `u=β_W`: `du/dlog(1/a)=c_G+c_*/u+O(u^{-2})` with
   **`c_G=8β0=11/(3π²)`**, **`c_*=32β1=17/(3π⁴)`** for SU(2).
3. **One-step coefficient (`PROVED` finite-step algebra + universal input).** For `t=log L`,
   `u' = u − c_G t − c_* t/u − 128(β2 t + β0β1 t²)/u² + O(u^{-3})`,
   so at `L=3`: `c_G log L = 0.408146557323525…` and **`c_* log L = 32β1 log L = 17/(3π⁴) log L = 0.0639105608080548…`**. In `g`: `g'=g+β0 t g³+[(3/2)β0²t²+β1t]g⁵+O(g⁷)`: the `g⁵` coefficient is **not** just `β1t`; the finite-step cross term `(3/2)β0²t²` is mandatory. In `x=u/4`: `x'=x−A−B/x+…`, `A=2β0t=0.102036639330881…`, `B=2β1t=0.003994410050503…` (exactly the values in `RG_LEMMA_SPEC` §1.2).
4. **Scheme structure (`PROVED` invariance).** Under static analytic redefinitions `x=y+c0+c1/y+…`, the coefficients `A` and `B` (equivalently `c_G t`, `c_* t`) are invariant; the `u^{-2}` coefficient contains the scheme-dependent three-loop `β2`, the finite-step `β0β1t²` cross term, and lattice artifacts/irrelevant-operator feedback - it is **not** fixed by universality.
5. **What L10 actually misses.** The literal "second-order flow" needs two logically distinct things: (i) the actual coefficient extraction `c_* t` (a finite **computation**, bounded, universal once the coordinate section is pinned) and (ii) a uniform **analytic estimate** subtracting that term and bounding the remainder at `o(u^{-1})` (e.g. `O(u^{-2}(1+log u)^M)`), uniform in step, depth, torus, history, including cluster tails/localisation/large fields. Balaban's published record has neither; the hard core is (ii), not (i). The *containment* obligation for L6-L9 needs (ii)-type uniform control or even the weaker one-loop-plus-log remainder bound; it does not need the coefficient (i).
6. **Smith check.** Smith Prop. 4.15 (`sec03.tex:1161-1226`) proves only `|β^B−b_k|≤C1 g²(1+log(1/g))^{20}`, i.e. in `u` variables `O(u^{-1}log^{20}u)`. This is the **same order** as the true two-loop term `c_*g²`, so it neither extracts nor excludes it. Smith Thm 4.24 (`sec03.tex:2465-2482`) computes only the one-loop sum `|B_n−c_G nlogL|≤E`; his `c_G=11NρCA/(24π²Tρ)` equals our `c_G` for SU(2), and contains no `β1`. Smith's exact shooting proves containment without differentiating the flow; it is not a two-loop coefficient computation.
7. **v4 check.** v4 uses `β_W=4/g²`, `b0=11/(24π²)`, `b1=17/(96π⁴)`, `c1=8b0=11/(3π²)`, `γ2=b1/(2b0²)=51/121`, and the two-loop scale function `ℓ_{γ,β1}(β)=β/c1−γ log(1+β/β1)` as a **reference map** (Def. 22-23, Lemma 114, `β_N=c1 log N+c1γ2 log log N+O(1)`). Our `c_G=c1` and `c_*/c_G=4β1/β0=c1γ2` reproduce this algebra exactly. v4 does **not** derive the per-step two-loop map from the Wilson RG and explicitly leaves the crossover/endpoint condition open; it neither supplies L10 nor substitutes for Balaban's missing calculation.
8. **Bounded next lemma.** The sharp bounded next statement is a **one-step second-order increment lemma** in the existing Smith/Balaban normed setting: subtract `c_G t+c_* t/u` and prove the remainder is `O(u^{-2}(1+log u)^M)` uniformly. Its coefficient half is a feasible bounded perturbative computation in a pinned scheme; its remainder half is the genuine analytic estimate and remains `OPEN`. A containment-only corollary then follows by the elementary discrete comparison already proved in `RG_LEMMA_SPEC` §4.

---

## 1. Fixed normalization, block factor, and dictionary

### 1.1 Pinned setting

- `G=SU(2)`, fundamental `ρ`, `Nρ=2`, `\sThreetr=½Tr`, `C_A=2`, `Tρ=½`.
- Wilson action `S_W(U)=Σ_p W_p(U)`, `W_p=1−\sThreetr U_p=1−½ReTr U_p`.
- Effective action at step `k`: `S_k=u_k S_W+R_k` with `u_k=g_k^{-2}`. In Smith's notation `ρ_k=e^{A_k}`, `A_k=−u_k\sA(U_k)+E_k`, so `−A_k=u_k S_W−E_k` is the action; `u_0=β` (bare Wilson inverse coupling).
- Coupling recursion (`QUOTE`, Smith `sec03.tex:105-119`, citing Balaban RG I `(0.18),(0.20),(2.15)`):
  `u_{k+1}=u_k−β^B_{k+1}(g_0,…,g_k)`, `u_k:=g_k^{-2}`.
  The increment `β^B_{k+1}` is the coefficient of `S_W` in the marginal part of the step-`(k+1)` contribution.
- Step `k` lives on spacing `L^k a_N` (`a_N=L^{-N}`); increasing `k` moves toward the IR and toward larger `L`. We pin **`L=3`**; all formulas are written with `t=log L`. Smith's standing assumption is `L` odd `≥13`.

### 1.2 Normalization dictionary (critical - several 2026 files use different `g`)

| Variable | Definition | Action normalization | Relation (SU(2)) |
|---|---|---|---|
| `u` (this file, Smith, v4 `β_W`) | `u=g^{-2}=β_W` | `u S_W` | `u=4x` |
| `x` (`RG_LEMMA_SPEC`, crossover `g_0`) | `x=1/g_0²` | `4x S_W` | `x=u/4` |
| continuum `g` | `β_W=4/g²` (SU(2)); `2N/g²` (SU(N)) | `(1/(4g²))∫F^aF^a` | `g²=4/u` |

`QUOTE` (Smith `sec03.tex:40-50, 67-72`): `c_G=11Nρ C_A/(24π²Tρ)`, `\sA(U)=Σ_p W_p`, `w(U)=e^{-β\sA(U)}`, `β=g_0^{-2}`. For SU(2) fundamental this gives `c_G=11·2·2/(24π²·½)=11/(3π²)`.
`NUMERICAL` check: `c_G=0.371511006688571829 ± 5.7×10^{-59}` (`l10_twoloop_output.txt`).

Smith's `g_k` is the coupling in `g_k^{-2}S_W`, so `g_k²=1/u_k`. The bound `|β^B−b_j|≤C_1 g_j²(1+log(1/g_j))^{20}` is therefore `O(u_j^{-1}(1+½log u_j)^{20})` in `u` variables.

---

## 2. Universal two-loop β-function and one-step coefficients

### 2.1 Continuum coefficient (`PROVED` arithmetic; standard classical input)

With `S=(1/(4g²))∫d⁴x F^a_{μν}F^a_{μν}` and `μ dg/dμ=β(g)=−β0 g³−β1 g⁵−…`, pure Yang-Mills:
```
β0 = (11/3) C_A/(16π²) = 11N/(48π²),
β1 = (34/3) C_A²/(16π²)² = 17N²/(384π⁴).
```
This is the standard universal two-loop result (mass-independent scheme; no matter fields). We did not redo the Feynman-diagram derivation; we verified the group-theory algebra and all normalization conversions exactly.

`NUMERICAL` validated rational enclosures (from Machin π and atanh-series log; pure Python `Fraction`):

| group | `β0` | `β1` |
|---|---|---|
| SU(2) | `0.0464388758360714786 ± 7.1e-60` | `0.00181793435760035102 ± 5.6e-61` |
| SU(3) | `0.0696583137541072179 ± 1.1e-59` | `0.00409035230460078980 ± 1.3e-60` |

At `u=β_W=4/g²` (SU(2)): `du/dlog(1/a)=c_G+c_*/u+O(u^{-2})` with
```
c_G = 8β0  = 11/(3π²),      c_* = 32β1 = 17/(3π⁴).
```
At general `u=β_W=2N/g²`: `c_G=4Nβ0=11N²/(12π²)`, `c_*=8N²β1=17N⁴/(48π⁴)`.

### 2.2 Finite-step map (`PROVED` exact polynomial identities, `l10_twoloop.py`)

Let `s=log(1/a)` increase toward the UV and `t=log L>0` be one coarse-graining step. Solving
`dg/ds=β0g³+β1g⁵+β2g⁷+…` to order `g⁷` gives, with `G` the initial coupling:
```
g' = G + β0 t G³ + [(3/2)β0²t² + β1 t] G⁵
      + [(5/2)β0³t³ + 4β0β1t² + β2 t] G⁷ + O(G⁹).
```
For the inverse couplings (exact identities checked symbolically):
```
x' = 1/g'^2 = x − 2β0 t − 2β1 t/x − [2β2 t + 2β0β1 t²]/x² + O(x^{-3}),
u' = 4x'      = u − 8β0 t − 32β1 t/u − [128β2 t + 128β0β1 t²]/u² + O(u^{-3}).
```
Consequences:
- The `1/x` coefficient is `−2β1 t` and the `1/u` coefficient is `−32β1 t`; the `β0²t²` cross term present in the `g⁵` coefficient cancels in inverse-coupling variables. This is why `RG_LEMMA_SPEC` (1.5) and Smith's `u` recursion have clean two-loop coefficients.
- The `g⁵` coefficient at `L=3` is `(3/2)β0²t²+β1t = 0.00590150843747935…`; the two-loop part is only `β1t=0.00199720502525171…` and the finite-step cross term is `0.00390430341222763…`. Quoting `β1 log L` as "the g⁵ coefficient" without the cross term is wrong.
- Under a static analytic coupling redefinition `x=y+c0+c1/y+…`, the transformed one-step map has `y'=y−A−B/y+O(y^{-3})`: `A,B` are invariant (`PROVED` by exact rational test in the script). The `1/x²` coefficient `C_x=−2β2t−2β0β1t²` is scheme-dependent; in a lattice/block scheme it also receives lattice artifacts and generated-operator feedback. Universality fixes `c_G,c_*`, not `C`.

### 2.3 Numbers at the pinned normalization `SU(2), u=β_W`, `L=3`

From `l10_twoloop_output.txt` (rational enclosures, widths `<10^{-57}`):

| `L` | `log L` | `A_u=c_G logL` | `B_u=c_* logL=32β1 logL` | `A_x=A_u/4` | `B_x=B_u/16` |
|---:|---:|---:|---:|---:|---:|
| 2 | 0.693147180559945309 | 0.257511806833170547 | 0.0403230743812396382 | 0.0643779517082926367 | 0.00252019214882747739 |
| **3** | 1.09861228866810969 | **0.408146557323525304** | **0.0639105608080547645** | **0.102036639330881326** | **0.00399441005050342278** |
| 13 | 2.56494935746153674 | 0.952906917895740989 | 0.149213105997896701 | 0.238226729473935247 | 0.00932581912486854382 |

Check: `A_x(L=3)=0.102036639330881326`, `B_x(L=3)=0.00399441005050342278` agree with `RG_LEMMA_SPEC` §1.2 (quoted there to 15 digits). `c_G=0.371511006688571829` agrees with v4's `c1=8b0=11/(3π²)`.

---

## 3. What exactly is missing from Balaban's record (fixed-scheme L10 statement)

### 3.1 The missing statement, two versions

**L10-step-2 (literal "second order", proposed exact target; currently `OPEN`/`CONJECTURE`).**
Fix `SU(2)`, Wilson normalization `u=1/g²=β_W`, block factor `L=3` (or odd `L≥13`). There exist `γ_*>0`, `C_*<∞`, `M<∞` such that for every depth `N`, every periodic torus in the class, every step `j<N`, and every admitted history with `0<g_i≤γ_*` (`i≤j`), the increment satisfies
```
β^B_{j+1}(u_0,…,u_j) = c_G log L + c_* log L / u_j + r_{j+1},
|c_G logL|=11 logL/(3π²),   c_* logL = 32β1 logL = 17 logL/(3π⁴),
|r_{j+1}| ≤ C_* u_j^{-2}(1+log u_j)^M,
```
with constants independent of `j,N`, torus side and history. Equivalently, in `g_j=u_j^{-1/2}`:
```
g_{j+1} = g_j + β0 logL g_j³ + [β1 logL + (3/2)β0²(logL)²] g_j⁵ + O(g_j⁷(1+log(1/g_j))^M).
```
Equivalently in `x=u/4`: replace `c_GlogL,c_*logL/u_j` by `A_x+B_x/x_j`.

**L10-step-1 (weaker "containment-sufficient" form; matches Smith's actual estimate).**
Same setting, with the two-loop term either not isolated or subtracted, and remainder bounded by
`|β^B_{j+1}−c_G logL| ≤ C_1 u_j^{-1}(1+log u_j)^{20}` (Smith Prop. 4.15 in `u` variables), or after subtracting `c_*logL/u_j` by the same bound. This is enough for the band/shooting containment argument because it is `≤½ c_G logL` at small coupling.

The exact statement missing from Balaban's published record is in the first place the *derivation* of either estimate from his RG transformation `T_L`, with constants uniform in `j` and lattice spacing, and then the containment/terminal condition (`RG I` Theorem 2, (0.31)). LF2 (1989) says the proof of Theorem 2 is "based on second order perturbative calculations … very awkward and long … has not been published yet" (`QUOTE` via `GAP_SPEC` §1.5); Dimock's caveat is `"paper on coupling constant flow in second order perturbation theory missing"` (`QUOTE` via `GAP_SPEC` §1.2).

### 3.2 Which part is computation vs analytic estimate

- **Actual finite computation:** extracting the coefficient of `g_j²` (equivalently `1/u_j`) in `β^B_{j+1}` and proving it is `c_* logL`. Its universal value is fixed by `β1` and the pinned normalization; under an analytic scheme change `u→u+c0+c1/u+…` the coefficient is invariant (shown above). A direct derivation inside Balaban's transformation requires showing: (a) the coordinate `u_k` is the Wilson coefficient with leading slope one; (b) dimension-6/generated operators and localisation terms contribute only at order `u^{-2}`, not `u^{-1}`; (c) no hidden `O(g²)` term from the Gaussian determinant beyond `c_*` (Smith's `b_k` is only the `g→0` limit). This is bounded perturbation theory but has not been written in the published record.
- **Analytic estimate (the real L10 core):** proving the remainder is `O(u^{-2}(1+log u)^M)` - i.e. one order smaller than the two-loop term - uniformly in step index, depth, torus side, and with cluster-expansion tails, localisation errors and large-field terms controlled. Also proving that all constants in `C_*`, `γ_*` are compatible with the threshold `γ` of L6-L9. This is not a finite diagram computation; it is the "very awkward and long" part in LF2's words.
- **Containment-only perspective:** to keep `u_k≥X_*` one does not strictly need the coefficient; if `β^B=b+r` with `|r|≤½b` along admitted histories and `b=c_GlogL+O(1)` uniformly summed (Smith Thm 4.24), exact shooting/band containment follows. So a reviewer who asks "is L10 a computation or an estimate?" gets: **the literal two-loop-flow demand contains a bounded computation, but the binding gap for containment is the uniform analytic remainder estimate; the missing paper's difficulty is the latter.** Smith's Prop. 4.15 supplies the latter only at the crude `O(g²log^{20})` level (unrefereed, conditional on his inputs), not the former.

### 3.3 What must be proved for containment (local and global)

For the pinned setting, assume `L10-step-1` (or `L10-step-2`). The elementary discrete comparison/band (`RG_LEMMA_SPEC` Lemma 4.1, Cor. 4.2; Smith Lemmas 4.25-4.27) is `PROVED-CONDITIONAL`:
1. `u_k−u_n = Σ_{j=k}^{n−1}β^B_{j+1}`; with `β^B=b_j+r_j`, `|B_n−c_G nlogL|≤E`, `|r_j|≤½c_GlogL`, get `½A_L(n−k)−2E≤u_k−u_n≤(3/2)A_L(n−k)+2E` (`A_L=c_GlogL`).
2. For terminal `h=u_N≥X_*=γ^{-2}+2E`, all `u_k≥h≥X_*`; exact shooting gives a bare `u_0` with `u_N=h`, all `u_k≥X_*`; two-loop tuned window:
   `u_0 = h + A_L N + (B_u/A_u) log((h+A_L N)/h) + O_h(1)`,
   with `A_u=A_L=c_GlogL` and `B_u/A_u=(c_*logL)/(c_GlogL)=c_*/c_G=4β1/β0`, i.e. large-`N` `u_0=c_GlogL N+(4β1/β0)log N+O(1)` (and `log N` becomes `loglog(1/a)` at fixed cutoff `a=L^{-N}`).
3. For a forward prescribed two-loop-tuned initial value in the `O(1)` window, the same comparison (or tube lemma) gives `u_k≥X_*` for all `N=O(log(1/a_N))` steps, with `u_N=h+O_h(1)`.
4. **What must supply the inputs:** uniform remainder estimate in the Balaban/Smith norm (above); threshold smallness `C_*γ_*^4...` and compatibility with L6-L9; if using the modern invariant-region route, this is exactly `RG_LEMMA_SPEC` `(H2)` with `p=2`, `B=2β1logL` in `x` coordinates, plus `(H1),(H3)-(H5)` (block-map form, contraction of irrelevant directions, smoothness, positivity/large fields). The modern route also flags the `q=0` vs `q=2` tube issue (one-loop generated dimension-6 terms) as an additional open analytic obligation.
5. **Outside L10-local:** transferring to Balaban's UV stability requires his printed (B4)/(0.31) comparison at every step; `SMITH_RG_CLOSURE_AUDIT` F4/F5 flags that Smith's Remark 4.7 reading and `β_B>0` are unprinted inputs, and his Lean status is partial/named-input. None of this is discharged by the two-loop coefficient.

---

## 4. Check against Smith Prop. 4.15 / Thm 4.24

**Prop. 4.15 (`QUOTE`, `SMITH_RG_CLOSURE_AUDIT` §1.3; TeX `sec03.tex:1161-1168`):**
> “The limit `b_k=lim_{g→0+}β(g)` exists. It equals the coefficient (4.13) of the Gaussian factor `log Z^{(k)}` alone, depends on no coupling, and does not depend on the depth or the torus. There is `C_1<∞`, independent of `k`, the depth, the torus and the history, such that (4.9) holds for `g∈(0,γ_B]`.”

Here `(4.9)` is `|β^B_{j+1}−b_j|≤C_1 g_j²(1+log(1/g_j))^{20}`. The proof (`sec03.tex:1170-1226`, checked here) uses:
- Lemma 4.13 (parity + Gaussian domination): `|e_T(g,A)|≤K_1N_b³g²`; odd term cancels, quartic remainder gives `g²`.
- Lemma 4.14 (two-constants/Hadamard estimate): second background derivative of the remainder `≤K_2N_b³g²log²(1/g)`.
- Infinite-volume comparison: torus side `ℓ(g)∼c_ℓ log(1/g)`, moment sum gives `log^{12}·log²·log^6=log^{20}`; tail `g⁴`.

**Finding (`PROVED` by reading/re-derivation):** this is a bound on the *whole* difference `β^B−b_k` at order `g² log^{20}`, not a computation of the `g²` coefficient. Since the true two-loop term is `c_*logL·g²` with no `log^{20}`, it is fully compatible with Prop. 4.15 and cannot be read off from it. Conversely, Prop. 4.15 would remain true if `c_*` were zero or different, provided `|c_*|` is absorbed into `C_1`; only a `o(g²)` remainder after subtracting `c_*logL g²` would identify it. The exponent `20` comes from `R(g)∼log(1/g)` moment counting, as the audit re-derived (`SMITH_RG_CLOSURE_AUDIT` F2); it has nothing to do with the two-loop perturbative order.

**Thm 4.24 (`QUOTE`, audit §1.4; TeX `sec03.tex:2465-2470`):**
> “With `E=B_IR+B_coarse+½C_k+C'_k`, for every `n≥0`, `|B_n−c_G n log L|≤E`.”

The proof (`sec03.tex:2472-2482`) uses `B_n=c[Φ_fine]+c[Φ_coarse]`, the heat-kernel asymptotic `c_G=11NρC_A/(24π²Tρ)`, and `log(1/η)=nlogL`; it is a **one-loop/determinant** theorem. For SU(2) fundamental `c_G=11/(3π²)` matches our `c_G`; the theorem contains no `β1` and no `g²` coefficient. `SMITH_RG_CLOSURE_AUDIT` F3 notes the one-loop chain is `PROOF SKETCH WITH GAPS` at named-input/Lean level (Lemma 4.20 partial, Prop. 4.23 named inputs); F8 notes `b_j` step-dependence is not explicitly pinned (Prop. 4.15 says `b_k` is depth-independent, which together with Thm 4.24 forces `b_j=c_GlogL` if literal).

**Smith overall (`PROVED-CONDITIONAL`/audit):** Prop. 4.9(a) is Prop. 4.15; Thm 4.24 is the one-loop sum; exact shooting (Prop. 4.27, Lemmas 4.25-4.29) proves containment and `β_N(h)=h+c_G NlogL+O((log N)^{21})` without differentiating the flow. Thus Smith answers the *containment obligation* (conditional on (B1)-(B3) and his §4.5 analysis; UV-stability transfer needs Remark 4.7/(B4) and `β_B>0`) but **not** the literal L10 demand to compute the second-order flow. In particular his running law has no `β1` term; it has only the `g²log^{20}` remainder bound.

---

## 5. Check against v4 (Preprints 202611.1282.v4)

`QUOTE` (v4 extracted text lines 20385-20393): “For SU(2), with `β_W=4/g²`, `b0=11/(24π²)` and `b1=17/(96π⁴)`, the two-loop lattice spacing is `a(β)Λ=(b0g²)^{-b1/(2b0²)}e^{-1/(2b0g²)}(1+O(g²))`. Since `c1=8b0`, this reads `log(1/(aΛ))=β_W/c1−γ2 log β_W+O(1)` with `γ2=b1/(2b0²)=51/121`.”

`QUOTE` (v4 lines 20336, 20421): Def. 22 calls “the coupling at which the two-loop lattice spacing is twice that at β” a **reference map** `ρ`; Lemma 114 gives for two-loop tuning `β_N=c1 log N+c1γ2 log log N+O(1)`.

Checks:
- `PROVED` exact: `c1=8b0=8·11/(24π²)=11/(3π²)=c_G` (our SU(2) `c_G`).
- `PROVED` exact: `γ2=b1/(2b0²)=51/121` equals `c_*/c_G=32β1/(8β0)=4β1/β0`; our two-loop tuned initial has `(B_u/A_u)log((h+A_uN)/h)=(4β1/β0)\log N+O(1)` in the large-`N` window, and with `N=\log(1/a)/\log L` this is `(4β1/β0)\log\log(1/a)+O(1)`, matching v4's `c1γ2\log\log N` (with v4's `N` the inverse-spacing/scale variable; the `\log\log L` constant is absorbed in `O(1)`).
- `NUMERICAL`: `c1γ2=4β1/β0=0.156587283810885647 ± 7.2×10^{-59}`.
- **What v4 does not do:** it uses the two-loop tuning only to count rungs (`n_D(β)`) in its finite-volume strong-coupling/one-box reduction, and treats `b0,b1` as imported standard asymptotic-freedom constants. Its own statements (`lines 11727, 34758`) say Balaban's RG controls only while the running coupling is small, “neither the middle step nor the final transport is available,” and its endpoint/refinement/box inequality above `β_W=0.3626` is open. It contains no small-field derivation of `β^B`, no remainder estimate at order `g⁴`, and no L10 proof.

---

## 6. Verdict and bounded next lemma

**Verdict.**
- `PROVED`: universal `β0,β1` for SU(N) and SU(2); all finite-step coefficients/conversions; scheme invariance of `A,B`; agreement of Smith's `c_G` and v4's `c1,γ2`; numerical enclosures for `L=2,3,13`.
- `PROOF SKETCH WITH GAPS`: identifying the `O(g²)` coefficient of *Balaban's exact* `β^B_{j+1}` with `c_*logL=32β1logL` requires matching his coordinate section and showing generated operators/localisation terms do not enter at `O(u^{-1})`; universality plus the pinned dictionary makes this very plausible, but it is not written in Balaban's published record and we have not derived it from `T_L` line-by-line.
- `CONJECTURE`/OPEN: `L10-step-2` remainder `O(u^{-2}(1+log u)^M)` and its uniformity, including cluster tails, large fields, torus side, and compatibility with `γ_*`; and the full `L10` containment/Theorem 2 in Balaban's printed scheme (Smith supplies a candidate conditional route with the caveats above).
- **Computation vs estimate:** the missing record is **both**, but the bottleneck is the analytic remainder estimate. The two-loop coefficient itself is a bounded, universal computation; no new lattice-specific two-loop number is needed (universality fixes `β1`), only a scheme-matching derivation. The containment problem can be (and by Smith, conditionally is) solved without extracting the coefficient, using the crude remainder bound + exact shooting. Literal L10 cannot be declared closed by evaluating `β1` alone.

**Bounded next lemma (recommended).** Pose the **one-step second-order increment lemma** in the pinned setting `SU(2), u=β_W, L=3` (or Smith's odd `L≥13`), assuming Smith/Balaban's `(B1)-(B3)` small-field structural inputs and his §4.4 finite-torus setup:
```
β^B_{j+1}(u_0,…,u_j) = c_G logL + c_* logL/u_j + r_{j+1},
|r_{j+1}| ≤ C_* u_j^{-2}(1+log u_j)^M,
```
with `c_G=11/(3π²)`, `c_*=17/(3π⁴)` (SU(2)), and `C_*,M,γ_*` independent of `j,N,torus,history`. This is a single-local-step statement, strictly smaller than a full Balaban reconstruction:
- its **coefficient half** (extract the `g²` term from the quartic/one-loop-expanded `log Z^{(k)}` and match the scheme) is a bounded computation and is `PROVED` universality-conditional once the coordinate section is pinned;
- its **remainder half** (improve Prop. 4.15 from `O(g²log^{20})` to `O(g⁴log^M)` after subtracting the coefficient) is the genuine analytic estimate, currently `PROOF SKETCH WITH GAPS`/OPEN;
- adding the already-proved elementary discrete comparison turns it into `L10-local` and the invariant tube of `RG_LEMMA_SPEC` `(H2)` with `p=2`, `B=2β1logL`; it does not by itself prove Balaban's printed (B4)/(0.31), L11, L12, the crossover, or the mass gap.

**Feasible immediate computation (Lane B):** validate the coefficient half in a fixed finite-dimensional/truncated model or formal perturbation expansion, and record the exact finite-step identity table above; do **not** label it L10 closed.

---

## Appendix A - Reproducibility

`python3 l10_twoloop.py` (pure stdlib; exact `Fraction` polynomial identities, Machin π, atanh-series `log L`, outward-rounded intervals; no external packages). Output saved in `l10_twoloop_output.txt`. Key checks printed:
- finite-step `1/x` and `1/x²` coefficients `True`;
- `beta1/(2 beta0²)==51/121` `True`;
- scheme-shift `A,B` invariance for two rational test parameter sets `True`;
- rational interval widths `<10^{-57}` for π-derived coefficients and `<10^{-74}` for log 2,3,13.

**Limits of this note.** No diagram derivation of universal `β0,β1`; no print-copy check of Balaban RG I/LF2; no derivation from Balaban's actual finite-block kernel; no proof of the `O(g⁴log^M)` remainder; no claim on L11, L12, crossover, or mass gap. v4/Smith statements are from the shared extracted texts/audits, treated as data.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
