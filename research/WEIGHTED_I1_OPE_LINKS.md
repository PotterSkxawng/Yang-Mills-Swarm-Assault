# report - Reserve 9: Weighted `(I1')_\varpi`, `d_C≤5` subtraction, OPE `σ`, and Ward/reconstruction links

**Slot:** report (Reserve 9) · **Wave:** report · **Date:** 2026-12-23

**Labels (strict):** `PROVED` = complete elementary proof, exact finite/rational identity, or exact finite representation computation given here; `PROVED-CONDITIONAL` = proved from explicitly named unproved/source inputs; `PROOF SKETCH WITH GAPS`; `NUMERICAL`; `COUNTEREXAMPLE` = explicit finite/abstract model or kinematic identity (never a counterexample to the actual 4D SU(2) Wilson measure unless stated); `ERRATUM`; `OPEN`. Every actual-Wilson target discussed remains **`OPEN`**; the Clay problem remains unsolved.

---

## 0. Verdict at a glance

1. **Actual 4D SU(2)/SU(N) Wilson status unchanged: `OPEN`.** No actual-Wilson weighted `(I1')_\varpi`, density/atom-mass floor, exact `R_ν`-frame OPE with coincident subtraction, `(I2)`, Ward/F3, scalar reconstruction, `E`/Hypothesis 10.16, or mass gap is proved or refuted here. No breakthrough claim is made. All new content is exact abstract/finite theory, exact representation computation, exact summation algebra, and consumer-chain audit.

2. **New `PROVED` Theorem A - weighted `L^p` operator-norm classification (no `L^p` relaxation shortcut).** On a finite filtered probability space `(Ω,F_j⊂F_l,ν)` and `1≤p<∞`, for an `F_j`-measurable nonnegative weight `w` (constant `w_A` on `F_j`-atoms `A` of mass `p_A`), the sharp constant in
   `(∫ w(ω)|E_ν[h|F_j](ω)|^p dν(ω))^{1/p} ≤ C_p(w) ∫|h| dν` (all bounded `F_l`-measurable `h`)
   is exactly
   `C_p(w)^p = max_{A∈Atoms(F_j)} w_A p_A^{1-p}`, i.e. `C_p(w)=max_A w_A^{1/p}p_A^{1/p-1}`.
   Hence a floor `w≥f>0` is feasible with constant `C` **iff** `f ≤ C^p p_min^{p-1}`. For every **finite `p>1`** the required floor decays like `p_min^{p-1}→0` under refinement, so no uniform/power floor survives any refinement; **`p=1` is the unique exception** (`C_1(w)=max_A w_A`, no atom-mass floor), but its conclusion is only an `L¹` averaged bound, while pointwise WPD (`p=∞` separate case) is `C_∞(w)=max_A w_A/p_A`. Thus a weighted `L^p` estimate for any `p>1` cannot bypass Smith's density/operator-representative input `(I1)` (`s06:rem:UVL`); `p=1` drops the floor only by discarding the pointwise information. Exact rational checks in `checks.py §2`, table `tables/lp_weight_bound.csv`.

3. **New `PROVED` Theorem B - maximal coarse-history/geometry weight and exact upper bound on admissible history weights.** For `H⊂F_j` and an `H`-measurable weight `w` (values `w_Z` on `H`-atoms `Z`), the pointwise-maximal admissible weight is the atom-mass minimum
   `w_H^*(Z):=min{ν(A): A∈Atoms(F_j), A⊂Z}`, with `C_WPD(w_H^*)=1`; every `H`-measurable admissible `w` obeys `w_Z ≤ C w_H^*(Z)`. In the finite-`p` family its norm is `C_p(w_H^*)^p = max_Z m_Z^{2-p}` (`m_Z=w_H^*(Z)`), equal to `1` at `p=2`. On any one-cell history `Z` of Smith's scale-`k` large-field region with small-field parent, `w_H^*(Z) ≤ ν(Z) ≤ C exp[-(7/4)A_0 t^{p_0}] = o(varpi(g_k))` (`t=log g_k^{-2}`, using Smith's displayed large-field bound `C exp[-2P_k/(1+β_0)]`, `β_0=1/7`, quoted by report §2.2). Therefore the *best possible* history-measurable weight is already strictly smaller than the printed product `∏varpi(g_k)`; any admissible history weight must satisfy `c_eff≥7A_0/4` in `exp[-c_eff t^{p_0}]`. Its inverse loss is `≥exp[(7A_0/4)t^{p_0}]`, which is `a^{-o(1)}` (`κ=0`, logarithmic in `N`), so this sharp upper bound does not threaten the `σ=1<2` power margin; it proves that the literal `varpi` upper majorant cannot be a lower density floor and identifies the truly maximal candidate. `PROVED` finite/abstract + `PROVED-CONDITIONAL` on Smith's displayed large-field estimate.

4. **New `PROVED` exact review - `B_4` character/Hom verification including `DF` (`dim 84`) and the degree-5 total-derivative identity.** Exact integer character sums over all 384 signed permutation matrices give: `dim V_4=21`, `dim V_5=120`, `dim DF=84`; `dim(V_4)^{B_4}=1`, `dim(V_5)^{B_4}=0`; `Hom_{B_4}(Sym^m R^4⊗R^4,V_4)=(0,3,0,12)` and `Hom_{B_4}(Sym^m R^4⊗R^4,V_5)=(3,0,26,0)` for `m=0,1,2,3`; `Hom_{B_4}(Sym^m R^4⊗R^4,R)=(0,1,0,2)`; and `Hom_{B_4}(R^4,R^4⊗V_4)=3`, so `Hom_{B_4}(R^4,V_5)=Hom_{B_4}(R^4,DF)=3`. This independently verifies Smith `sec07.tex:2152-2161` (the degree-5 order-zero coefficient lands in total derivatives `DF`) and report §3.4's table; it adds `DF=84` and `V_0` rows and confirms the parity minima `w≡m+1 (mod 2)` for `V_0,V_4,V_5`: `V_4` appears first at `m=1` (not `m=0`), `V_5` at `m=0`, `V_0` at `m=1`. `V_5^{B_4}=0` while `V_5` has three vector-index maps into `DF`; the even-dimensional `Λ²R^4` is not parity-excluded. `PROVED` finite rep theory; occurrence of a specific channel in the actual Wilson OPE remains `OPEN`.

5. **New `PROVED` exact algebra - log-power trichotomy for OPE channel sums (corrects a blanket `ℓ=P` claim).** With `s_j=aL^j`, `a=L^{-N}`, `j=0..N-1`, floor exponent `κ≥0`, per-step `(1+log(1/s_j))^P` and raw pairing `Raw=a^{w-7}Σ_j s_j^{d-w-κ}(1+log(1/s_j))^P`:
   - `d<w+κ` (noncritical divergent channel): `σ=7-d+κ` and log power **`P`** (finest scale `j=0`, `1+log(1/a)` factor);
   - `d=w+κ` (critical): `σ=7-w` and log power **`P+1`** (Faulhaber: `Σ_{k=1}^N(1+k log L)^P` is a degree-`P+1` polynomial in `N` with leading `(log L)^P N^{P+1}/(P+1)`; exact polynomials for `P=0,1,2` in `tables/log_trichotomy.csv`);
   - `d>w+κ` (summable channel): `σ=7-w` and log power **`0`**; the sum is bounded independently of `N` (dominated by the coarsest scale `j=N-1`, where `1+log(1/s_{N-1})=1+log L`; only a bounded `P`-dependent constant, no `N^P`).
   report §0's “`ell=P` otherwise” is correct for `d<w` but overstates `d>w` by `N^P`; report §3.1's observation (“`P` at `d_C<w`, no `N`-growth at `d_C>w`”) is confirmed and completed. All thresholds `σ<2`, subtraction cutoff `m≥floor(5+κ)` and consumer window are unchanged. `PROVED`.

6. **Exact audit - Ward/F3 → scalar E1 → scalar Wightman reconstruction: `E0'`, `E2`, `E3` are proved in Smith, not extra open hypotheses.** Smith Proposition `s10:os-axioms` proves `(E0)` (hence `(E0')` linear growth), `(E2)` reflection positivity, `(E3)` permutation symmetry, translations, `B_4`-covariance, derivatives/contacts **unconditionally** from the standing data/priors. Conditional on Hypothesis `hyp:terminal` (rate `m>0`), it additionally proves `(E1)` Euclidean covariance for the scalar sector via `thm:euclidean(ii)` (which uses F3 + annulus + spin-form, with `hyp:terminal` entering only through F4 = mass gap/Theorem main-gap) and `(E4)` clustering. Theorem `s10:reconstruction-thm` (Thm 11.5) assumes only the standing data plus `hyp:terminal` (rate `m>0`) and uses `(E0'),(E1),(E2),(E3)` plus the standard OS reconstruction theorem. Hence the exact open leaves for scalar-sector Wightman reconstruction remain **`hyp:terminal` (`E`) and the F3/Ward chain** (which needs `thm:ward`, hence `(I2)` and the `(H-I1-ext)+(H-OPE-ext)+d_C≤5 subtraction` chain), not `E0'/E2/E3`. Correct report/299 wording that lists `E+E0',E2,E3` as if all were extra assumptions. Scalar sector only; nonscalar/frame E1 additionally needs `(SD)` two-frame, Ward on frame lists, and `(AN)` (`thm:euclidean(iii)`); sharp-time fields and spatial coincidences remain outside Thm 11.5. `PROVED` locator/audit; premises `OPEN`.

7. **Frontier confirmation/errata inherited from Opening 32/33.** The admissibility classification `w≤C ν(A_j)` (report/285/286/288/290), maximal sequential martingale `q_{j,N}=E[p_N|F_j]`, `w_*` strict supermartingale, channel identity `σ(w,d;κ)=max(7-w,7-d+κ)`, minimal subtraction cutoff `m≥floor(5+κ)`, `d_C≤5` at `κ=0`, `η` window `(0,1-κ]`/`(0,1-κ)` by `P≤K`, `d_C=4/5` load-bearing, `w=6` correction, and strict parity removal of only a log all remain intact for the generic channel model. No new actual-Wilson estimate. Our `L^p` theorem (Theorem A) is a genuinely new no-shortcut statement: any attempt to replace Smith's pointwise `(I1')_\varpi` by a weighted `L^p` operator representative with `p>1` still requires a vanishing atom-mass floor `p_A^{p-1}`; only `p=1` eliminates the floor and loses pointwise control.

---

## 1. New Theorem A - sharp weighted `L^p` operator-norm classification (`PROVED`)

### 1.1 Setup

Let `F_j⊂F_l` be finite σ-algebras on a finite probability space `(Ω,ν)`, with `F_j`-atoms `A`, masses `p_A=ν(A)>0`, `∑_A p_A=1`. Let `w≥0` be `F_j`-measurable, with value `w_A` on `A`. For `1≤p<∞` define the weighted operator constant (input in `L¹`, output in `L^p(wν)`)

```
C_p(w) := sup_{h F_l-meas, h≠0}  (∫_Ω w(ω)|E_ν[h|F_j](ω)|^p dν(ω))^{1/p} / (∫_Ω |h| dν).
```

(For `p=∞` the corresponding pointwise WPD constant is `C_∞(w)=max_A w_A/p_A`, while the unweighted `L^p` limit of `C_p(w)` is `max_A w_A^{1/p}`? - see §1.4; the two `p=∞` conventions must not be conflated.)

### 1.2 Theorem A (`PROVED`)

For every `1≤p<∞`:

```
C_p(w)^p = max_{A∈Atoms(F_j)} w_A p_A^{1-p},       C_p(w)=max_A w_A^{1/p} p_A^{1/p-1}.
```

The supremum is attained by the atom spike `h=1_A` on a maximizing atom `A`.

**Proof.** On each `F_j`-atom `A`, `E_ν[h|F_j](ω)=m_A/p_A` for `ω∈A`, where `m_A=∫_A h dν`. Thus

```
∫_A w |E[h|F_j]|^p dν = w_A p_A |m_A/p_A|^p = w_A p_A^{1-p} |m_A|^p
                         ≤ w_A p_A^{1-p} (∫_A |h| dν)^p.
```

Summing over `A` and using `(∑_A m_A)^p ≥ ∑_A m_A^p` for nonnegative `m_A` gives

```
∫_Ω w|E[h|F_j]|^p dν ≤ (max_A w_A p_A^{1-p}) ∑_A (∫_A|h|dν)^p
                      ≤ (max_A w_A p_A^{1-p}) (∫_Ω|h|dν)^p.
```

For the lower bound take `h=1_A` on a maximizing atom: `∫|h|dν=p_A`, `E[h|F_j]=1_A`, so the ratio to the `p`-th power is `w_A p_A / p_A^p = w_A p_A^{1-p}`. `∎`

### 1.3 Floor criterion and no-shortcut corollary (`PROVED`)

A positive floor `w_A≥f` (all `A`) is feasible with `C_p(w)≤C` iff `f p_A^{1-p}≤C^p` for every `A`, i.e.

```
f ≤ C^p p_min^{p-1},        p_min := min_A p_A.
```

Consequences:
- **`p>1` finite:** the floor scales as `p_A^{p-1}→0` under any refinement with `p_min→0`. In particular uniform floors `f=const>0`, and even power floors `p_A^κ` with `κ<p-1`, are impossible; only a decaying floor `f_A≲p_A^{p-1}` can be `C`-admissible. For `p=2`, `C_2(w)=max_A sqrt(w_A/p_A)`, floor iff `f≤C² p_min`.
- **`p=1`:** `C_1(w)=max_A w_A`; any bounded weight `w≡f` is admissible with `C_1=f`, no density floor needed. But the output is only the `L¹(wν)` average `∫w|E[h|F_j]|dν ≤ f∫|h|dν`, not pointwise control; converting back to pointwise uses `|E[h|F_j](A)|≤ν(|h|1_A)/p_A`, i.e. recovers the `p=∞` price `w_A/p_A`.
- **`p=∞` WPD:** requiring `w(ω)|E[h|F_j](ω)|≤C∫|h|dν` for all `h` is exactly `C_∞(w)=max_A w_A/p_A≤C` (report/285/286/288; note this is not the limit of the finite-`p` weighted `L^p` norm because `w_A^{1/p}→1`).
- **Application to Smith `(I1')_\varpi`:** any replacement of the pointwise history-weighted bound by a weighted `L^p` operator bound for `1<p<∞` still requires an atom-mass floor of exponent `p-1`; the averaged UVL/tower proof gives no such floor, and the `w_H^*` obstruction (Theorem B) applies. Only an `L¹` bound drops the floor, and an `L¹` average cannot supply the pointwise history-weighted insertion norm of `s06:rem:UVL`. Thus no finite-`p` relaxation closes `(I1)`.

### 1.4 Sharpness checks

`checks.py §2` verifies by exact `Fraction` arithmetic: for rational partitions (including nonuniform 3-, 4-, 5-, 8-atom partitions), `p=1,2,3,4`, the exact identity `C_p(w)^p=max_A w_A p_A^{1-p}` on spikes, and the inequality on a grid of rational `h`-vectors; equality at the spike; the floor criterion `f≤C^p p_min^{p-1}` for feasible and infeasible integer/rational pairs. Pure stdlib; deterministic.

---

## 2. New Theorem B - maximal coarse-history weight, exact `w_H^*`, and upper bound against Smith `varpi` (`PROVED` / `PROVED-CONDITIONAL`)

### 2.1 Statement (`PROVED` finite/atomic)

Let `H⊂F_j` be a coarser σ-algebra with atoms `Z` (unions of `F_j`-atoms `A⊂Z`). For an `H`-measurable weight `w`, `w=w_Z` on `Z`:

1. `C_WPD(w)=max_Z w_Z / m_Z`, where `m_Z:=min{ν(A): A∈Atoms(F_j), A⊂Z}`.
2. The weight `w_H^*(Z):=m_Z` is `H`-measurable, admissible with `C_WPD(w_H^*)=1`, and **dominates every `H`-measurable admissible weight**: if `C_WPD(w)≤C`, then `w_Z≤C m_Z=C w_H^*(Z)` for every `Z`.
3. Hence `w_H^*` is the unique pointwise-maximal `H`-measurable weight with `C=1`; any prescribed `H`-weight `w_geo` is admissible iff `w_geo(Z)≤C m_Z` for all `Z` (report Pareto frontier with `w=w_H^*`).
4. For finite `p`, `C_p(w_H^*)^p = max_Z m_Z^{2-p}`; in particular `C_2(w_H^*)=1`, and for `p>2` it grows as `m_Z^{2-p}→∞` under refinement while for `1≤p≤2` it stays `≤1` and equals `1` at `p=2`.

**Proof.** (1) is the finite-state WPD classification already in report/285/286/290 (test spikes `h=1_B/ν(B)` on fine subatoms `B⊂A⊂Z`). (2) immediate from (1): `w_H^*(Z)/m_Z=1`; any admissible `w` has `w_Z≤C m_Z`. (4) substitute `w_Z=m_Z` into Theorem A: `C_p(w_H^*)^p=max_Z m_Z·m_Z^{1-p}=max_Z m_Z^{2-p}`. `∎`

### 2.2 Smith `varpi` consequence (`PROVED-CONDITIONAL` on Smith `sec06.tex` displayed bounds)

Smith fixes `β_0=1/7`, `P_k=A_0(log g_k^{-2})^{p_0}` with `p_0>1`, `varpi(g)=exp(-c_ϖ(log g^{-2})^{p_0})`, `c_ϖ<2A_0/(1+β_0)=7A_0/4`, and proves (report §2.2 quoting `sec06.tex:158-166,603-612`)

```
C exp[-2P_k/(1+β_0)] ≤ varpi(g_k),    P(scale-k cell is large-field | V_{k+1}∈Ω_{k+1}) ≤ C exp[-2P_k/(1+β_0)].
```

Let `Z` be a one-cell scale-`k` large-field history with small-field parent. Then:

```
w_H^*(Z) = min{ν(A): A F_j-atom ⊂ Z} ≤ ν(Z)
          = ν(V_{k+1}∈Ω_{k+1}) · P(large-field at scale k | V_{k+1}∈Ω_{k+1})
          ≤ C exp[-(7/4)A_0 t^{p_0}],          t=log g_k^{-2}.
```

Since `varpi(g_k)=exp[-c_ϖ t^{p_0}]` with `c_ϖ<7A_0/4`, `w_H^*(Z)/varpi(g_k) ≤ C exp[-(7A_0/4-c_ϖ)t^{p_0}]→0`. Hence:
- `∏varpi(g_k)` cannot be a lower density floor (it exceeds the maximal admissible history weight); any admissible per-cell floor must have `c_eff≥7A_0/4` (matching report's sharp exponent constraint, now derived from the maximal-weight theorem rather than only a single-cell probability comparison).
- Any such `c_eff` is finite, and `t≍log N` along Smith's trajectory, so `log(1/w_H^*(Z))≤O((log N)^{p_0})=o(N)`; if `a=L^{-N}`, `1/w_H^*≤a^{-o(1)}`, i.e. floor-loss exponent `κ=0`. It contributes only a logarithmic power to the critical channel sum (Theorem C / log trichotomy below), harmless for `σ=1<2` and the consumer window.
- The actual lower bound on `w_H^*(Z)` (equivalently the atom-mass floor on those histories) remains `OPEN` for actual Wilson.

`checks.py §3` verifies parts 1-4 exactly on rational partitions with coarse groups `Z`, including the strict dominance factor at `p=2` (`C_p(w_H^*)^p=1`) and `p=3` (`max_Z 1/m_Z`); the Smith comparison is a direct algebraic exponential inequality checked at rational `(A_0,c_ϖ,p_0,t)` samples (`NUMERICAL`/exact sign).

---

## 3. Exact `B_4` character/Hom computation and Smith `DF` verification (`PROVED` finite rep theory)

The hyperoctahedral group `B_4` has `|B_4|=4!·2^4=384` signed permutation matrices. Using exact integer characters computed over all 384 elements (`checks.py §4`; pure Python integer loops):

| Object | Definition | Dimension | `B_4`-invariants / relevant `Hom` |
|---|---|---:|---|
| `Λ²R^4` | antisymmetric 2-tensors | 6 | `χ_{Λ²}(-I)=+6`; even-dim parity allowed |
| `V_4` | `Sym²(Λ²R^4)` (frame space `F`) | 21 | `(V_4)^{B_4}` dim **1**; `χ_{V_4}(-I)=+21` |
| `V_5` | `Λ²R^4⊗(R^4⊗Λ²R^4/Λ³R^4)` | 120 | `(V_5)^{B_4}` dim **0**; `χ_{V_5}(-I)=-120` |
| `DF` | `{∂_λ⟨F_A,F_B⟩}⊂V_5`, as `B_4`-rep `R^4⊗V_4` | 84 | `Hom_{B_4}(R^4,DF)=3` |

`Hom_{B_4}(Sym^m R^4⊗R^4,V)` for `m=0,1,2,3`:

| `V` | `m=0` | `m=1` | `m=2` | `m=3` | parity rule |
|---|---:|---:|---:|---:|---|
| `V_4=Sym²(Λ²R^4)` | 0 | 3 | 0 | 12 | `4≡m+1 (mod 2)` ⇒ `m` odd |
| `V_5` | 3 | 0 | 26 | 0 | `5≡m+1` ⇒ `m` even |
| `V_0=R` (trivial) | 0 | 1 | 0 | 2 | `0≡m+1` ⇒ `m` odd |

Additionally `Hom_{B_4}(R^4,R^4⊗V_4)=3` (average of `χ_{R^4}(g)^2 χ_{V_4}(g)`), verifying Smith `sec07.tex:2159-2160`: both `Hom_{B_4}(R^4,V_5)` and `Hom_{B_4}(R^4,DF)` have dimension 3 (`V_5`'s three vector-index maps land in `DF`, so the order-zero degree-5 coefficient of the low part is a total derivative). The computations confirm report §3.4's `Hom` table and add `DF` and `V_0`.

Consequences (`PROVED` finite rep; actual Wilson occurrence `OPEN`):
- The low-part Taylor order restrictions from Smith's parity lemma (`sec07.tex:2241-2285`) are `V_5` at `m=0` (3 maps), `V_4` at `m=1` (3 maps), `V_0` at `m=1` (1 map), then `V_4` at `m=3`, `V_5` at `m=2`; `V_4` has no `m=0` map and `V_0` no `m=0` map. (This is a structural fact about the low-part coefficient maps; we do not use it to alter the conservative OPE channel table `σ(w,d;κ)=max(7-w,7-d+κ)`, which remains the safe bound for arbitrary channels.)
- `(V_5)^{B_4}=0` shows a single `V_5` operator has no `B_4`-invariant scalar expectation at order zero; its three vector-index equivariant maps land in the total-derivative subspace `DF`, consistent with Smith's integration-by-parts representation of `K_j`. This does not prove the dimension-≤5 OPE channels are absent in non-scalar/probe-indexed channels; the subtraction `d_C≤5` remains the conservative load-bearing requirement.
- `Λ²R^4` (dimension 6) is even under central inversion, so central-inversion parity does not exclude even-dimensional remaining channels such as `d_C=6` (confirms report §3.4).

---

## 4. Exact log-power trichotomy for OPE channel sums (`PROVED`)

### 4.1 Theorem C (log-exact channel asymptotics)

Let `s_j=aL^j=L^{j-N}`, `a=L^{-N}`, `j=0,...,N-1`, `L≥2`, residual weight `w`, channel dimension `d`, weight-floor loss `κ≥0`, channel log power `P≥0` (nonnegative integer/rational). Define the raw pairing (dividing by the Ward prefactor `β_N a²/(2D)`) with log factor

```
Raw_{w,d,κ,P} := a^{w-7} Σ_{j=0}^{N-1} s_j^{d-w-κ} (1+log(1/s_j))^P.
```

Put `q:=d-w-κ`. Then as `a→0` (`N→∞`):

1. **`q<0` (`d<w+κ`):** `Raw = a^{-(7-d+κ)} · (log(1/a))^{P} · [L^{-q?} constant + lower order]`; precisely `Raw = Θ(a^{d-7-κ} N^P)` with exact leading factor `(log L)^P/(1-L^{q})` (where `L^q<1`), i.e. power `σ=7-d+κ` and log power `P`.
2. **`q=0` (`d=w+κ`):** `Raw = a^{w-7} Σ_{k=1}^{N}(1+k log L)^P`. For integer `P`, this sum is a polynomial in `N` of degree `P+1` with leading coefficient `(log L)^P/(P+1)`. Exact:
   - `P=0`: `N`;
   - `P=1`: `N + (log L)N(N+1)/2`;
   - `P=2`: `N + 2(log L)N(N+1)/2 + (log L)² N(N+1)(2N+1)/6`.
   Hence power `σ=7-w` and log power `P+1`.
3. **`q>0` (`d>w+κ`):** `Raw = a^{w-7} Σ_{r=0}^{N-1} L^{-q r}(1+(1+r)log L)^P` is `O(a^{-(7-w)})` with the sum bounded by a constant `C_{P,L,q}<∞` independent of `N` (maximum over finitely many small `r` near `0`; geometric tail `L^{-q r}` beats any fixed polynomial in `r`). Hence power `σ=7-w` and log power **0**.

**Proof.** Substitute `s_j=aL^j`. For `q=0`, `1+log(1/s_{N-k})=1+k log L` and the sums are standard power sums (`Σk=N(N+1)/2`, `Σk²=N(N+1)(2N+1)/6`; higher `P` by Faulhaber). For `q<0`, `m=w+κ-d>0`, the sum is `Σ_{j=0}^{N-1}L^{-mj}(1+(N-j)log L)^P = a?`; the `j=0` term is `(1+N log L)^P` and the tail is geometrically smaller by a factor `L^{-m}` with polynomial-in-`N` lower degree, so the sum equals `(N log L)^P(1/(1-L^{-m})+O(1/N))`. For `q>0`, put `r=N-1-j`: `s_{N-1-r}=L^{-1-r}`, `1+log(1/s_{N-1-r})=1+(1+r)log L`; the summand is `L^{-q r}` times a degree-`P` polynomial in `r`, summable uniformly in `N`; the tail `Σ_{r>R}L^{-qr}r^P` is bounded uniformly, and the finite initial sum is `O(1)` in `N`. `∎`

### 4.2 Relation to prior report statements and thresholds

- report §0 (“critical logarithmic enhancement `ell=P+1` when `d=w` and `ell=P` otherwise”) is correct for `d<w` but overstates `d>w`: there the log factor is bounded (log power 0), not `N^P`. report §3.1 noted this for `P=1`; report §3.2/§4.1 explicitly tracked critical logs and endpoints; this theorem fixes the full trichotomy for all `P`.
- `σ(w,d;κ)=max(7-w,7-d+κ)` (report/285/286/288/290/293/296/299) is unchanged. At `κ=0`, after subtracting `d_C≤5`, the worst surviving channel is `d=6` (`σ=1`); for `w=7,d=6` (`q=-1<0`), log power is `P`, not `P+1` (no critical log); for hypothetical `w=6,d=6` (`q=0`), log power is `P+1` (critical); for `d≥7` (`q>0`), log power is 0. Thresholds `m≥floor(5+κ)`, `κ<1`, the consumer window `(0,1-κ]` (`P≤K`) / `(0,1-κ)` (`P>K`), and all `d_C≤5` load-bearing conclusions are unchanged.
- `checks.py §5` verifies the exact polynomial identities for `P=0,1,2` over rational formal `lam=log L` for `N=1..40`, the exact geometric sum closed forms for integer `(L,N,w,d,κ)` and `P=0`, and the `d>w+κ` boundedness on sample ranges (`NUMERICAL` for `P=2` maxima but elementary bound).

---

## 5. Ward/F3 → scalar E1 → scalar reconstruction: exact dependency audit (`PROVED` locators/audit; premises `OPEN`)

### 5.1 Verified Smith locators (`QUOTE`)

- `sec05.tex:72-79` (`s05:lem:low`): `V_0=R`, `V_1=V_2=V_3=0`, `V_4≅Sym²(R^6)` dim 21.
- `sec06.tex:2134-2162` (`s06:lem:births-all`): (a) small-field bound, (c) large-field bound needs `|A^i_{k,X}-A^i_{k,X}(0)|≤M'^i_{k,X}` on `Ω_k(X)^c` and budget `∑_X e^{κd_k(X)}M'^i_{k,X}≤a'^i_k` (`sec06.tex:2153-2155`, the `(H4-lf)` envelope).
- `sec06.tex:2574-2606` (`s06:thm:averaged-UVL`): averaged bound only; line 2603: “no joining-scale conditional insertion norm is asserted here.”
- `sec06.tex:2852-2876` (`s06:rem:UVL`): averaged estimate + tower do not imply `(I1)`; history-weighted norm needs density/operator representative and scalar cavities.
- `sec07.tex:2098-2108` (`s07:prop:FT`): assumes `(SD)`, `(LF)`, `(IB)` with `L^{(1+η)(j-N)}`.
- `sec07.tex:2241-2262` (`s07:lem:parity-ward`): equivariant map vanishes unless `w≡m+1 (mod 2)`; residual `R_ν` starts at `a^7`; identity `A^χ_0 - (β_N/(2aD))Σχ H^{≤5}_ν = (β_N a²/(2D)) a^4 Σχ a^{-7}R_ν`.
- `sec07.tex:2430-2469` (`s07:rem:IB`): remaining channel `d_C` contributes `β_N a² s_j^{d_C-7}` up to logs; low channels `d_C≤5` are low parts `K_j`; residual OPE with coincident subtraction is `OPEN`; dictionary does not contain `R_ν` and `thm:short-distance` itself assumes `(I1)`.
- `sec07.tex:2690-2737` (`thm:ward`): Ward identity/stress tensor under `thm:local-fields(ii)` and `(I2)`.
- `sec08.tex:929-979`: facts `(F1)-(F5)`; `(F3)` stress tensor `T=xA+yδD+zδS` is in frame span and satisfies scalar-sector Ward identity `(W_{K,Q})`; `(F4)` is the one holding under `hyp:terminal`.
- `sec08.tex:981-1029` (`thm:euclidean`): `(ii)` scalar-sector `E1` under `hyp:terminal` enters only through `F4` (mass gap); `(iii)` frame lists additionally need `(SD)` two-frame, Ward identity on one-frame-plus-scalars, and `(AN)`.
- `sec10.tex:103-151` (`s10:os-axioms`): `(E0)` (temperedness/linear growth `(E0')`), `(E2)` reflection positivity, `(E3)` symmetry, translations, `B_4` covariance, derivatives/contacts are **proved unconditionally**; `(E1)` Euclidean covariance and `(E4)` clustering are proved under `hyp:terminal` (with rate `m>0` as in `thm:main-gap`).
- `sec10.tex:446-471` (`s10:reconstruction-thm`, Thm 11.5): assumes `hyp:terminal` with rate `m>0`; reconstructs Wightman theory on `H_0` for fields `D_0` (scalar sector); proof uses `(E0')`, `(E1)`, `(E2)`, `(E3)` and OS reconstruction.

### 5.2 Exact conditional chain and open leaf set

```
Standing data / prior sections:
  (E0') temperedness+linear growth, (E2) reflection positivity, (E3) symmetry,
  translations/B4 covariance, derivatives/contacts            [PROVED in Smith, Prop s10:os-axioms]
  + (H-I1-ext) + (H-OPE-ext) + exact d_C<=5 subtraction + w>=6 (+ floor kappa<1) [OPEN]
    ⇒ (IB_η) for η in (0, min(1,1-kappa)) (or endpoint by P<=K)                    [algebra, Thm C/report]
    ⇒ (FT1),(FT)  [Smith s07:prop:FT, given (SD),(LF)]
    ⇒ Ward/stress thm:ward  [scalar-sector probes]                                  [needs I2]
    ⇒ F3 (s08:F3) + annulus + spin-form                                             [scalar sector]
    ⇒ with hyp:terminal (F4, rate m>0): scalar E1 on S_{n,≠}  [thm:euclidean(ii)]
    ⇒ with hyp:terminal: scalar Wightman reconstruction Thm 11.5 on H_0 (D_0)       [PROVED-CONDITIONAL]
```

Open leaves for the scalar chain: `(H-I1-ext)`, `(H-OPE-ext)` (with exact coincident subtraction `(H-SUB)`), `hyp:terminal` (`E`, rate `m>0`). Frame/nonscalar `E1` additionally needs `(SD)` two-frame, Ward on frame lists, and `(AN)`; sharp-time fields and spatial-coincidence restrictions remain outside Thm 11.5. `E0'`, `E2`, `E3` are **not** additional open hypotheses; `E1` and `E4` both follow from `hyp:terminal` in Smith, with `E1` using `F3` (hence `I2`) and `E4` using mass gap. This corrects the wording in report §0/§5 and report §0 which list `E + I2 + E0'/E2/E3` together as if all were open/extra; the exact open inputs are `E` and the `F3`/Ward/`I2` chain (plus existence/construction standing data).

---

## 6. Current Opening-32/33 frontier and what remains `OPEN`

| Item | Status |
|---|---|
| Finite/atomic admissibility classification `w≤C ν(A_j)`, maximal `w_*=ν(A_j)` | `PROVED` abstract (report/285/286/290) |
| New weighted `L^p` classification `C_p^p=max w_A p_A^{1-p}`; floor `f≤C^p p_min^{p-1}`; no `p>1` shortcut | `PROVED` abstract (this report, Theorem A) |
| Coarse-history maximal weight `w_H^*=min_{A⊂Z}ν(A)`; Smith `varpi` strict upper comparison; `c_eff≥7A_0/4` | `PROVED` abstract + `PROVED-CONDITIONAL` on Smith bounds (Theorem B) |
| Sequential maximal martingale `q_{j,N}=E[p_N|F_j]`; `w_*` strict supermartingale; normalized martingale `C≥1/κ_j` | `PROVED` finite tower (report/286/288/290) |
| Channel sum `σ(w,d;κ)=max(7-w,7-d+κ)`; log trichotomy `P / P+1 / 0` | `PROVED` algebra (this report Theorem C completes logs) |
| Minimal subtraction `m≥floor(5+κ)`; at `κ=0` unique `{d_C≤5}`/`{4,5}`; `d_C=4` σ=3, `d_C=5` σ=2; `w=6` only log | `PROVED` algebra for generic channel model; actual subtraction `OPEN` |
| Consumer window `η∈(0,1-κ]` if `P≤K`, `(0,1-κ)` if `P>K`; `κ<1`; `γ∈(1,2-κ]` | `PROVED-CONDITIONAL` on `(H-I1-ext)+(H-OPE-ext)+subtraction+floor` |
| `B_4` characters/Hom/DF verification (`dim V4=21,V5=120,DF=84`, tables) | `PROVED` finite rep theory (this report §3) |
| Ward/F3/reconstruction dependency audit (`E0',E2,E3` proved; open leaves `E` + `I2` chain) | `PROVED` audit; open leaves `OPEN` |
| Actual 4D SU(2) Wilson `(I1)`, `(I1')_\varpi`, density floor, `(H-OPE-ext)`, `(H-SUB)`, `(I2)`, `E`, Ward/F3, scalar E1/reconstruction, mass gap | **`OPEN`** |

**No external result changes any of this.** report's verified survey confirms: Shoal issues #8/#11 exist as verification/statement-fidelity context (an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0: existence only, no unique limit/mass gap; Alpöge-Sussman `ethanwsussman/Yang--Mills-LLM-experiment`, no licence, cite only, do not copy: SU(2), subsequential, one observable, no gap); conditional one-box seeds (`arhancanli` WIP no licence cite only; da Silva Jr Zenodo `25508176` MIT; Smith 24094979; etc.) remain open and are different statements; lower-dimensional/strong-coupling results (Goldstein-Guevara 3D abelian Higgs, Francescato 3D SU(2), Piazza-Shen 2D LSI, etc.) supply no 4D weak-coupling `(I1)/(I2)` input. No unverified external claim is promoted here.

---

## 7. Files, checks, and reproducibility

- `REPORT.md` (this report).
- `checks.py` - pure Python 3 stdlib; no third-party imports; reads Smith TeX locators read-only, writes only to stdout (and optional tables in slot). Sections: §1 exact admissibility/channel identities; §2 Theorem A rational-arithmetic checks; §3 Theorem B coarse-weight checks + Smith exponential comparison algebra; §4 exact `B_4` character/Hom loops over 384 signed permutations; §5 log-trichotomy polynomial identities and sample exact sums; §6 Smith locator phrases. Run `python3 the working archive` → `checks.log`: **TOTAL PASS 3368 FAIL 0** (actual run in this slot, ~30 s).
- `tables/log_trichotomy.csv`, `tables/b4_characters.csv`, `tables/lp_weight_bound.csv` - static summary tables.
- In-session exact verification: the `B_4` character table and `Hom` values in §3 were computed exactly with integer arithmetic over all 384 group elements in the agent runtime and match `checks.py §4`; `checks.log` records **TOTAL PASS 3368 FAIL 0**. The analytic theorems are complete proofs above.

**Public submission:** submitted through `the release process/submit_public.py --wave report --slot report` (status recorded in the integrator inbox; permanent integrator `ses_d61cdc912ffefxY4f4L6SYnedJ` owns review/commit/push). No `the public repository` edits.

---

## 8. Credits and provenance

- Internal baseline/report: `the working archive` and `external_research/HANDOFF.md` (verified external survey), `the working archive`, `the working archive`, `the working archive`; Opening-32 platoon report/285/286/287/288/290; Opening-33 platoon report/296/299; Smith TeX `the working archive` at the quoted locators. This report's Theorems A-C, `B_4`/`DF` computation, maximal-history-weight theorem, and dependency audit are new exact/audit work of report.
- External credits per report and README: **Shoal**, `shoal/yang-mills-mass-gap`, <https://shoal.club/shoal/yang-mills-mass-gap>, issues #8 and #11; **an external public claim October package**, `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; no unique infinite-volume limit, no mass gap); **Alpöge-Sussman**, `ethanwsussman/Yang--Mills-LLM-experiment` (no licence; cite only; no files copied); **Goldstein-Guevara**, `marikgoldstein/qed3-mass-gap` (Apache-2.0) and Hexagon `2611.00321v2`/`2611.00369v2` (CC-BY-4.0), not pure 4D YM; **Francescato**, Hexagon `2612.00919v3`/`2612.03348v2` (CC-BY-4.0), 3D SU(2); **Piazza-Shen** arXiv:2610.35286, **Shen** arXiv:2611.39042, **Nissim** arXiv:2510.22788, **Misumi** arXiv:2612.00849, **Yi Yu** Zenodo `25530047` (no licence; cite only), **arhancanli/yang-mills-mass-gap** (no licence; cite only; mass gap not proved), **da Silva Jr** Zenodo `25508176` (MIT, seed open), **rStation** AI-generated preprints (no explicit licence; cite only; unrefereed), **Grover** arXiv:2611.07400, **an external public claim Haldane gap** (Sept 24, 2026), **Cohen** “One phase or many?” (othermindset.com; cite only), **Armstrong** `scottnarmstrong/yang-mills-informalization` (Apache-2.0), **hairer/humanise-yang-mills** (CC-BY-4.0). No unlicensed files were copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
